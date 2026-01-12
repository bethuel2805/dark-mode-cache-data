import 'dart:convert';

AnimeOne animeOneFromJson(String str) => AnimeOne.fromJson(json.decode(str));

String animeOneToJson(AnimeOne data) => json.encode(data.toJson());

class AnimeOne {
  int id;
  String name;
  String ki;
  String maxKi;
  String race;
  String gender;
  String description;
  String image;
  String affiliation;
  dynamic deletedAt;
  OriginPlanet originPlanet;
  List<Transformation> transformations;

  AnimeOne({
    required this.id,
    required this.name,
    required this.ki,
    required this.maxKi,
    required this.race,
    required this.gender,
    required this.description,
    required this.image,
    required this.affiliation,
    required this.deletedAt,
    required this.originPlanet,
    required this.transformations,
  });

  factory AnimeOne.fromJson(Map<String, dynamic> json) => AnimeOne(
    id: json["id"],
    name: json["name"],
    ki: json["ki"],
    maxKi: json["maxKi"],
    race: json["race"],
    gender: json["gender"],
    description: json["description"],
    image: json["image"],
    affiliation: json["affiliation"],
    deletedAt: json["deletedAt"],
    originPlanet: OriginPlanet.fromJson(json["originPlanet"]),
    transformations: List<Transformation>.from(json["transformations"].map((x) => Transformation.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "ki": ki,
    "maxKi": maxKi,
    "race": race,
    "gender": gender,
    "description": description,
    "image": image,
    "affiliation": affiliation,
    "deletedAt": deletedAt,
    "originPlanet": originPlanet.toJson(),
    "transformations": List<dynamic>.from(transformations.map((x) => x.toJson())),
  };
}

class OriginPlanet {
  int id;
  String name;
  bool isDestroyed;
  String description;
  String image;
  dynamic deletedAt;

  OriginPlanet({
    required this.id,
    required this.name,
    required this.isDestroyed,
    required this.description,
    required this.image,
    required this.deletedAt,
  });

  factory OriginPlanet.fromJson(Map<String, dynamic> json) => OriginPlanet(
    id: json["id"],
    name: json["name"],
    isDestroyed: json["isDestroyed"],
    description: json["description"],
    image: json["image"],
    deletedAt: json["deletedAt"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "isDestroyed": isDestroyed,
    "description": description,
    "image": image,
    "deletedAt": deletedAt,
  };
}

class Transformation {
  int id;
  String name;
  String image;
  String ki;
  dynamic deletedAt;

  Transformation({
    required this.id,
    required this.name,
    required this.image,
    required this.ki,
    required this.deletedAt,
  });

  factory Transformation.fromJson(Map<String, dynamic> json) => Transformation(
    id: json["id"],
    name: json["name"],
    image: json["image"],
    ki: json["ki"],
    deletedAt: json["deletedAt"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image": image,
    "ki": ki,
    "deletedAt": deletedAt,
  };
}
