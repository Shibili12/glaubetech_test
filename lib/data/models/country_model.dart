import 'dart:convert';

CountryModel countryModelFromJson(String str) =>
    CountryModel.fromJson(json.decode(str));

String countryModelToJson(CountryModel data) => json.encode(data.toJson());

class CountryModel {
  bool error;
  String msg;
  List<Datum> data;

  CountryModel({
    required this.error,
    required this.msg,
    required this.data,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
        error: json["error"],
        msg: json["msg"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "msg": msg,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String city;
  String country;
  List<PopulationCount> populationCounts;

  Datum({
    required this.city,
    required this.country,
    required this.populationCounts,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        city: json["city"] ?? "",
        country: json["country"] ?? "",
        populationCounts: List<PopulationCount>.from(
            json["populationCounts"].map((x) => PopulationCount.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "city": city,
        "country": country,
        "populationCounts":
            List<dynamic>.from(populationCounts.map((x) => x.toJson())),
      };
}

class PopulationCount {
  String year;
  String? value;
  Sex? sex;
  Reliabilty? reliabilty;

  PopulationCount({
    required this.year,
    required this.value,
    required this.sex,
    required this.reliabilty,
  });

  factory PopulationCount.fromJson(Map<String, dynamic> json) =>
      PopulationCount(
        year: json["year"],
        value: json["value"],
        sex: sexValues.map[json["sex"]],
        reliabilty: reliabiltyValues.map[json["reliabilty"]],
      );

  Map<String, dynamic> toJson() => {
        "year": year,
        "value": value,
        "sex": sexValues.reverse[sex],
        "reliabilty": reliabiltyValues.reverse[reliabilty],
      };
}

enum Reliabilty {
  CITY_INNER,
  FINAL_FIGURE_COMPLETE,
  OTHER_ESTIMATE,
  PROVISIONAL_FIGURE
}

final reliabiltyValues = EnumValues({
  "city inner": Reliabilty.CITY_INNER,
  "Final figure, complete": Reliabilty.FINAL_FIGURE_COMPLETE,
  "Other estimate": Reliabilty.OTHER_ESTIMATE,
  "Provisional figure": Reliabilty.PROVISIONAL_FIGURE
});

enum Sex { BOTH_SEXES, USUALLY }

final sexValues =
    EnumValues({"Both Sexes": Sex.BOTH_SEXES, "usually": Sex.USUALLY});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
