import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:zuvo/utils/constants/colors.dart';

class CloudHelperFunctions {
  static Widget? checkSingleRecordState<T>(AsyncSnapshot<T> snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: CircleDualDotsLoader(
          dotColor: ConstantColors.primary,
          size: 12,
          color: ConstantColors.primary,
          duration: 2000,
        ),
      );
    }

    if (!snapshot.hasData || snapshot.data == null) {
      return const Center(child: Text('No Data Found!'));
    }

    if (snapshot.hasError) {
      return const Center(child: Text('Something Went Wrong.'));
    }

    return null;
  }

  static Widget? checkMultiRecordState<T>({
    required AsyncSnapshot<List<T>> snapshot,
    Widget? loader,
    Widget? error,
    Widget? nothingFound,
  }) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      if (loader != null) return loader;
      return Center(
        child: CircleDualDotsLoader(
          dotColor: ConstantColors.primary,
          size: 12,
          color: ConstantColors.primary,
          duration: 2000,
        ),
      );
    }

    if (!snapshot.hasData || snapshot.data == null || snapshot.data!.isEmpty) {
      if (nothingFound != null) return nothingFound;
      return const Center(child: Text('No Data Found!'));
    }

    if (snapshot.hasError) {
      if (error != null) return error;
      return const Center(child: Text('Something Went Wrong.'));
    }

    return null;
  }

  static Future<String> getURLFromFilePathAndName(String path) async {
    try {
      if (path.isEmpty) return '';
      final ref = FirebaseStorage.instance.ref().child(path);
      final url = await ref.getDownloadURL();
      return url;
    } on FirebaseException catch (e) {
      throw e.message!;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something Went Wrong.';
    }
  }

  static Future<String> getURLFromURI(String url) async {
    try {
      if (url.isEmpty) return '';
      final ref = FirebaseStorage.instance.refFromURL(url);
      final downloadUrl = await ref.getDownloadURL();
      return downloadUrl;
    } on FirebaseException catch (e) {
      throw e.message!;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something Went Wrong.';
    }
  }

  static Future<String> uploadFileToFirebaseStorage(
    String path,
    String name,
    String type,
    Uint8List data,
  ) async {
    try {
      final ref = FirebaseStorage.instance.ref().child(path).child(name);
      await ref.putData(data);
      return await ref.getDownloadURL();
    } on FirebaseException catch (e) {
      throw e.message!;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something Went Wrong.';
    }
  }

  static Future<String> uploadImageToFirebaseStorage(
    String path,
    String name,
    Uint8List data,
  ) async {
    return await uploadFileToFirebaseStorage(path, name, 'image', data);
  }

  static Future<String> uploadVideoToFirebaseStorage(
    String path,
    String name,
    Uint8List data,
  ) async {
    return await uploadFileToFirebaseStorage(path, name, 'video', data);
  }

  static Future<String> uploadAudioToFirebaseStorage(
    String path,
    String name,
    Uint8List data,
  ) async {
    return await uploadFileToFirebaseStorage(path, name, 'audio', data);
  }

  static Future<String> uploadDocumentToFirebaseStorage(
    String path,
    String name,
    Uint8List data,
  ) async {
    return await uploadFileToFirebaseStorage(path, name, 'document', data);
  }
}
