import 'dart:convert';

enum DocumentKind { aadhaar, drivingLicense, pan }

class UserProfile {
  const UserProfile({
    required this.name,
    required this.mobile,
    this.email,
    required this.aadhaarMasked,
    required this.dob,
    required this.gender,
    required this.guardianName,
    required this.address,
    required this.state,
    required this.rto,
    required this.photoAsset,
    required this.verified,
  });

  final String name;
  final String mobile;
  final String? email;
  final String aadhaarMasked;
  final String dob;
  final String gender;
  final String guardianName;
  final String address;
  final String state;
  final String rto;
  final String photoAsset;
  final bool verified;

  UserProfile copyWith({
    String? mobile,
    String? email,
  }) =>
      UserProfile(
        name: name,
        mobile: mobile ?? this.mobile,
        email: email ?? this.email,
        aadhaarMasked: aadhaarMasked,
        dob: dob,
        gender: gender,
        guardianName: guardianName,
        address: address,
        state: state,
        rto: rto,
        photoAsset: photoAsset,
        verified: verified,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'mobile': mobile,
        'email': email,
        'aadhaarMasked': aadhaarMasked,
        'dob': dob,
        'gender': gender,
        'guardianName': guardianName,
        'address': address,
        'state': state,
        'rto': rto,
        'photoAsset': photoAsset,
        'verified': verified,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        name: json['name'] as String,
        mobile: json['mobile'] as String,
        email: json['email'] as String?,
        aadhaarMasked: json['aadhaarMasked'] as String,
        dob: json['dob'] as String,
        gender: json['gender'] as String,
        guardianName: json['guardianName'] as String,
        address: json['address'] as String,
        state: json['state'] as String,
        rto: json['rto'] as String,
        photoAsset: json['photoAsset'] as String,
        verified: json['verified'] as bool? ?? true,
      );
}

class IssuedDocument {
  const IssuedDocument({
    required this.id,
    required this.kind,
    required this.title,
    required this.issuer,
    required this.documentNumber,
    required this.cardNumberDisplay,
    required this.logoAsset,
    required this.watermarkAsset,
    required this.issuedDate,
    required this.details,
  });

  final String id;
  final DocumentKind kind;
  final String title;
  final String issuer;
  final String documentNumber;
  final String cardNumberDisplay;
  final String logoAsset;
  final String watermarkAsset;
  final String issuedDate;
  final Map<String, String> details;

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind.name,
        'title': title,
        'issuer': issuer,
        'documentNumber': documentNumber,
        'cardNumberDisplay': cardNumberDisplay,
        'logoAsset': logoAsset,
        'watermarkAsset': watermarkAsset,
        'issuedDate': issuedDate,
        'details': details,
      };

  factory IssuedDocument.fromJson(Map<String, dynamic> json) => IssuedDocument(
        id: json['id'] as String,
        kind: DocumentKind.values.byName(json['kind'] as String),
        title: json['title'] as String,
        issuer: json['issuer'] as String,
        documentNumber: json['documentNumber'] as String,
        cardNumberDisplay: json['cardNumberDisplay'] as String,
        logoAsset: json['logoAsset'] as String,
        watermarkAsset: json['watermarkAsset'] as String,
        issuedDate: json['issuedDate'] as String,
        details: Map<String, String>.from(json['details'] as Map),
      );

  String toRawJson() => jsonEncode(toJson());
}

class GridTileItem {
  const GridTileItem({
    required this.id,
    required this.title,
    required this.assetPath,
    this.subtitle = '',
  });

  final String id;
  final String title;
  final String assetPath;
  final String subtitle;
}

class ActivityEntry {
  const ActivityEntry({
    required this.title,
    required this.subtitle,
    required this.timestamp,
  });

  final String title;
  final String subtitle;
  final String timestamp;

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
        'timestamp': timestamp,
      };

  factory ActivityEntry.fromJson(Map<String, dynamic> json) => ActivityEntry(
        title: json['title'] as String,
        subtitle: json['subtitle'] as String,
        timestamp: json['timestamp'] as String,
      );
}
