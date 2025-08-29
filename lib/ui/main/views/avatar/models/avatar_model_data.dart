import '../../../../../utils/constants/images.dart';
import '../../../../../utils/constants/texts.dart';
import '../../../../../utils/enums/enums.dart';

class AvatarData {
  final int id;
  final String name;
  final String image;
  final String containerImage;
  final double price;
  final AvatarType type;
  final int available;
  final int total;

  const AvatarData({
    required this.id,
    required this.name,
    required this.image,
    required this.containerImage,
    required this.price,
    required this.type,
    required this.available,
    required this.total,
  });
}

class AvatarDataJson {
  static const List<AvatarData> avatars = [
    AvatarData(
      id: 1,
      name: ConstantTexts.zuvTextMain1,
      image: ConstantImages.zuvDesignMain1,
      containerImage: ConstantImages.zuvContainer1,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 2,
      name: ConstantTexts.zuvTextMain2,
      image: ConstantImages.zuvDesignMain2,
      containerImage: ConstantImages.zuvContainer2,
      price: 9.99,
      type: AvatarType.limited,
      available: 0,
      total: 30,
    ),
    AvatarData(
      id: 3,
      name: ConstantTexts.zuvTextMain3,
      image: ConstantImages.zuvDesignMain3,
      containerImage: ConstantImages.zuvContainer3,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 4,
      name: ConstantTexts.zuvTextMain4,
      image: ConstantImages.zuvDesignMain4,
      containerImage: ConstantImages.zuvContainer4,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 5,
      name: ConstantTexts.zuvTextMain5,
      image: ConstantImages.zuvDesignMain5,
      containerImage: ConstantImages.zuvContainer5,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 6,
      name: ConstantTexts.zuvTextMain6,
      image: ConstantImages.zuvDesignMain6,
      containerImage: ConstantImages.zuvContainer6,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 50,
    ),
    AvatarData(
      id: 7,
      name: ConstantTexts.zuvTextMain7,
      image: ConstantImages.zuvDesignMain7,
      containerImage: ConstantImages.zuvContainer7,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 8,
      name: ConstantTexts.zuvTextMain8,
      image: ConstantImages.zuvDesignMain8,
      containerImage: ConstantImages.zuvContainer8,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 9,
      name: ConstantTexts.zuvTextMain9,
      image: ConstantImages.zuvDesignMain9,
      containerImage: ConstantImages.zuvContainer9,
      price: 9.99,
      type: AvatarType.hot,
      available: 0,
      total: 45,
    ),
    AvatarData(
      id: 10,
      name: ConstantTexts.zuvTextMain10,
      image: ConstantImages.zuvDesignMain10,
      containerImage: ConstantImages.zuvContainer10,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 11,
      name: ConstantTexts.zuvTextMain11,
      image: ConstantImages.zuvDesignMain11,
      containerImage: ConstantImages.zuvContainer11,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 12,
      name: ConstantTexts.zuvTextMain12,
      image: ConstantImages.zuvDesignMain12,
      containerImage: ConstantImages.zuvContainer12,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 50,
    ),
    AvatarData(
      id: 13,
      name: ConstantTexts.zuvTextMain13,
      image: ConstantImages.zuvDesignMain13,
      containerImage: ConstantImages.zuvContainer13,
      price: 12.99,
      type: AvatarType.hot,
      available: 0,
      total: 55,
    ),
    AvatarData(
      id: 14,
      name: ConstantTexts.zuvTextMain14,
      image: ConstantImages.zuvDesignMain14,
      containerImage: ConstantImages.zuvContainer14,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 15,
      name: ConstantTexts.zuvTextMain15,
      image: ConstantImages.zuvDesignMain15,
      containerImage: ConstantImages.zuvContainer15,
      price: 12.99,
      type: AvatarType.hot,
      available: 0,
      total: 55,
    ),
    AvatarData(
      id: 16,
      name: ConstantTexts.zuvTextMain16,
      image: ConstantImages.zuvDesignMain16,
      containerImage: ConstantImages.zuvContainer16,
      price: 15.99,
      type: AvatarType.limited,
      available: 0,
      total: 20,
    ),
    AvatarData(
      id: 17,
      name: ConstantTexts.zuvTextMain17,
      image: ConstantImages.zuvDesignMain17,
      containerImage: ConstantImages.zuvContainer17,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 22,
    ),
    AvatarData(
      id: 18,
      name: ConstantTexts.zuvTextMain18,
      image: ConstantImages.zuvDesignMain18,
      containerImage: ConstantImages.zuvContainer18,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 19,
      name: ConstantTexts.zuvTextMain19,
      image: ConstantImages.zuvDesignMain19,
      containerImage: ConstantImages.zuvContainer19,
      price: 6.99,
      type: AvatarType.normal,
      available: 0,
      total: 88,
    ),
    AvatarData(
      id: 20,
      name: ConstantTexts.zuvTextMain20,
      image: ConstantImages.zuvDesignMain20,
      containerImage: ConstantImages.zuvContainer20,
      price: 19.99,
      type: AvatarType.limited,
      available: 0,
      total: 15,
    ),
    AvatarData(
      id: 21,
      name: ConstantTexts.zuvTextMain21,
      image: ConstantImages.zuvDesignMain21,
      containerImage: ConstantImages.zuvContainer21,
      price: 6.99,
      type: AvatarType.normal,
      available: 0,
      total: 92,
    ),
    AvatarData(
      id: 22,
      name: ConstantTexts.zuvTextMain22,
      image: ConstantImages.zuvDesignMain22,
      containerImage: ConstantImages.zuvContainer22,
      price: 4.99,
      type: AvatarType.normal,
      available: 0,
      total: 100,
    ),
    AvatarData(
      id: 23,
      name: ConstantTexts.zuvTextMain23,
      image: ConstantImages.zuvDesignMain23,
      containerImage: ConstantImages.zuvContainer23,
      price: 19.99,
      type: AvatarType.limited,
      available: 0,
      total: 13,
    ),
  ];

  static AvatarData? getById(int id) {
    try {
      return avatars.firstWhere((avatar) => avatar.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<AvatarData> getByType(AvatarType type) {
    return avatars.where((avatar) => avatar.type == type).toList();
  }

  static List<AvatarData> getAvailableAvatars() {
    return avatars.where((avatar) => avatar.available > 0).toList();
  }
}
