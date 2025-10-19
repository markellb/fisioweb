import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../supabase_client.dart';

/// Service for handling Supabase storage operations
class StorageService {
  final SupabaseClient _client;
  static const String _profileImagesBucket = 'profileimages';

  StorageService(this._client);

  /// Gets the public URL for a profile image
  /// 
  /// [imagePath] - The path of the image in the storage bucket
  /// Returns the public URL or null if the image path is null or empty
  String? getProfileImageUrl(String? imagePath) {
    if (imagePath == null || imagePath.isEmpty) {
      return null;
    }

    try {
      final publicUrl = _client.storage
          .from(_profileImagesBucket)
          .getPublicUrl(imagePath);
      
      print('🖼️ Generated public URL for profile image: $publicUrl');
      return publicUrl;
    } catch (e) {
      print('❌ Error generating public URL for profile image: $e');
      return null;
    }
  }

  /// Uploads a profile image to the storage bucket
  /// 
  /// [filePath] - The local file path to upload
  /// [fileName] - The name to give the file in storage
  /// Returns the path of the uploaded file or null if upload fails
  Future<String?> uploadProfileImage(String filePath, String fileName) async {
    try {
      print('📤 Uploading profile image: $fileName');
      
      final file = File(filePath);
      await _client.storage
          .from(_profileImagesBucket)
          .upload(fileName, file);
      
      print('✅ Profile image uploaded successfully: $fileName');
      return fileName;
    } catch (e) {
      print('❌ Error uploading profile image: $e');
      return null;
    }
  }

  /// Deletes a profile image from the storage bucket
  /// 
  /// [imagePath] - The path of the image to delete
  /// Returns true if deletion was successful, false otherwise
  Future<bool> deleteProfileImage(String imagePath) async {
    try {
      print('🗑️ Deleting profile image: $imagePath');
      
      await _client.storage
          .from(_profileImagesBucket)
          .remove([imagePath]);
      
      print('✅ Profile image deleted successfully: $imagePath');
      return true;
    } catch (e) {
      print('❌ Error deleting profile image: $e');
      return false;
    }
  }

  /// Checks if a profile image exists in the storage bucket
  /// 
  /// [imagePath] - The path of the image to check
  /// Returns true if the image exists, false otherwise
  Future<bool> profileImageExists(String imagePath) async {
    try {
      final response = await _client.storage
          .from(_profileImagesBucket)
          .list(path: imagePath);
      
      return response.isNotEmpty;
    } catch (e) {
      print('❌ Error checking if profile image exists: $e');
      return false;
    }
  }
}

/// Provider for the StorageService
final storageServiceProvider = Provider<StorageService>((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return StorageService(supabase);
}); 