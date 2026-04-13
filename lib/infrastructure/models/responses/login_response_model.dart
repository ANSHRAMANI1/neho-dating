import 'dart:convert';

LoginResponseModel loginResponseModelFromJson(String str) => LoginResponseModel.fromJson(json.decode(str));

String loginResponseModelToJson(LoginResponseModel data) => json.encode(data.toJson());

class LoginResponseModel {
  String? accessToken;
  String? refreshToken;
  String? tokenType;
  UserDataModel? user;

  LoginResponseModel({
    this.accessToken,
    this.refreshToken,
    this.tokenType,
    this.user,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) => LoginResponseModel(
    accessToken: json["access_token"],
    refreshToken: json["refresh_token"],
    tokenType: json["token_type"],
    user: json["user"] == null ? null : UserDataModel.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "access_token": accessToken,
    "refresh_token": refreshToken,
    "token_type": tokenType,
    "user": user?.toJson(),
  };
}

UserDataModel userDataModelFromJson(String str) => UserDataModel.fromJson(json.decode(str));

String userDataModelToJson(UserDataModel data) => json.encode(data.toJson());

class UserDataModel {
  String? id;
  String? email;
  String? name;
  String? fullName;
  String? username;
  String? profilePicture;
  String? gender;
  String? dob;
  String? dateOfBirth;
  String? placeOfBirth;
  double? placeBirthLatitude;
  double? placeBirthLongitude;
  String? birthTime;
  String? height;
  String? bio;
  String? reasonForJoining;
  List<String>? preferredMeetingGender;
  int? preferredDistanceKm;
  bool? distanceAnywhere;
  List<String>? relationshipGoal;
  List<String>? interests;
  List<String>? valuesInPerson;
  LifestyleModel? lifestyle;
  FamilyModel? family;
  List<String>? photosUrl;
  String? preferredOpening;
  LocationModel? location;
  List<String>? language;
  String? religion;
  WorkModel? work;
  EducationModel? education;
  LocationModel? currentLocation;
  int? howMuchProfileCompleted;
  int? boostCount;
  int? streakCount;
  PlanDetailsModel? planDetails;
  Kundli? kundli;
  String? authProvider;
  String? providerId;
  bool? isActive;
  bool? isVerified;
  String? verifiedStatus;
  bool? isPremium;
  bool? profileCompleted;
  String? createdAt;
  String? updatedAt;
  String? lastLogin;
  int? complimentCount;
  int? strikeDayCount;
  bool? blockByAdmin;
  String? userQR;

  UserDataModel({
    this.id,
    this.email,
    this.name,
    this.fullName,
    this.username,
    this.profilePicture,
    this.gender,
    this.dob,
    this.dateOfBirth,
    this.placeOfBirth,
    this.placeBirthLatitude,
    this.placeBirthLongitude,
    this.birthTime,
    this.height,
    this.bio,
    this.reasonForJoining,
    this.preferredMeetingGender,
    this.preferredDistanceKm,
    this.distanceAnywhere,
    this.relationshipGoal,
    this.interests,
    this.valuesInPerson,
    this.lifestyle,
    this.family,
    this.photosUrl,
    this.preferredOpening,
    this.location,
    this.language,
    this.religion,
    this.work,
    this.education,
    this.currentLocation,
    this.howMuchProfileCompleted,
    this.boostCount,
    this.streakCount,
    this.planDetails,
    this.kundli,
    this.authProvider,
    this.providerId,
    this.isActive,
    this.isVerified,
    this.verifiedStatus,
    this.isPremium,
    this.profileCompleted,
    this.createdAt,
    this.updatedAt,
    this.lastLogin,
    this.complimentCount,
    this.strikeDayCount,
    this.blockByAdmin,
    this.userQR
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) => UserDataModel(
    id: json["_id"],
    email: json["email"],
    name: json["name"],
    fullName: json["full_name"],
    username: json["username"],
    profilePicture: json["profile_picture"],
    gender: json["gender"],
    dob: json["dob"],
    dateOfBirth: json["date_of_birth"],
    placeOfBirth: json["place_of_birth"],
    placeBirthLatitude: json["place_birth_latitude"]?.toDouble(),
    placeBirthLongitude: json["place_birth_longitude"]?.toDouble(),
    birthTime: json["birth_time"],
    height: json["height"],
    bio: json["bio"],
    reasonForJoining: json["reason_for_joining"],
    preferredMeetingGender: json["preferred_meeting_gender"] == null ? [] : List<String>.from(json["preferred_meeting_gender"]!.map((x) => x)),
    preferredDistanceKm: json["preferred_distance_km"],
    distanceAnywhere: json["distance_anywhere"],
    relationshipGoal: json["relationship_goal"] == null ? [] : List<String>.from(json["relationship_goal"]!.map((x) => x)),
    interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
    valuesInPerson: json["values_in_person"] == null ? [] : List<String>.from(json["values_in_person"]!.map((x) => x)),
    lifestyle: json["lifestyle"] == null ? null : LifestyleModel.fromJson(json["lifestyle"]),
    family: json["family"] == null ? null : FamilyModel.fromJson(json["family"]),
    photosUrl: json["photos_url"] == null ? [] : List<String>.from(json["photos_url"]!.map((x) => x)),
    preferredOpening: json["preferred_opening"],
    location: json["location"] == null ? null : LocationModel.fromJson(json["location"]),
    language: json["language"] == null ? [] : List<String>.from(json["language"]!.map((x) => x)),
    religion: json["religion"],
    work: json["work"] == null ? null : WorkModel.fromJson(json["work"]),
    education: json["education"] == null ? null : EducationModel.fromJson(json["education"]),
    currentLocation: json["current_location"] == null ? null : LocationModel.fromJson(json["current_location"]),
    howMuchProfileCompleted: json["how_much_profile_completed"],
    boostCount: json["boost_count"],
    streakCount: json["streak_count"],
    planDetails: json["plan_details"] == null ? null : PlanDetailsModel.fromJson(json["plan_details"]),
    kundli: json["kundli"] == null ? null : Kundli.fromJson(json["kundli"]),
    authProvider: json["auth_provider"],
    providerId: json["provider_id"],
    isActive: json["is_active"],
    isVerified: json["is_verified"],
    verifiedStatus: json["verified_status"],
    isPremium: json["is_premium"],
    profileCompleted: json["profile_completed"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    lastLogin: json["last_login"],
    complimentCount: json["compliment_count"],
    strikeDayCount: json["continues_strike_count"],
    blockByAdmin: json["block_by_admin"],
    userQR: json["user_qr_code_url"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "email": email,
    "name": name,
    "full_name": fullName,
    "username": username,
    "profile_picture": profilePicture,
    "gender": gender,
    "dob": dob,
    "date_of_birth": dateOfBirth,
    "place_of_birth": placeOfBirth,
    "place_birth_latitude": placeBirthLatitude,
    "place_birth_longitude": placeBirthLongitude,
    "birth_time": birthTime,
    "height": height,
    "bio": bio,
    "reason_for_joining": reasonForJoining,
    "preferred_meeting_gender": preferredMeetingGender == null ? [] : List<dynamic>.from(preferredMeetingGender!.map((x) => x)),
    "preferred_distance_km": preferredDistanceKm,
    "distance_anywhere": distanceAnywhere,
    "relationship_goal": relationshipGoal == null ? [] : List<dynamic>.from(relationshipGoal!.map((x) => x)),
    "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    "values_in_person": valuesInPerson == null ? [] : List<dynamic>.from(valuesInPerson!.map((x) => x)),
    "lifestyle": lifestyle?.toJson(),
    "family": family?.toJson(),
    "photos_url": photosUrl == null ? [] : List<dynamic>.from(photosUrl!.map((x) => x)),
    "preferred_opening": preferredOpening,
    "location": location?.toJson(),
    "language": language == null ? [] : List<dynamic>.from(language!.map((x) => x)),
    "religion": religion,
    "work": work?.toJson(),
    "education": education?.toJson(),
    "current_location": currentLocation?.toJson(),
    "how_much_profile_completed": howMuchProfileCompleted,
    "boost_count": boostCount,
    "streak_count": streakCount,
    "plan_details": planDetails?.toJson(),
    "kundli": kundli?.toJson(),
    "auth_provider": authProvider,
    "provider_id": providerId,
    "is_active": isActive,
    "is_verified": isVerified,
    "verified_status": verifiedStatus,
    "is_premium": isPremium,
    "profile_completed": profileCompleted,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "last_login": lastLogin,
    "compliment_count": complimentCount,
    "continues_strike_count": strikeDayCount,
    "block_by_admin": blockByAdmin,
    "user_qr_code_url": userQR,
  };
}

class LocationModel {
  double? latitude;
  String? location;
  double? longitude;

  LocationModel({
    this.latitude,
    this.location,
    this.longitude,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) => LocationModel(
    latitude: json["latitude"]?.toDouble(),
    location: json["location"],
    longitude: json["longitude"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "location": location,
    "longitude": longitude,
  };
}

class EducationModel {
  String? collegeName;
  String? passingYear;

  EducationModel({
    this.collegeName,
    this.passingYear,
  });

  factory EducationModel.fromJson(Map<String, dynamic> json) => EducationModel(
    collegeName: json["college_name"],
    passingYear: json["passing_year"],
  );

  Map<String, dynamic> toJson() => {
    "college_name": collegeName,
    "passing_year": passingYear,
  };
}

class FamilyModel {
  String? haveKids;
  String? wantKids;

  FamilyModel({
    this.haveKids,
    this.wantKids,
  });

  factory FamilyModel.fromJson(Map<String, dynamic> json) => FamilyModel(
    haveKids: json["have_kids"],
    wantKids: json["want_kids"],
  );

  Map<String, dynamic> toJson() => {
    "have_kids": haveKids,
    "want_kids": wantKids,
  };
}

class Kundli {
  KpRulingPlanets? kpRulingPlanets;
  List<KpPlanet>? kpPlanet;
  List<KpCusp>? kpCusps;
  AstroDtls? astroDtls;
  BirthDtls? birthDtls;
  List<Karak>? karak;
  List<MajorDashaDtl>? majorDashaDtls;
  List<PlanetExtDtl>? planetExtDtls;
  List<AllMahadasha>? allMahadasha;
  GemstoneRecommendation? gemstoneRecommendation;

  Kundli({
    this.kpRulingPlanets,
    this.kpPlanet,
    this.kpCusps,
    this.astroDtls,
    this.birthDtls,
    this.karak,
    this.majorDashaDtls,
    this.planetExtDtls,
    this.allMahadasha,
    this.gemstoneRecommendation,
  });

  factory Kundli.fromJson(Map<String, dynamic> json) => Kundli(
    kpRulingPlanets: json["kp_ruling_planets"] == null ? null : KpRulingPlanets.fromJson(json["kp_ruling_planets"]),
    kpPlanet: json["kp_planet"] == null ? [] : List<KpPlanet>.from(json["kp_planet"]!.map((x) => KpPlanet.fromJson(x))),
    kpCusps: json["kp_cusps"] == null ? [] : List<KpCusp>.from(json["kp_cusps"]!.map((x) => KpCusp.fromJson(x))),
    astroDtls: json["astro_dtls"] == null ? null : AstroDtls.fromJson(json["astro_dtls"]),
    birthDtls: json["birth_dtls"] == null ? null : BirthDtls.fromJson(json["birth_dtls"]),
    karak: json["karak"] == null ? [] : List<Karak>.from(json["karak"]!.map((x) => Karak.fromJson(x))),
    majorDashaDtls: json["major_dasha_dtls"] == null ? [] : List<MajorDashaDtl>.from(json["major_dasha_dtls"]!.map((x) => MajorDashaDtl.fromJson(x))),
    planetExtDtls: json["planet_ext_dtls"] == null ? [] : List<PlanetExtDtl>.from(json["planet_ext_dtls"]!.map((x) => PlanetExtDtl.fromJson(x))),
    allMahadasha: json["all_mahadasha"] == null ? [] : List<AllMahadasha>.from(json["all_mahadasha"]!.map((x) => AllMahadasha.fromJson(x))),
    gemstoneRecommendation: json["gemstone_recommendation"] == null ? null : GemstoneRecommendation.fromJson(json["gemstone_recommendation"]),
  );

  Map<String, dynamic> toJson() => {
    "kp_ruling_planets": kpRulingPlanets?.toJson(),
    "kp_planet": kpPlanet == null ? [] : List<dynamic>.from(kpPlanet!.map((x) => x.toJson())),
    "kp_cusps": kpCusps == null ? [] : List<dynamic>.from(kpCusps!.map((x) => x.toJson())),
    "astro_dtls": astroDtls?.toJson(),
    "birth_dtls": birthDtls?.toJson(),
    "karak": karak == null ? [] : List<dynamic>.from(karak!.map((x) => x.toJson())),
    "major_dasha_dtls": majorDashaDtls == null ? [] : List<dynamic>.from(majorDashaDtls!.map((x) => x.toJson())),
    "planet_ext_dtls": planetExtDtls == null ? [] : List<dynamic>.from(planetExtDtls!.map((x) => x.toJson())),
    "all_mahadasha": allMahadasha == null ? [] : List<dynamic>.from(allMahadasha!.map((x) => x.toJson())),
    "gemstone_recommendation": gemstoneRecommendation?.toJson(),
  };
}

class AllMahadasha {
  List<Dasha>? dashas;
  String? planet;
  String? start;
  String? end;

  AllMahadasha({
    this.dashas,
    this.planet,
    this.start,
    this.end,
  });

  factory AllMahadasha.fromJson(Map<String, dynamic> json) => AllMahadasha(
    dashas: json["dashas"] == null ? [] : List<Dasha>.from(json["dashas"]!.map((x) => Dasha.fromJson(x))),
    planet: json["planet"],
    start: json["start"],
    end: json["end"],
  );

  Map<String, dynamic> toJson() => {
    "dashas": dashas == null ? [] : List<dynamic>.from(dashas!.map((x) => x.toJson())),
    "planet": planet,
    "start": start,
    "end": end,
  };
}

class Dasha {
  String? planetSequence;
  String? planetSmall;
  int? planetNum;
  String? planet;
  String? start;
  String? end;

  Dasha({
    this.planetSequence,
    this.planetSmall,
    this.planetNum,
    this.planet,
    this.start,
    this.end,
  });

  factory Dasha.fromJson(Map<String, dynamic> json) => Dasha(
    planetSequence: json["planet_sequence"],
    planetSmall: json["planet_small"],
    planetNum: json["planet_num"],
    planet: json["planet"],
    start: json["start"],
    end: json["end"],
  );

  Map<String, dynamic> toJson() => {
    "planet_sequence": planetSequence,
    "planet_small": planetSmall,
    "planet_num": planetNum,
    "planet": planet,
    "start": start,
    "end": end,
  };
}

class AstroDtls {
  String? ascendant;
  String? ascendantLord;
  String? varna;
  String? vashya;
  String? yoni;
  String? gan;
  String? nadi;
  String? signLord;
  String? sign;
  String? naksahtra;
  String? naksahtraLord;
  int? charan;
  String? yog;
  String? karan;
  String? tithi;
  String? yunja;
  String? tatva;
  String? nameAlphabet;
  String? paya;

  AstroDtls({
    this.ascendant,
    this.ascendantLord,
    this.varna,
    this.vashya,
    this.yoni,
    this.gan,
    this.nadi,
    this.signLord,
    this.sign,
    this.naksahtra,
    this.naksahtraLord,
    this.charan,
    this.yog,
    this.karan,
    this.tithi,
    this.yunja,
    this.tatva,
    this.nameAlphabet,
    this.paya,
  });

  factory AstroDtls.fromJson(Map<String, dynamic> json) => AstroDtls(
    ascendant: json["ascendant"],
    ascendantLord: json["ascendant_lord"],
    varna: json["Varna"],
    vashya: json["Vashya"],
    yoni: json["Yoni"],
    gan: json["Gan"],
    nadi: json["Nadi"],
    signLord: json["SignLord"],
    sign: json["sign"],
    naksahtra: json["Naksahtra"],
    naksahtraLord: json["NaksahtraLord"],
    charan: json["Charan"],
    yog: json["Yog"],
    karan: json["Karan"],
    tithi: json["Tithi"],
    yunja: json["yunja"],
    tatva: json["tatva"],
    nameAlphabet: json["name_alphabet"],
    paya: json["paya"],
  );

  Map<String, dynamic> toJson() => {
    "ascendant": ascendant,
    "ascendant_lord": ascendantLord,
    "Varna": varna,
    "Vashya": vashya,
    "Yoni": yoni,
    "Gan": gan,
    "Nadi": nadi,
    "SignLord": signLord,
    "sign": sign,
    "Naksahtra": naksahtra,
    "NaksahtraLord": naksahtraLord,
    "Charan": charan,
    "Yog": yog,
    "Karan": karan,
    "Tithi": tithi,
    "yunja": yunja,
    "tatva": tatva,
    "name_alphabet": nameAlphabet,
    "paya": paya,
  };
}

class BirthDtls {
  int? year;
  int? month;
  int? day;
  int? hour;
  int? minute;
  double? latitude;
  double? longitude;
  double? timezone;
  String? place;
  String? gender;
  String? name;
  int? seconds;
  String? sunrise;
  String? sunset;
  double? ayanamsha;

  BirthDtls({
    this.year,
    this.month,
    this.day,
    this.hour,
    this.minute,
    this.latitude,
    this.longitude,
    this.timezone,
    this.place,
    this.gender,
    this.name,
    this.seconds,
    this.sunrise,
    this.sunset,
    this.ayanamsha,
  });

  factory BirthDtls.fromJson(Map<String, dynamic> json) => BirthDtls(
    year: json["year"],
    month: json["month"],
    day: json["day"],
    hour: json["hour"],
    minute: json["minute"],
    latitude: json["latitude"]?.toDouble(),
    longitude: json["longitude"]?.toDouble(),
    timezone: json["timezone"]?.toDouble(),
    place: json["place"],
    gender: json["gender"],
    name: json["name"],
    seconds: json["seconds"],
    sunrise: json["sunrise"],
    sunset: json["sunset"],
    ayanamsha: json["ayanamsha"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "year": year,
    "month": month,
    "day": day,
    "hour": hour,
    "minute": minute,
    "latitude": latitude,
    "longitude": longitude,
    "timezone": timezone,
    "place": place,
    "gender": gender,
    "name": name,
    "seconds": seconds,
    "sunrise": sunrise,
    "sunset": sunset,
    "ayanamsha": ayanamsha,
  };
}

class GemstoneRecommendation {
  List<AstromallGemstoneList>? astromallGemstoneList;

  GemstoneRecommendation({
    this.astromallGemstoneList,
  });

  factory GemstoneRecommendation.fromJson(Map<String, dynamic> json) => GemstoneRecommendation(
    astromallGemstoneList: json["astromall_gemstone_list"] == null ? [] : List<AstromallGemstoneList>.from(json["astromall_gemstone_list"]!.map((x) => AstromallGemstoneList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "astromall_gemstone_list": astromallGemstoneList == null ? [] : List<dynamic>.from(astromallGemstoneList!.map((x) => x.toJson())),
  };
}

class AstromallGemstoneList {
  int? subCategoryId;
  String? name;
  String? subCategoryName;
  String? image;
  int? productTypeId;

  AstromallGemstoneList({
    this.subCategoryId,
    this.name,
    this.subCategoryName,
    this.image,
    this.productTypeId,
  });

  factory AstromallGemstoneList.fromJson(Map<String, dynamic> json) => AstromallGemstoneList(
    subCategoryId: json["sub_category_id"],
    name: json["name"],
    subCategoryName: json["sub_category_name"],
    image: json["image"],
    productTypeId: json["product_type_id"],
  );

  Map<String, dynamic> toJson() => {
    "sub_category_id": subCategoryId,
    "name": name,
    "sub_category_name": subCategoryName,
    "image": image,
    "product_type_id": productTypeId,
  };
}

class Karak {
  String? planetName;
  String? charKarak;
  String? sthirKarak;

  Karak({
    this.planetName,
    this.charKarak,
    this.sthirKarak,
  });

  factory Karak.fromJson(Map<String, dynamic> json) => Karak(
    planetName: json["planet_name"],
    charKarak: json["char_karak"],
    sthirKarak: json["sthir_karak"],
  );

  Map<String, dynamic> toJson() => {
    "planet_name": planetName,
    "char_karak": charKarak,
    "sthir_karak": sthirKarak,
  };
}

class KpCusp {
  int? cusp;
  double? degree;
  int? sign;
  String? signName;
  String? signLordName;
  int? sub;
  int? star;
  String? starName;
  int? starLord;
  String? starLordName;
  int? subLord;
  String? subLordName;
  List<String>? planet;
  List<String>? planetSmall;
  List<String>? planetRetro;

  KpCusp({
    this.cusp,
    this.degree,
    this.sign,
    this.signName,
    this.signLordName,
    this.sub,
    this.star,
    this.starName,
    this.starLord,
    this.starLordName,
    this.subLord,
    this.subLordName,
    this.planet,
    this.planetSmall,
    this.planetRetro,
  });

  factory KpCusp.fromJson(Map<String, dynamic> json) => KpCusp(
    cusp: json["cusp"],
    degree: json["degree"]?.toDouble(),
    sign: json["sign"],
    signName: json["sign_name"],
    signLordName: json["sign_lord_name"],
    sub: json["sub"],
    star: json["star"],
    starName: json["star_name"],
    starLord: json["star_lord"],
    starLordName: json["star_lord_name"],
    subLord: json["sub_lord"],
    subLordName: json["sub_lord_name"],
    planet: json["planet"] == null ? [] : List<String>.from(json["planet"]!.map((x) => x)),
    planetSmall: json["planet_small"] == null ? [] : List<String>.from(json["planet_small"]!.map((x) => x)),
    planetRetro: json["planet_retro"] == null ? [] : List<String>.from(json["planet_retro"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "cusp": cusp,
    "degree": degree,
    "sign": sign,
    "sign_name": signName,
    "sign_lord_name": signLordName,
    "sub": sub,
    "star": star,
    "star_name": starName,
    "star_lord": starLord,
    "star_lord_name": starLordName,
    "sub_lord": subLord,
    "sub_lord_name": subLordName,
    "planet": planet == null ? [] : List<dynamic>.from(planet!.map((x) => x)),
    "planet_small": planetSmall == null ? [] : List<dynamic>.from(planetSmall!.map((x) => x)),
    "planet_retro": planetRetro == null ? [] : List<dynamic>.from(planetRetro!.map((x) => x)),
  };
}

class KpPlanet {
  int? sub;
  int? cusp;
  String? planetName;
  int? sign;
  String? signName;
  String? signLordName;
  int? planet;
  int? star;
  String? starName;
  int? starLord;
  String? starLordName;
  int? subLord;
  String? subLordName;

  KpPlanet({
    this.sub,
    this.cusp,
    this.planetName,
    this.sign,
    this.signName,
    this.signLordName,
    this.planet,
    this.star,
    this.starName,
    this.starLord,
    this.starLordName,
    this.subLord,
    this.subLordName,
  });

  factory KpPlanet.fromJson(Map<String, dynamic> json) => KpPlanet(
    sub: json["sub"],
    cusp: json["cusp"],
    planetName: json["planet_name"],
    sign: json["sign"],
    signName: json["sign_name"],
    signLordName: json["sign_lord_name"],
    planet: json["planet"],
    star: json["star"],
    starName: json["star_name"],
    starLord: json["star_lord"],
    starLordName: json["star_lord_name"],
    subLord: json["sub_lord"],
    subLordName: json["sub_lord_name"],
  );

  Map<String, dynamic> toJson() => {
    "sub": sub,
    "cusp": cusp,
    "planet_name": planetName,
    "sign": sign,
    "sign_name": signName,
    "sign_lord_name": signLordName,
    "planet": planet,
    "star": star,
    "star_name": starName,
    "star_lord": starLord,
    "star_lord_name": starLordName,
    "sub_lord": subLord,
    "sub_lord_name": subLordName,
  };
}

class KpRulingPlanets {
  String? moonSignLord;
  String? moonStarLord;
  String? moonSubLord;
  String? ascSignLord;
  String? ascStarLord;
  String? ascSubLord;
  String? dayLord;

  KpRulingPlanets({
    this.moonSignLord,
    this.moonStarLord,
    this.moonSubLord,
    this.ascSignLord,
    this.ascStarLord,
    this.ascSubLord,
    this.dayLord,
  });

  factory KpRulingPlanets.fromJson(Map<String, dynamic> json) => KpRulingPlanets(
    moonSignLord: json["moon_sign_lord"],
    moonStarLord: json["moon_star_lord"],
    moonSubLord: json["moon_sub_lord"],
    ascSignLord: json["asc_sign_lord"],
    ascStarLord: json["asc_star_lord"],
    ascSubLord: json["asc_sub_lord"],
    dayLord: json["day_lord"],
  );

  Map<String, dynamic> toJson() => {
    "moon_sign_lord": moonSignLord,
    "moon_star_lord": moonStarLord,
    "moon_sub_lord": moonSubLord,
    "asc_sign_lord": ascSignLord,
    "asc_star_lord": ascStarLord,
    "asc_sub_lord": ascSubLord,
    "day_lord": dayLord,
  };
}

class MajorDashaDtl {
  int? planetNum;
  String? planet;
  String? start;
  String? end;
  bool? isBirthDasha;

  MajorDashaDtl({
    this.planetNum,
    this.planet,
    this.start,
    this.end,
    this.isBirthDasha,
  });

  factory MajorDashaDtl.fromJson(Map<String, dynamic> json) => MajorDashaDtl(
    planetNum: json["planet_num"],
    planet: json["planet"],
    start: json["start"],
    end: json["end"],
    isBirthDasha: json["is_birth_dasha"],
  );

  Map<String, dynamic> toJson() => {
    "planet_num": planetNum,
    "planet": planet,
    "start": start,
    "end": end,
    "is_birth_dasha": isBirthDasha,
  };
}

class PlanetExtDtl {
  int? id;
  String? name;
  double? fullDegree;
  double? normDegree;
  double? speed;
  dynamic isRetro;
  String? sign;
  String? signLord;
  String? nakshatra;
  int? nakshatraPad;
  String? nakshatraLord;
  int? house;
  bool? isPlanetSet;
  String? planetAwastha;
  String? status;
  String? relation;

  PlanetExtDtl({
    this.id,
    this.name,
    this.fullDegree,
    this.normDegree,
    this.speed,
    this.isRetro,
    this.sign,
    this.signLord,
    this.nakshatra,
    this.nakshatraPad,
    this.nakshatraLord,
    this.house,
    this.isPlanetSet,
    this.planetAwastha,
    this.status,
    this.relation,
  });

  factory PlanetExtDtl.fromJson(Map<String, dynamic> json) => PlanetExtDtl(
    id: json["id"],
    name: json["name"],
    fullDegree: json["fullDegree"]?.toDouble(),
    normDegree: json["normDegree"]?.toDouble(),
    speed: json["speed"]?.toDouble(),
    isRetro: json["isRetro"],
    sign: json["sign"],
    signLord: json["signLord"],
    nakshatra: json["nakshatra"],
    nakshatraPad: json["nakshatra_pad"],
    nakshatraLord: json["nakshatraLord"],
    house: json["house"],
    isPlanetSet: json["is_planet_set"],
    planetAwastha: json["planet_awastha"],
    status: json["status"],
    relation: json["relation"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "fullDegree": fullDegree,
    "normDegree": normDegree,
    "speed": speed,
    "isRetro": isRetro,
    "sign": sign,
    "signLord": signLord,
    "nakshatra": nakshatra,
    "nakshatra_pad": nakshatraPad,
    "nakshatraLord": nakshatraLord,
    "house": house,
    "is_planet_set": isPlanetSet,
    "planet_awastha": planetAwastha,
    "status": status,
    "relation": relation,
  };
}

class LifestyleModel {
  String? drinking;
  String? smoking;
  String? workout;
  String? starSign;

  LifestyleModel({
    this.drinking,
    this.smoking,
    this.workout,
    this.starSign,
  });

  factory LifestyleModel.fromJson(Map<String, dynamic> json) => LifestyleModel(
    drinking: json["drinking"],
    smoking: json["smoking"],
    workout: json["workout"],
    starSign: json["star_sign"],
  );

  Map<String, dynamic> toJson() => {
    "drinking": drinking,
    "smoking": smoking,
    "workout": workout,
    "star_sign": starSign,
  };
}

class PlanDetailsModel {
  String? endDate;
  bool? isActive;
  String? planName;
  String? planType;
  String? startDate;

  PlanDetailsModel({
    this.endDate,
    this.isActive,
    this.planName,
    this.planType,
    this.startDate,
  });

  factory PlanDetailsModel.fromJson(Map<String, dynamic> json) => PlanDetailsModel(
    endDate: json["end_date"],
    isActive: json["is_active"],
    planName: json["plan_name"],
    planType: json["plan_type"],
    startDate: json["start_date"],
  );

  Map<String, dynamic> toJson() => {
    "end_date": endDate,
    "is_active": isActive,
    "plan_name": planName,
    "plan_type": planType,
    "start_date": startDate,
  };
}

class WorkModel {
  String? companyName;
  String? workRole;

  WorkModel({
    this.companyName,
    this.workRole,
  });

  factory WorkModel.fromJson(Map<String, dynamic> json) => WorkModel(
    companyName: json["company_name"],
    workRole: json["work_role"],
  );

  Map<String, dynamic> toJson() => {
    "company_name": companyName,
    "work_role": workRole,
  };
}