import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';

class CloudinaryService {
  // 1. Ensure this matches your Dashboard exactly
  static const String _cloudName = "";

  // 2. Ensure this is the name of your "Unsigned" preset
  static const String _uploadPreset = "";

  static final CloudinaryPublic _cloudinary = CloudinaryPublic(
    _cloudName,
    _uploadPreset,
    cache: false,
  );

  static Future<String?> uploadImage(XFile file) async {
    try {
      // Use fromFile for better compatibility with XFile
      CloudinaryResponse response = await _cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          file.path,
          identifier: file.name,
          resourceType: CloudinaryResourceType.Image,
        ),
      );

      return response.secureUrl;
    } catch (e) {
      // This will now print the specific reason (like 'Invalid preset')
      debugPrint("Cloudinary Upload Error: $e");
      return null;
    }
  }
}