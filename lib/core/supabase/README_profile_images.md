# Profile Image URL Function

This document explains how to use the function to get the public URL for profile images from the Supabase storage bucket.

## Overview

The function allows you to get the public URL for profile images stored in the `profileimages` bucket in Supabase storage. This is useful for displaying profile images in your Flutter app.

## Files Created

1. **`lib/core/supabase/services/storage_service.dart`** - Main storage service
2. **`lib/core/supabase/providers/patient_provider.dart`** - Updated with profile image methods
3. **`lib/core/supabase/examples/profile_image_example.dart`** - Usage examples

## How to Use

### Method 1: Using PatientNotifier (Recommended)

```dart
// Get the patient notifier
final patientNotifier = ref.read(patientNotifierProvider.notifier);

// Get profile image URL for a patient
final profileImageUrl = patientNotifier.getProfileImageUrl(patient);

// Get profile image URL by path directly
final profileImageUrl = patientNotifier.getProfileImageUrlByPath(patient.profileImage);
```

### Method 2: Using StorageService directly

```dart
// Get the storage service
final storageService = ref.watch(storageServiceProvider);

// Get profile image URL
final profileImageUrl = storageService.getProfileImageUrl(imagePath);
```

## Example Usage in Widgets

### In Profile Screen

```dart
AppAvatar(
  size: AppAvatarSize.md,
  variant: AppAvatarVariant.circular,
  imageUrl: ref.read(patientNotifierProvider.notifier).getProfileImageUrl(patient),
  assetImage: 'assets/images/therapists/patient.jpg', // Fallback image
),
```

### Displaying Profile Image

```dart
final profileImageUrl = ref.read(patientNotifierProvider.notifier).getProfileImageUrl(patient);

if (profileImageUrl != null) {
  ClipRRect(
    borderRadius: BorderRadius.circular(50),
    child: Image.network(
      profileImageUrl,
      width: 100,
      height: 100,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: 100,
          height: 100,
          color: Colors.grey[300],
          child: const Icon(Icons.person, size: 50),
        );
      },
    ),
  );
} else {
  // Show default avatar or placeholder
  Container(
    width: 100,
    height: 100,
    decoration: BoxDecoration(
      color: Colors.grey[300],
      shape: BoxShape.circle,
    ),
    child: const Icon(Icons.person, size: 50),
  );
}
```

## Function Details

### `getProfileImageUrl(PatientModel patient)`

- **Parameters**: `PatientModel` - The patient model containing the profile image path
- **Returns**: `String?` - The public URL or null if no profile image is set
- **Usage**: Use when you have a patient model and want to get their profile image URL

### `getProfileImageUrlByPath(String? imagePath)`

- **Parameters**: `String?` - The path of the image in the storage bucket
- **Returns**: `String?` - The public URL or null if the path is null or empty
- **Usage**: Use when you have the image path directly

### `StorageService.getProfileImageUrl(String? imagePath)`

- **Parameters**: `String?` - The path of the image in the storage bucket
- **Returns**: `String?` - The public URL or null if the path is null or empty
- **Usage**: Direct access to the storage service

## Storage Bucket Configuration

The function assumes you have a Supabase storage bucket named `profileimages`. Make sure:

1. The bucket exists in your Supabase project
2. The bucket has public access enabled
3. The bucket policies allow reading the images

## Error Handling

The function includes error handling and will:

- Return `null` if the image path is null or empty
- Log errors to the console for debugging
- Handle Supabase storage errors gracefully

## Additional Storage Service Methods

The `StorageService` also provides additional methods:

- `uploadProfileImage(String filePath, String fileName)` - Upload a profile image
- `deleteProfileImage(String imagePath)` - Delete a profile image
- `profileImageExists(String imagePath)` - Check if a profile image exists

## Example with Error Handling

```dart
try {
  final profileImageUrl = ref.read(patientNotifierProvider.notifier).getProfileImageUrl(patient);
  
  if (profileImageUrl != null) {
    // Use the URL
    print('Profile image URL: $profileImageUrl');
  } else {
    // Handle case where no profile image is set
    print('No profile image available');
  }
} catch (e) {
  print('Error getting profile image URL: $e');
  // Handle error appropriately
}
```

## Testing

You can test the function by:

1. Running the example screens in `lib/core/supabase/examples/profile_image_example.dart`
2. Checking the console logs for debugging information
3. Verifying that the generated URLs are accessible

## Notes

- The function assumes the Supabase client is properly initialized
- Make sure your Supabase project has the correct storage bucket configuration
- The function is designed to work with the existing patient provider pattern
- Error handling is built-in to prevent app crashes 