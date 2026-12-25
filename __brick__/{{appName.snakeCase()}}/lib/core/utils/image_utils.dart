import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

/// Utility class for handling platform-specific image operations
class ImageUtils {
  const ImageUtils._();

  /// Creates an appropriate Image widget based on the platform
  static Widget buildImage({
    required String imagePath,
    double? height,
    double? width,
    BoxFit? fit,
    ImageErrorWidgetBuilder? errorBuilder,
  }) {
    if (kIsWeb || imagePath.startsWith('http')) {
      // For web, we use Image.network with a data URL
      return Image.network(
        imagePath,
        height: height,
        width: width,
        fit: fit,
        errorBuilder: errorBuilder,
      );
    } else {
      // For mobile platforms, we use Image.file
      return Image.file(
        File(imagePath),
        height: height,
        width: width,
        fit: fit,
        errorBuilder: errorBuilder,
      );
    }
  }

  /// Handles image picking with platform-specific considerations
  /// Returns the path to the permanently saved image, or null if picking failed
  static Future<String?> pickImage({
    required ImagePicker picker,
    ImageSource source = ImageSource.gallery,
    double maxWidth = 1024,
    double maxHeight = 1024,
    int imageQuality = 85,
  }) async {
    try {
      final image = await picker.pickImage(
        source: source,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        imageQuality: imageQuality,
      );

      if (image == null) {
        return null;
      }

      // On web, return the path as-is (it's likely a data URL or network path)
      if (kIsWeb) {
        return image.path;
      }

      // On mobile platforms, copy the image to a permanent location
      // The image_picker stores images in a temporary directory that gets cleaned up
      // We need to save it to the app's documents directory to persist it
      final appDocDir = await getApplicationDocumentsDirectory();
      final journalImagesDir = Directory(
        path.join(appDocDir.path, 'journal_images'),
      );

      // Create the directory if it doesn't exist
      if (!journalImagesDir.existsSync()) {
        await journalImagesDir.create(recursive: true);
      }

      // Generate a unique filename using timestamp and original filename
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final originalFileName = path.basename(image.path);
      final uniqueFileName = 'journal_${timestamp}_$originalFileName';
      final permanentPath = path.join(journalImagesDir.path, uniqueFileName);

      // Copy the temporary image file to the permanent location
      final sourceFile = File(image.path);
      final destinationFile = await sourceFile.copy(permanentPath);

      // Verify the file was copied successfully
      if (destinationFile.existsSync()) {
        debugPrint('Image saved to permanent location: $permanentPath');
        return permanentPath;
      } else {
        debugPrint('Failed to save image to permanent location');
        return null;
      }
    } catch (e, stackTrace) {
      debugPrint('Error picking image: $e');
      debugPrint('Stack trace: $stackTrace');
      return null;
    }
  }
}
