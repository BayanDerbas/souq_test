import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'user_model.g.dart';

@JsonSerializable()
class GeolocationModel {
  final String? lat;
  final String? long;

  GeolocationModel({this.lat, this.long});

  factory GeolocationModel.fromJson(Map<String, dynamic> json) =>
      _$GeolocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeolocationModelToJson(this);
}

@JsonSerializable()
class AddressModel {
  final GeolocationModel? geolocation;
  final String? city;
  final String? street;
  final int? number;
  final String? zipcode;

  AddressModel({
    this.geolocation,
    this.city,
    this.street,
    this.number,
    this.zipcode,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
}

@JsonSerializable()
class NameModel {
  final String? firstname;
  final String? lastname;

  NameModel({this.firstname, this.lastname});

  factory NameModel.fromJson(Map<String, dynamic> json) =>
      _$NameModelFromJson(json);

  Map<String, dynamic> toJson() => _$NameModelToJson(this);
}

@JsonSerializable()
class UserModel {
  final int? id;
  final String? email;
  final String? username;
  final String? password;
  final String? phone;
  final AddressModel? address;
  final NameModel? name;

  UserModel({
    this.id,
    this.email,
    this.username,
    this.password,
    this.phone,
    this.address,
    this.name,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserEntity toEntity() => UserEntity(
        id: id,
        email: email,
        username: username,
        password: password,
        phone: phone,
        firstname: name?.firstname,
        lastname: name?.lastname,
        city: address?.city,
      );
}