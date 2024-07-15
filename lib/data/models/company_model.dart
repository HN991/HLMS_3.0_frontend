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

  CompanyModel.fromJson(Map<String, dynamic> json)
      : id = json['id'] as int,
        name = json["name"],
        shortname = json["shortname"],
        code = json["code"],
        address = json["address"],
        city = json["city"],
        region = json["region"],
        postcode = json["postcode"],
        country = json["country"],
        courses = (json['courses'] as List<dynamic>?)
            ?.map((course) => Course(
                  id: course['id'] as int,
                  fullname: course['fullname'],
                  courseimage: course['courseimage'],
                  lessonCount: course['lesson_count'],
                  hasCertificate: course['has_certificate'],
                ))
            .toList();
}

class Course {
  final int id;
  final String fullname;
  final String? courseimage;
  final int? lessonCount;
  final String? hasCertificate;
  // final List<dynamic> customfields;

  Course({
    required this.id,
    required this.fullname,
    this.courseimage,
    this.lessonCount,
    this.hasCertificate,
    // required this.customfields,
  });
}
