import '../models/document_models.dart';

abstract final class SeedData {
  static const String hardcodedPin = '160203';

  static const UserProfile defaultProfile = UserProfile(
    name: 'Mayank Sharma',
    mobile: '8448712108',
    aadhaarMasked: 'XXXX-XXXX-8421',
    dob: '16-02-2003',
    gender: 'Male',
    guardianName: 'Rajesh Sharma',
    address: 'Sector 62, Noida, Gautam Buddha Nagar, Uttar Pradesh - 201309',
    state: 'Uttar Pradesh',
    rto: 'UP16 (Noida, Uttar Pradesh)',
    photoAsset: 'assets/images/mayank_sharma.jpg',
    verified: true,
  );

  /// Only Aadhaar, Driving License (UP placeholder), and PAN Verification Record.
  static const List<IssuedDocument> defaultIssuedDocuments = [
    IssuedDocument(
      id: 'aadhaar_mayank',
      kind: DocumentKind.aadhaar,
      title: 'Aadhaar Card',
      issuer: 'Unique Identification Authority of India (UIDAI)',
      documentNumber: 'XXXX-XXXX-8421',
      cardNumberDisplay: 'XXXX-XXXX-XXXX',
      logoAsset: 'assets/logos/aadhaar_logo.png',
      watermarkAsset: 'assets/logos/aadhaar_logo.png',
      issuedDate: '12-08-2023',
      details: {
        'Holder Name': 'Mayank Sharma',
        'DOB': '16-02-2003',
        'Gender': 'Male',
        'Aadhaar Number': 'XXXX-XXXX-8421',
        'State': 'Uttar Pradesh',
        'Address': 'Sector 62, Noida, Gautam Buddha Nagar, Uttar Pradesh - 201309',
      },
    ),
    IssuedDocument(
      id: 'dl_mayank_up',
      kind: DocumentKind.drivingLicense,
      title: 'Driving License',
      issuer: 'Ministry of Road Transport and Highways',
      documentNumber: 'UP1620230048192',
      cardNumberDisplay: 'UP1620230048192',
      logoAsset: 'assets/logos/ashoka_emblem_dark.png',
      watermarkAsset: 'assets/logos/ashoka_emblem_dark.png',
      issuedDate: '14-05-2023',
      details: {
        'Holder Name': 'Mayank Sharma',
        'DL Number': 'UP1620230048192',
        'S/O': 'Rajesh Sharma',
        'DOB': '16-02-2003',
        'Issue Date': '14-05-2023',
        'Valid Till (NT)': '13-05-2043',
        'Vehicle Class': 'MCWG, LMV',
        'Issuing Authority': 'RTO Noida (UP16), Uttar Pradesh',
        'Blood Group': 'O+',
        'Address': 'Sector 62, Noida, Gautam Buddha Nagar, UP - 201309',
      },
    ),
    IssuedDocument(
      id: 'pan_mayank',
      kind: DocumentKind.pan,
      title: 'PAN Verification Record',
      issuer: 'Income Tax Department',
      documentNumber: 'EKTPM4812N',
      cardNumberDisplay: 'EKTPM4812N',
      logoAsset: 'assets/logos/pan_logo.png',
      watermarkAsset: 'assets/logos/pan_logo.png',
      issuedDate: '02-09-2022',
      details: {
        'Name': 'Mayank Sharma',
        'PAN Number': 'EKTPM4812N',
        'DOB': '16-02-2003',
        'Gender': 'Male',
        'Status': 'Verified & Active',
      },
    ),
  ];

  static const List<GridTileItem> utilityItems = [
    GridTileItem(
      id: 'authenticator',
      title: 'Authenticator',
      assetPath: 'assets/utilities/util_authenticator.png',
    ),
    GridTileItem(
      id: 'drive',
      title: 'Drive',
      assetPath: 'assets/utilities/util_drive.png',
    ),
    GridTileItem(
      id: 'verifiable_credential',
      title: 'Verifiable\nCredential',
      assetPath: 'assets/utilities/util_verifiable_credential.png',
    ),
    GridTileItem(
      id: 'govt_employee',
      title: 'Govt.\nEmployee',
      assetPath: 'assets/utilities/util_govt_employee.png',
    ),
    GridTileItem(
      id: 'nominee',
      title: 'Nominee',
      assetPath: 'assets/utilities/util_nominee.png',
    ),
    GridTileItem(
      id: 'my_consent',
      title: 'My Consent',
      assetPath: 'assets/utilities/util_my_consent.png',
    ),
    GridTileItem(
      id: 'my_activity',
      title: 'My Activity',
      assetPath: 'assets/utilities/util_my_activity.png',
    ),
    GridTileItem(
      id: 'scan_qr',
      title: 'Scan QR',
      assetPath: 'assets/utilities/util_scan_qr.png',
    ),
    GridTileItem(
      id: 'umang',
      title: 'UMANG',
      assetPath: 'assets/utilities/util_umang.png',
    ),
    GridTileItem(
      id: 'abha',
      title: 'ABHA',
      assetPath: 'assets/utilities/util_abha.png',
    ),
  ];

  static const List<GridTileItem> neededDocItems = [
    GridTileItem(
      id: 'epfo',
      title: 'Employees\nProvident Fund',
      assetPath: 'assets/needed_docs/epfo.png',
    ),
    GridTileItem(
      id: 'abc',
      title: 'Academic Bank\nof Credits',
      assetPath: 'assets/needed_docs/abc.png',
    ),
    GridTileItem(
      id: 'morth',
      title: 'Ministry of Road\nTransport and',
      assetPath: 'assets/needed_docs/morth.png',
    ),
    GridTileItem(
      id: 'cbse',
      title: 'Central Board of\nSecondary',
      assetPath: 'assets/needed_docs/cbse.png',
    ),
  ];

  static const List<String> trendingSearches = [
    'PAN Verification Record',
    'UAN Card',
    'Aadhaar Card',
    'Driving License',
  ];

  static const List<GridTileItem> popularDocs = [
    GridTileItem(
      id: 'popular_pan',
      title: 'PAN Verification Record',
      assetPath: 'assets/search/popular_pan.png',
      subtitle: 'Income Tax Department',
    ),
    GridTileItem(
      id: 'popular_uan',
      title: 'UAN Card',
      assetPath: 'assets/search/popular_uan.png',
      subtitle: 'Employees Provident Fund Organisation',
    ),
    GridTileItem(
      id: 'popular_dl',
      title: 'Driving License',
      assetPath: 'assets/logos/ashoka_emblem_dark.png',
      subtitle: 'Ministry of Road Transport and Highways',
    ),
  ];

  static const List<GridTileItem> newAddedDocs = [
    GridTileItem(
      id: 'new_degree',
      title: 'Degree/ Diploma Marksheet',
      subtitle: 'Narayana Engineering College, Nellore',
      assetPath: 'assets/search/new_degree.png',
    ),
    GridTileItem(
      id: 'new_dl_up',
      title: 'Driving License (Uttar Pradesh)',
      subtitle: 'Transport Department, Uttar Pradesh',
      assetPath: 'assets/needed_docs/morth.png',
    ),
  ];

  static const List<GridTileItem> stateItems = [
    GridTileItem(
      id: 'andaman',
      title: 'Andaman\n& Nicobar',
      assetPath: 'assets/search/state_andaman.png',
    ),
    GridTileItem(
      id: 'arunachal',
      title: 'Arunachal\nPradesh',
      assetPath: 'assets/search/state_arunachal.png',
    ),
    GridTileItem(
      id: 'bihar',
      title: 'Bihar',
      assetPath: 'assets/search/state_bihar.png',
    ),
    GridTileItem(
      id: 'chhattisgarh',
      title: 'Chhattisgarh',
      assetPath: 'assets/search/state_chhattisgarh.png',
    ),
    GridTileItem(
      id: 'andhra',
      title: 'Andhra\nPradesh',
      assetPath: 'assets/search/state_andhra.png',
    ),
    GridTileItem(
      id: 'assam',
      title: 'Assam',
      assetPath: 'assets/search/state_assam.png',
    ),
    GridTileItem(
      id: 'chandigarh',
      title: 'Chandigarh',
      assetPath: 'assets/search/state_chandigarh.png',
    ),
    GridTileItem(
      id: 'dadra',
      title: 'Dadra and\nNagar Haveli',
      assetPath: 'assets/search/state_dadra.png',
    ),
  ];

  static const List<GridTileItem> categoryItems = [
    GridTileItem(
      id: 'cat_education',
      title: 'Education\n& Learning',
      assetPath: 'assets/search/cat_education.png',
    ),
    GridTileItem(
      id: 'cat_central_govt',
      title: 'Central\nGovernment',
      assetPath: 'assets/search/cat_central_govt.png',
    ),
    GridTileItem(
      id: 'cat_govt_psu',
      title: 'Government &\nPublic Sector',
      assetPath: 'assets/search/cat_govt_psu.png',
    ),
    GridTileItem(
      id: 'cat_banking',
      title: 'Banking,\nFinancial',
      assetPath: 'assets/search/cat_banking.png',
    ),
    GridTileItem(
      id: 'cat_skill',
      title: 'Skill &\nVocational',
      assetPath: 'assets/search/cat_skill.png',
    ),
    GridTileItem(
      id: 'cat_defence',
      title: 'Ministry\nof Defence',
      assetPath: 'assets/search/cat_defence.png',
    ),
    GridTileItem(
      id: 'cat_transport',
      title: 'Transport &\nInfrastructure',
      assetPath: 'assets/search/cat_transport.png',
    ),
    GridTileItem(
      id: 'cat_health',
      title: 'Health &\nWellness',
      assetPath: 'assets/search/cat_health.png',
    ),
    GridTileItem(
      id: 'cat_identity',
      title: 'Identity Docs',
      assetPath: 'assets/search/cat_identity.png',
    ),
    GridTileItem(
      id: 'cat_electricity',
      title: 'Electricity',
      assetPath: 'assets/search/cat_electricity.png',
    ),
    GridTileItem(
      id: 'cat_social',
      title: 'Social Welfare &\nEmpowerment',
      assetPath: 'assets/search/cat_social.png',
    ),
    GridTileItem(
      id: 'cat_nss',
      title: 'National Service\nScheme',
      assetPath: 'assets/search/cat_nss.png',
    ),
    GridTileItem(
      id: 'cat_sports',
      title: 'Sports &\nCulture',
      assetPath: 'assets/search/cat_sports.png',
    ),
    GridTileItem(
      id: 'cat_business',
      title: 'Business &\nEntrepreneurship',
      assetPath: 'assets/search/cat_business.png',
    ),
    GridTileItem(
      id: 'cat_utilities',
      title: 'Utilities',
      assetPath: 'assets/search/cat_utilities.png',
    ),
  ];
}
