# Gallery Setup Guide

The gallery now uses local assets instead of Supabase. This makes it easier to manage and doesn't require any external services.

## How to Add Images to Your Gallery

### Step 1: Add Images to Assets Folder

1. Create a `gallery` folder inside your `assets` folder:
   ```
   assets/
     gallery/
       image1.jpg
       image2.jpg
       image3.png
   ```

2. Add your gallery images to the `assets/gallery/` folder
   - Supported formats: JPG, PNG, WEBP, GIF
   - Recommended: Use optimized images for web (under 500KB each)

### Step 2: Update the Gallery List

1. Open `lib/common/gallery.dart`
2. Find the `galleryItems` list (around line 20)
3. Add entries for each image:

```dart
final List<GalleryItem> galleryItems = [
  GalleryItem(
    imagePath: 'assets/gallery/image1.jpg',
    heading: 'My First Project',
    description: 'A beautiful project I worked on using Flutter and modern design principles.',
  ),
  GalleryItem(
    imagePath: 'assets/gallery/image2.jpg',
    heading: 'Mobile App Design',
    description: 'Responsive mobile application with beautiful UI/UX.',
  ),
  GalleryItem(
    imagePath: 'assets/gallery/image3.png',
    heading: 'Web Development',
    description: 'Modern web application built with Flutter for web.',
  ),
];
```

### Step 3: Update pubspec.yaml (Already Done)

The `assets/gallery/` folder is already included in `pubspec.yaml`, so your images will be automatically included.

### Step 4: Test Your Gallery

1. Run `flutter pub get` to ensure assets are registered
2. Run your app: `flutter run`
3. Navigate to the Gallery page to see your images

## Tips

- **Image Optimization**: Compress your images before adding them to reduce app size
- **Consistent Sizing**: Use similar aspect ratios for a cleaner grid layout
- **Descriptions**: Keep descriptions concise (2-3 lines max for best display)
- **Order**: Images appear in the order you list them in `galleryItems`

## Example Gallery Item

```dart
GalleryItem(
  imagePath: 'assets/gallery/portfolio-screenshot.jpg',
  heading: 'Portfolio Website',
  description: 'My personal portfolio website built with Flutter, showcasing my projects and skills.',
),
```

## Removing Images

To remove an image from the gallery:
1. Remove the `GalleryItem` entry from the `galleryItems` list
2. Optionally delete the image file from `assets/gallery/` to reduce app size

