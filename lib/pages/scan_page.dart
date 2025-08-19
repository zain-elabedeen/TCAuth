import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});
  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  bool _cameraReady = false;
  bool _isScanning = false;
  bool _flashOn = false;

  // Mock AI result fields you already use
  String? _scannedCardName;
  String? _scannedCardSet;
  String? _predictedGrade;
  double? _confidence;

  // Captured/cropped image (from scanner or gallery)
  File? _croppedImage;

  @override
  void initState() {
    super.initState();
    _ensurePermissions();
  }

  Future<void> _ensurePermissions() async {
    if (kIsWeb) {
      setState(() => _cameraReady = true);
      return;
    }
    final cam = await Permission.camera.request();
    if (!cam.isGranted) return;
    setState(() => _cameraReady = true);
    // Auto-launch native scanner on iOS/Android when permissions granted
    if (mounted && !kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _startDocScan();
      });
    }
  }

  // ===== Top bar (close + flash) =====
  Widget _buildTopBar() {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _circleBtn(Icons.close, onTap: () => Navigator.maybePop(context)),
            _circleBtn(
              _flashOn ? Icons.flash_on : Icons.flash_off,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Flash toggle is not available in this scanner version.',
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _startDocScan() async {
    if (kIsWeb) {
      _showErrorDialog(
        'Document scanner is not supported on web. Use the gallery button.',
      );
      return;
    }
    try {
      setState(() => _isScanning = true);
      // flutter_doc_scanner 0.0.16 API: returns List<String>? file paths on mobile
      final List<String>? scanned = await FlutterDocScanner().getScanDocuments(
        page: 1,
      );
      if (!mounted) return;
      setState(() => _isScanning = false);

      if (scanned == null || scanned.isEmpty) {
        _showErrorDialog('No document detected. Please try again.');
        return;
      }

      final path = scanned.first;
      File raw = File(path);
      File padded = await _padImageFile(
        raw,
        percent: 0.26, // a bit more than default to guarantee safe margin
        minPadPx: 82,
      );
      setState(() {
        _croppedImage = padded;
      });

      // Simulate AI pipeline
      setState(() => _isScanning = true);
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      setState(() {
        _scannedCardName = 'Charizard';
        _scannedCardSet = 'Base Set';
        _predictedGrade = 'PSA 9';
        _confidence = 0.86;
        _isScanning = false;
      });
      _showScanResults();
    } on PlatformException catch (e) {
      if (!mounted) return;
      setState(() => _isScanning = false);
      _showErrorDialog('Scan failed: ${e.message ?? e.code}');
    } catch (e) {
      if (!mounted) return;
      setState(() => _isScanning = false);
      _showErrorDialog('Unexpected error: $e');
    }
  }

  // ===== Bottom controls (no zoom; scanner manages zoom/AF) =====
  Widget _buildBottomControls() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.92),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(width: 52), // spacer (was zoom)
            const SizedBox(width: 74, height: 74), // aligns under shutter
            IconButton(
              onPressed: _pickImageFromGallery,
              icon: const Icon(Icons.search, size: 28),
            ),
          ],
        ),
      ),
    );
  }

  // ===== UI helpers =====
  Widget _circleBtn(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.35),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }

  void _showErrorDialog(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Error'),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showScanResults() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Scan Results',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              if (_croppedImage != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    _croppedImage!,
                    height: 220,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 16),
              ],

              _infoRow('Card Name', _scannedCardName ?? 'Unknown'),
              _infoRow('Set', _scannedCardSet ?? 'Unknown'),
              _infoRow('Predicted Grade', _predictedGrade ?? 'Unknown'),
              _infoRow(
                'Confidence',
                '${((_confidence ?? 0) * 100).toStringAsFixed(1)}%',
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Save to Collection'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Scan Again'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImageFromGallery() async {
    if (!kIsWeb) {
      final photosStatus = await Permission.photos.request();
      if (!photosStatus.isGranted && !photosStatus.isLimited) {
        _showErrorDialog('Photo permission is required to pick an image.');
        return;
      }
    }
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    File raw = File(image.path);
    File padded = await _padImageFile(raw, percent: 0.26, minPadPx: 82);
    setState(() {
      _croppedImage = padded;
      _isScanning = true;
    });

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      _scannedCardName = 'Pikachu';
      _scannedCardSet = 'Base Set';
      _predictedGrade = 'PSA 10';
      _confidence = 0.92;
      _isScanning = false;
    });
    _showScanResults();
  }

  // Helper to add a uniform border around the image and save as new file
  Future<File> _padImageFile(
    File input, {
    double percent = 0.24, // add ~18% border around each side by default
    int bgColor = 0xFFFFFFFF,
    int minPadPx = 84, // ensure at least 40px padding even on small images
  }) async {
    final bytes = await input.readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return input;

    // Compute padding using the larger of percent-based or minimum pixels
    final padX = [
      (decoded.width * percent).round(),
      minPadPx,
    ].reduce((a, b) => a > b ? a : b);
    final padY = [
      (decoded.height * percent).round(),
      minPadPx,
    ].reduce((a, b) => a > b ? a : b);

    final canvasW = decoded.width + padX * 2;
    final canvasH = decoded.height + padY * 2;

    // Create padded canvas and composite the original image centered
    final canvas = img.Image(width: canvasW, height: canvasH);
    img.fill(canvas, color: img.ColorUint8.rgba(255, 255, 255, 255));
    img.compositeImage(canvas, decoded, dstX: padX, dstY: padY);

    final outBytes = img.encodeJpg(canvas, quality: 95);
    final tmpDir = await getTemporaryDirectory();
    final outPath =
        '${tmpDir.path}/scan_padded_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final outFile = File(outPath);
    await outFile.writeAsBytes(outBytes, flush: true);
    return outFile;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: !_cameraReady
          ? _permissionPlaceholder()
          : Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 60, // ⬅ adjust spacing from bottom
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        kIsWeb
                            ? 'Scanner is not supported on web. Use the gallery button below.'
                            : 'Tap the button to scan the card with auto-detect & crop',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 24), // ⬅ increase spacing
                      if (!kIsWeb)
                        GestureDetector(
                          onTap: _startDocScan,
                          child: Container(
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 12,
                                ),
                              ],
                              border: Border.all(
                                color: Colors.black12,
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // Our custom top bar
                _buildTopBar(),
                // Instruction text near bottom (above our bottom controls)
                Positioned(
                  left: 24,
                  right: 24,
                  bottom: 170,
                  child: Text(
                    'Position the card inside the frame and tap the shutter',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.95),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      shadows: const [
                        Shadow(
                          blurRadius: 4,
                          color: Colors.black54,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
                // Bottom controls (gallery button, etc.)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _buildBottomControls(),
                ),
                if (_isScanning)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black54,
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(color: Colors.white),
                            SizedBox(height: 16),
                            Text(
                              'Analyzing card...',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _permissionPlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.lock, size: 48, color: Colors.grey),
          const SizedBox(height: 12),
          const Text('Camera permission is required to scan cards.'),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: openAppSettings,
            child: const Text('Open iOS Settings'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _pickImageFromGallery,
            icon: const Icon(Icons.photo_library),
            label: const Text('Use Gallery Instead'),
          ),
        ],
      ),
    );
  }
}
