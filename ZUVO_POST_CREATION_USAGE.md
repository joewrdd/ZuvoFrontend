# Zuvo Post Creation Controller Usage Guide

## 📋 Table of Contents
- [Setup & Initialization](#setup--initialization)
- [Gallery & Media Management](#gallery--media-management)
- [Content Management](#content-management)
- [Firebase Storage Integration](#firebase-storage-integration)
- [Post Creation Flow](#post-creation-flow)
- [Draft Management](#draft-management)
- [Error Handling](#error-handling)
- [UI Integration Examples](#ui-integration-examples)

---

## 🚀 Setup & Initialization

### Controller Registration
```dart
// In your main.dart or dependency injection setup
Get.put(PostCreationController());

// Access the controller anywhere
final postController = PostCreationController.instance;
// or
final postController = Get.find<PostCreationController>();
```

### Environment Variables Required
```env
# In your .env file
FIREBASE_STORAGE_BUCKET=zuvo-368be.appspot.com
FIREBASE_PROJECT_ID=zuvo-368be
FIREBASE_APP_ID=1:974601778620:ios:87d38ff742ed272b68e7b9
```

---

## 📷 Gallery & Media Management

### Gallery Loading & Permissions
```dart
class PostScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PostCreationController());
    
    return Obx(() {
      if (controller.isLoadingGallery) {
        return Center(child: CircularProgressIndicator());
      }
      
      if (controller.mediaError != null) {
        return Center(child: Text(controller.mediaError!));
      }
      
      return GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
        itemCount: controller.galleryAssets.length,
        itemBuilder: (context, index) {
          final asset = controller.galleryAssets[index];
          return GestureDetector(
            onTap: () => controller.selectAsset(asset),
            child: Stack(
              children: [
                AssetEntityImage(asset, isOriginal: false),
                
                // Selection indicator
                if (controller.isAssetSelected(asset))
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${controller.getAssetSelectionIndex(asset)}',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      );
    });
  }
}
```

### Multi-Select Toggle
```dart
// Toggle multi-select mode
ElevatedButton(
  onPressed: controller.toggleMultiSelectMode,
  child: Obx(() => Text(
    controller.isMultiSelectMode ? 'Single Select' : 'Multi Select',
  )),
);

// Show selected count
Obx(() => Text('Selected: ${controller.selectedAssets.length}/10'));
```

### Current Selected Image Display
```dart
class CurrentImageView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    
    return Obx(() {
      final asset = controller.selectedAsset;
      if (asset == null) {
        return Container(
          height: 300,
          color: Colors.grey[300],
          child: Center(child: Text('No image selected')),
        );
      }
      
      return Container(
        height: 300,
        child: AssetEntityImage(asset, isOriginal: false, fit: BoxFit.cover),
      );
    });
  }
}
```

---

## ✍️ Content Management

### Caption Input with Validation
```dart
class AddCaptionWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller.captionController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Add a caption...',
            border: InputBorder.none,
          ),
          onChanged: (value) => controller.updateCaption(value),
        ),
        
        // Caption error display
        Obx(() => controller.captionError != null
          ? Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                controller.captionError!,
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
            )
          : SizedBox.shrink()),
          
        // Character count
        Obx(() => Align(
          alignment: Alignment.bottomRight,
          child: Text(
            '${controller.captionController.text.length}/${controller.maxCaptionLength}',
            style: TextStyle(
              color: controller.captionController.text.length > controller.maxCaptionLength
                  ? Colors.red
                  : Colors.grey,
              fontSize: 12,
            ),
          ),
        )),
      ],
    );
  }
}
```

### Location Selection
```dart
// Set location from LocationController
class LocationSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    final locationController = Get.find<LocationController>();
    
    return Column(
      children: [
        ListTile(
          title: Text('Add location'),
          trailing: Icon(Icons.chevron_right),
          onTap: () => _showLocationBottomSheet(context),
        ),
        
        // Selected location display
        Obx(() => controller.selectedLocation != null
          ? Chip(
              label: Text(controller.selectedLocation!.name),
              onDeleted: () => controller.setLocation(null),
            )
          : SizedBox.shrink()),
      ],
    );
  }
  
  void _showLocationBottomSheet(BuildContext context) {
    final controller = PostCreationController.instance;
    final locationController = Get.find<LocationController>();
    
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        height: 400,
        child: Obx(() => ListView.builder(
          itemCount: locationController.displayedLocations.length,
          itemBuilder: (context, index) {
            final location = locationController.displayedLocations[index];
            return ListTile(
              title: Text(location.name),
              subtitle: Text(location.address),
              trailing: location.distance != null
                  ? Text('${location.distance!.toStringAsFixed(1)}km')
                  : null,
              onTap: () {
                controller.setLocation(location);
                Get.back();
              },
            );
          },
        )),
      ),
    );
  }
}
```

### Tags Management
```dart
class TagsInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    final tagController = TextEditingController();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tag input
        TextField(
          controller: tagController,
          decoration: InputDecoration(
            hintText: 'Add tags...',
            suffixIcon: IconButton(
              icon: Icon(Icons.add),
              onPressed: () {
                if (tagController.text.trim().isNotEmpty) {
                  controller.addTag(tagController.text.trim());
                  tagController.clear();
                }
              },
            ),
          ),
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              controller.addTag(value.trim());
              tagController.clear();
            }
          },
        ),
        
        // Tags display
        Obx(() => Wrap(
          spacing: 8,
          children: controller.selectedTags.map((tag) => Chip(
            label: Text(tag),
            onDeleted: () => controller.removeTag(tag),
          )).toList(),
        )),
        
        // Tags error
        Obx(() => controller.tagsError != null
          ? Text(controller.tagsError!, style: TextStyle(color: Colors.red))
          : SizedBox.shrink()),
      ],
    );
  }
}
```

---

## 🔥 Firebase Storage Integration

### Automatic Upload Process
The controller automatically handles:

1. **File Validation**: Size limits (100MB images, 4GB videos)
2. **Path Generation**: `posts/{userId}/{postId}/image_1_{timestamp}.jpg`
3. **Metadata**: User ID, post ID, upload time, file index
4. **Progress Monitoring**: Real-time upload progress
5. **Error Handling**: Firebase exceptions and network issues

### Upload Progress Display
```dart
class UploadProgress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    
    return Obx(() {
      if (!controller.isUploadingMedia) return SizedBox.shrink();
      
      return Container(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 8),
            Text('Uploading media files...'),
            if (controller.mediaError != null)
              Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  controller.mediaError!,
                  style: TextStyle(color: Colors.red),
                ),
              ),
          ],
        ),
      );
    });
  }
}
```

---

## 📝 Post Creation Flow

### Settings Configuration
```dart
class PostSettings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    
    return Column(
      children: [
        // Visibility setting
        ListTile(
          title: Text('Audience'),
          trailing: Obx(() => DropdownButton<PostVisibility>(
            value: controller.postVisibility,
            items: PostVisibility.values.map((visibility) => 
              DropdownMenuItem(
                value: visibility,
                child: Text(visibility.value),
              ),
            ).toList(),
            onChanged: (value) => controller.setVisibility(value!),
          )),
        ),
        
        // Comments toggle
        Obx(() => SwitchListTile(
          title: Text('Turn off commenting'),
          value: !controller.commentsEnabled,
          onChanged: (_) => controller.toggleComments(),
        )),
        
        // Hide like count
        Obx(() => SwitchListTile(
          title: Text('Hide like count on this post'),
          value: controller.hideLikeCount,
          onChanged: (_) => controller.toggleHideLikeCount(),
        )),
        
        // Hide share count
        Obx(() => SwitchListTile(
          title: Text('Hide share count on this post'),
          value: controller.hideShareCount,
          onChanged: (_) => controller.toggleHideShareCount(),
        )),
        
        // AI label
        Obx(() => SwitchListTile(
          title: Text('Add AI Label'),
          value: controller.aiLabelEnabled,
          onChanged: (_) => controller.toggleAiLabel(),
        )),
      ],
    );
  }
}
```

### Post Creation Button
```dart
class CreatePostButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    
    return Obx(() => ElevatedButton(
      onPressed: controller.canCreatePost && !controller.isCreatingPost
          ? controller.createPost
          : null,
      child: controller.isCreatingPost
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                SizedBox(width: 8),
                Text('Creating...'),
              ],
            )
          : Text('Share'),
    ));
  }
}
```

---

## 💾 Draft Management

### Auto-Save Draft
```dart
// Save draft automatically when user makes changes
class PostDraftManager extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    
    return WillPopScope(
      onWillPop: () async {
        if (controller.hasUnsavedChanges) {
          controller.saveDraft();
          return await _showExitDialog(context);
        }
        return true;
      },
      child: YourPostScreen(),
    );
  }
  
  Future<bool> _showExitDialog(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Save Draft?'),
        content: Text('You have unsaved changes. Save as draft?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Discard'),
          ),
          TextButton(
            onPressed: () {
              PostCreationController.instance.saveDraft();
              Navigator.of(context).pop(true);
            },
            child: Text('Save Draft'),
          ),
        ],
      ),
    ) ?? false;
  }
}
```

### Load Draft
```dart
// Load saved draft when screen opens
@override
void onInit() {
  super.onInit();
  loadDraft(); // Load any saved draft
}
```

---

## ❌ Error Handling

### Comprehensive Error Display
```dart
class PostErrorHandler extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PostCreationController.instance;
    
    return Obx(() {
      String? errorMessage;
      
      if (controller.generalError != null) {
        errorMessage = controller.generalError;
      } else if (controller.mediaError != null) {
        errorMessage = controller.mediaError;
      } else if (controller.captionError != null) {
        errorMessage = controller.captionError;
      } else if (controller.tagsError != null) {
        errorMessage = controller.tagsError;
      }
      
      if (errorMessage == null) return SizedBox.shrink();
      
      return Container(
        margin: EdgeInsets.all(16),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.red.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 20),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                errorMessage,
                style: TextStyle(color: Colors.red),
              ),
            ),
            IconButton(
              icon: Icon(Icons.close, size: 18),
              onPressed: controller.clearAllErrors,
            ),
          ],
        ),
      );
    });
  }
}
```

---

## 🎯 Complete Integration Example

### Full Post Creation Screen
```dart
class PostCreationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PostCreationController());
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Post'),
        actions: [
          CreatePostButton(),
        ],
      ),
      body: Form(
        key: controller.postFormKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Error display
              PostErrorHandler(),
              
              // Selected images display
              ImageListBuilderWidget(),
              
              // Caption input
              AddCaptionWidget(),
              
              // Location selection
              LocationSelection(),
              
              // Tags input
              TagsInput(),
              
              // Settings
              PostSettings(),
              
              // Upload progress
              UploadProgress(),
            ],
          ),
        ),
      ),
    );
  }
}
```

## 🔧 Key Features

✅ **Firebase Storage Integration** with automatic uploads  
✅ **File size validation** (Instagram/Facebook standards)  
✅ **Real-time upload progress** monitoring  
✅ **Draft management** with auto-save  
✅ **Multi-media support** (images and videos)  
✅ **Comprehensive validation** for all fields  
✅ **Error handling** with user-friendly messages  
✅ **Gallery management** with multi-select  
✅ **Location integration** ready  
✅ **Tag management** system  
✅ **Post settings** configuration  

The controller handles the complete post creation flow from media selection to upload and posting, with robust error handling and a seamless user experience!