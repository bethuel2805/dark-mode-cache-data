class Planet {
  final String name;
  final String tagline;
  final String picture;
  final String description;
  final String distanceFromSun;
  final String yearLength;
  final int numberOfMoons;

  Planet({
    required this.name,
    required this.tagline,
    required this.picture,
    required this.description,
    required this.distanceFromSun,
    required this.yearLength,
    required this.numberOfMoons,
  });

  factory Planet.fromJson(Map<String, dynamic> json) {
    return Planet(
      name: json['name'] ?? '',
      tagline: json['tagline'] ?? '',
      picture: json['picture'] ?? '',
      description: json['description'] ?? '',
      distanceFromSun: json['distanceFromSun'] ?? '',
      yearLength: json['yearLength'] ?? '',
      numberOfMoons: json['numberOfMoons'] ?? 0,
    );
  }

  Map<String, dynamic> toJson(){
    return {
      "name": name,
      "tagline": tagline,
      "picture": picture,
      "description": description,
      "distanceFromSun": distanceFromSun,
      "yearLength": yearLength,
      "numberOfMoons": numberOfMoons
    };
  }
}