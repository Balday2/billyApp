

import 'package:billy/enums/user_role_enum.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:billy/utils/formatters/formatter.dart';


class UserModel {
   String? id;
  final String username;
  final String email;
  final UserRoleEnum role;
  final String phoneNumber;
  String? selectedStore;
  List<dynamic>? assignedStoreIds;
  String profilePicture;
  DateTime? createdOn;
  DateTime? updatedOn;

  /// Constructor for UserModel.
  UserModel({
    this.id, 
    required this.username, 
    required this.email, 
    required this.phoneNumber, 
    required this.role,
    required this.selectedStore,
    this.assignedStoreIds,
    required this.profilePicture,
    this.createdOn,
    this.updatedOn
  });


  /// Helper function to format phone number.
  String get formattedPhoneNo => XFormatter.formatPhoneNumber(phoneNumber);

  /// static function to create an empty user
  static UserModel empty() => UserModel(
    id: '',
    username: '',
    email: '',
    phoneNumber: '',
    selectedStore: '',
    role: UserRoleEnum.guest,
    assignedStoreIds: [],
    profilePicture: XImages.userAvatar,
    createdOn: DateTime.now(),
    updatedOn: DateTime.now()
  );

  /// convert model toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'role': role.name,
      'selectedStore': selectedStore,
      'phoneNumber': phoneNumber,
      'profilePicture': profilePicture,
      'assignedStoreIds': assignedStoreIds,
      'createdOn': createdOn,
      'updatedOn': updatedOn
    };
  }

  /// factory method to create UserModel from firebase document snapshot
  factory UserModel.fromSnapshot(Map<String, dynamic> document){
    // if(document.data() != null){
      final data = document;
      return UserModel(
        // id: document.id,
        username: data['username'] ?? '',
        email: data['email'] ?? '',
        selectedStore: data['selectedStore'] ?? '',
        role: getUserRoleEnum(data['role'] ?? ''),
        assignedStoreIds: data['assignedStoreIds'],
        phoneNumber: data['phoneNumber'] ?? '',
        profilePicture: data['profilePicture'] ?? '',
        createdOn: data['createdOn'] ?? DateTime.now(),
        updatedOn: data['updatedOn'] ?? DateTime.now()
      );
    // }
    // return UserModel.empty();
  }

}