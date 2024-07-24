class CompanyModel {
  final int id;
  final String name;
  final String shortname;
  final String code;
  final String address;
  final String city;
  final String region;
  final String postcode;
  final String country;
  // final String custom1;
  // final String custom2;
  // final String custom3;
  final List<Course>? courses;

  CompanyModel({
    required this.id,
    required this.name,
    required this.shortname,
    required this.code,
    required this.address,
    required this.city,
    required this.region,
    required this.postcode,
    required this.country,
    // required this.custom1,
    // required this.custom2,
    // required this.custom3,
    this.courses,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    List<Course>? courses = [];

    if (json['courses'] != null) {
      courses = List<Course>.from(
          json['courses'].map((course) => Course.fromJson(course)));
    }

    return CompanyModel(
      id: json['id'] as int,
      name: json["name"],
      shortname: json["shortname"],
      code: json["code"],
      address: json["address"],
      city: json["city"],
      region: json["region"],
      postcode: json["postcode"],
      country: json["country"],
      courses: courses,
    );
  }
}

class Course {
  final int id;
  final String fullname;
  final String? courseimage;
  final int? lessonCount;
  final String? hasCertificate;
  final List<String>? enrolTypes;

  Course({
    required this.id,
    required this.fullname,
    this.courseimage,
    this.lessonCount,
    this.hasCertificate,
    this.enrolTypes,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    List<String>? enrolTypes = [];

    if (json['enrol_types'] != null) {
      enrolTypes =
          List<String>.from(json['enrol_types'].map((type) => type as String));
    }

    return Course(
      id: json['id'] as int,
      fullname: json['fullname'],
      courseimage: json['courseimage'],
      lessonCount: json['lesson_count'],
      hasCertificate: json['has_certificate'],
      enrolTypes: enrolTypes,
    );
  }
}
