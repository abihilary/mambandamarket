import 'dart:io' show Directory, File;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/l10n.dart';

/// A photo after the editor: the file to upload and its bytes to show.
class EditedPhoto {
  final XFile file;
  final Uint8List bytes;

  const EditedPhoto(this.file, this.bytes);
}

/// Open the listing photo editor on [source]: crop and rotate (with aspect
/// presets, square among them), brightness and contrast, and the AI tools
/// still to come. Null when the seller changed nothing or backed out, so the
/// caller keeps the photo as it was.
Future<EditedPhoto?> editListingPhoto(BuildContext context, XFile source) {
  return Navigator.of(context).push<EditedPhoto>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => ListingPhotoEditor(source: source),
    ),
  );
}

/// Brightness (-1..1, 0 unchanged) and contrast (0..2, 1 unchanged) as one
/// colour matrix: contrast scales each channel around mid-grey, brightness
/// then shifts it. Alpha is left alone.
List<double> adjustMatrix(double brightness, double contrast) {
  final t = (1 - contrast) * 127.5 + brightness * 255;
  return <double>[
    contrast, 0, 0, 0, t, //
    0, contrast, 0, 0, t, //
    0, 0, contrast, 0, t, //
    0, 0, 0, 1, 0, //
  ];
}

/// The crop box shapes offered before cropping. Null ratio is free.
enum PhotoAspect {
  free(null),
  square(CropAspectRatio(ratioX: 1, ratioY: 1)),
  landscape(CropAspectRatio(ratioX: 4, ratioY: 3)),
  portrait(CropAspectRatio(ratioX: 3, ratioY: 4));

  final CropAspectRatio? ratio;
  const PhotoAspect(this.ratio);
}

class ListingPhotoEditor extends StatefulWidget {
  final XFile source;

  const ListingPhotoEditor({super.key, required this.source});

  @override
  State<ListingPhotoEditor> createState() => _ListingPhotoEditorState();
}

class _ListingPhotoEditorState extends State<ListingPhotoEditor> {
  Uint8List? _bytes;

  /// A path the cropper can open for [_bytes]: the picked file's own until
  /// the first crop, then a temporary copy (a blob URL in a browser).
  String? _path;
  bool _cropped = false;
  bool _busy = false;
  double _brightness = 0;
  double _contrast = 1;

  /// Square first: it is what every card in the feed shows.
  PhotoAspect _aspect = PhotoAspect.square;

  bool get _adjusted => _brightness != 0 || _contrast != 1;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final bytes = await widget.source.readAsBytes();
    if (!mounted) return;
    setState(() {
      _bytes = bytes;
      _path = widget.source.path.isEmpty ? null : widget.source.path;
    });
  }

  /// A path for bytes the cropper has not seen: a browser gets a blob URL,
  /// a phone a file in the app's temporary directory.
  Future<String> _pathFor(Uint8List bytes) async {
    if (kIsWeb) {
      return XFile.fromData(bytes, mimeType: 'image/jpeg').path;
    }
    final dir = await Directory.systemTemp.createTemp('listing_photo');
    final file = File('${dir.path}/photo.jpg');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<void> _crop() async {
    final bytes = _bytes;
    if (bytes == null || _busy) return;
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final cancel = MaterialLocalizations.of(context).cancelButtonLabel;
    setState(() => _busy = true);
    try {
      final path = _path ?? await _pathFor(bytes);
      if (!mounted) return;
      const presets = [
        CropAspectRatioPreset.original,
        CropAspectRatioPreset.square,
        CropAspectRatioPreset.ratio4x3,
        CropAspectRatioPreset.ratio16x9,
      ];
      final locked = _aspect.ratio != null;
      final result = await ImageCropper().cropImage(
        sourcePath: path,
        aspectRatio: _aspect.ratio,
        compressQuality: 90,
        uiSettings: [
          // uCrop: free rotation wheel (straighten) and 90° turns built in.
          AndroidUiSettings(
            toolbarTitle: l10n.photoEditorCrop,
            toolbarColor: scheme.surface,
            toolbarWidgetColor: scheme.onSurface,
            statusBarLight: scheme.brightness == Brightness.light,
            activeControlsWidgetColor: scheme.primary,
            lockAspectRatio: locked,
            initAspectRatio: _aspect == PhotoAspect.square
                ? CropAspectRatioPreset.square
                : CropAspectRatioPreset.original,
            aspectRatioPresets: presets,
          ),
          IOSUiSettings(
            title: l10n.photoEditorCrop,
            doneButtonTitle: l10n.photoEditorApplyCrop,
            cancelButtonTitle: cancel,
            aspectRatioLockEnabled: locked,
            aspectRatioPresets: presets,
          ),
          WebUiSettings(
            context: context,
            presentStyle: WebPresentStyle.page,
            rotatable: true,
            zoomable: true,
            translations: WebTranslations(
              title: l10n.photoEditorCrop,
              rotateLeftTooltip: l10n.photoEditorRotateLeft,
              rotateRightTooltip: l10n.photoEditorRotateRight,
              cancelButton: cancel,
              cropButton: l10n.photoEditorApplyCrop,
            ),
          ),
        ],
      );
      if (result == null || !mounted) return;
      final out = await result.readAsBytes();
      if (!mounted) return;
      setState(() {
        _bytes = out;
        _path = result.path;
        _cropped = true;
      });
    } catch (e) {
      debugPrint('[photo editor] crop failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.photoEditorFailed)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Draw the photo through the brightness/contrast matrix once, at full
  /// size, so what is uploaded is what the preview showed.
  Future<Uint8List> _bake(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final image = frame.image;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.drawImage(
      image,
      Offset.zero,
      Paint()
        ..colorFilter = ColorFilter.matrix(
          adjustMatrix(_brightness, _contrast),
        ),
    );
    final picture = recorder.endRecording();
    final out = await picture.toImage(image.width, image.height);
    final data = await out.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    out.dispose();
    if (data == null) throw StateError('encode failed');
    return data.buffer.asUint8List();
  }

  Future<void> _done() async {
    final bytes = _bytes;
    if (bytes == null || _busy) return;
    if (!_cropped && !_adjusted) {
      Navigator.pop(context);
      return;
    }
    setState(() => _busy = true);
    try {
      final out = _adjusted ? await _bake(bytes) : bytes;
      final png = _adjusted;
      final file = XFile.fromData(
        out,
        name: png ? 'photo.png' : 'photo.jpg',
        mimeType: png ? 'image/png' : 'image/jpeg',
      );
      if (mounted) Navigator.pop(context, EditedPhoto(file, out));
    } catch (e) {
      debugPrint('[photo editor] save failed: $e');
      if (mounted) {
        setState(() => _busy = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.photoEditorFailed)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final muted = scheme.onSurfaceVariant;
    final bytes = _bytes;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.createPhotoEdit),
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              // The app theme makes buttons full width; not in a toolbar.
              style: FilledButton.styleFrom(minimumSize: const Size(0, 40)),
              onPressed: bytes == null || _busy ? null : _done,
              child: Text(l10n.photoEditorDone),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: Colors.black,
                alignment: Alignment.center,
                child: bytes == null
                    ? const CircularProgressIndicator()
                    : Stack(
                        alignment: Alignment.center,
                        children: [
                          ColorFiltered(
                            colorFilter: ColorFilter.matrix(
                              adjustMatrix(_brightness, _contrast),
                            ),
                            child: Image.memory(bytes, fit: BoxFit.contain),
                          ),
                          if (_busy) const CircularProgressIndicator(),
                        ],
                      ),
              ),
            ),
            Flexible(
              flex: 0,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // CROP & ROTATE
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final a in PhotoAspect.values)
                          ChoiceChip(
                            label: Text(switch (a) {
                              PhotoAspect.free => l10n.photoEditorAspectFree,
                              PhotoAspect.square =>
                                l10n.photoEditorAspectSquare,
                              PhotoAspect.landscape => '4:3',
                              PhotoAspect.portrait => '3:4',
                            }),
                            selected: _aspect == a,
                            onSelected: (_) => setState(() => _aspect = a),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: bytes == null || _busy ? null : _crop,
                      icon: const Icon(Icons.crop_rotate),
                      label: Text(l10n.photoEditorCrop),
                    ),
                    const SizedBox(height: 16),

                    // BRIGHTNESS & CONTRAST
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.photoEditorAdjust,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (_adjusted)
                          TextButton(
                            onPressed: () => setState(() {
                              _brightness = 0;
                              _contrast = 1;
                            }),
                            child: Text(l10n.photoEditorReset),
                          ),
                      ],
                    ),
                    _SliderRow(
                      icon: Icons.light_mode_outlined,
                      label: l10n.photoEditorBrightness,
                      value: _brightness,
                      min: -0.4,
                      max: 0.4,
                      onChanged: (v) => setState(() => _brightness = v),
                    ),
                    _SliderRow(
                      icon: Icons.contrast,
                      label: l10n.photoEditorContrast,
                      value: _contrast,
                      min: 0.6,
                      max: 1.6,
                      onChanged: (v) => setState(() => _contrast = v),
                    ),
                    const SizedBox(height: 12),

                    // AI EDITING — shown, not yet working.
                    Row(
                      children: [
                        Icon(Icons.auto_awesome, size: 18, color: muted),
                        const SizedBox(width: 8),
                        Text(
                          l10n.photoEditorAi,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: muted,
                          ),
                        ),
                        const SizedBox(width: 8),
                        ComingSoonBadge(label: l10n.photoEditorComingSoon),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: null,
                            icon: const Icon(Icons.layers_clear_outlined),
                            label: Text(
                              l10n.photoEditorRemoveBg,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: null,
                            icon: const Icon(Icons.auto_fix_high_outlined),
                            label: Text(
                              l10n.photoEditorEnhance,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  const _SliderRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Tooltip(message: label, child: Icon(icon, size: 20)),
        Expanded(
          child: Slider(
            inactiveColor: Theme.of(context).colorScheme.outlineVariant,
            value: value.clamp(min, max),
            min: min,
            max: max,
            label: label,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

/// The small "Coming soon" pill next to a feature that is shown but off.
class ComingSoonBadge extends StatelessWidget {
  final String label;

  const ComingSoonBadge({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: scheme.onTertiaryContainer,
        ),
      ),
    );
  }
}
