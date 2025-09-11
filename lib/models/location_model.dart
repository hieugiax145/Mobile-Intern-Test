class LocationModel {
  String? title;
  String? id;
  String? resultType;
  Address? address;
  Position? position;
  List<Position>? access;
  int? distance;
  List<Categories>? categories;
  List<References>? references;
  // Highlights? highlights;

  LocationModel({
    this.title,
    this.id,
    this.resultType,
    this.address,
    this.position,
    this.access,
    this.distance,
    this.categories,
    this.references,
    // this.highlights
  });

  LocationModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    id = json['id'];
    resultType = json['resultType'];
    address = json['address'] != null ? new Address.fromJson(json['address']) : null;
    position = json['position'] != null ? new Position.fromJson(json['position']) : null;
    if (json['access'] != null) {
      access = <Position>[];
      json['access'].forEach((v) {
        access!.add(new Position.fromJson(v));
      });
    }
    distance = json['distance'];
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(new Categories.fromJson(v));
      });
    }
    if (json['references'] != null) {
      references = <References>[];
      json['references'].forEach((v) {
        references!.add(new References.fromJson(v));
      });
    }
    // highlights = json['highlights'] != null
    //     ? new Highlights.fromJson(json['highlights'])
    //     : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['id'] = this.id;
    data['resultType'] = this.resultType;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    if (this.position != null) {
      data['position'] = this.position!.toJson();
    }
    if (this.access != null) {
      data['access'] = this.access!.map((v) => v.toJson()).toList();
    }
    data['distance'] = this.distance;
    if (this.categories != null) {
      data['categories'] = this.categories!.map((v) => v.toJson()).toList();
    }
    if (this.references != null) {
      data['references'] = this.references!.map((v) => v.toJson()).toList();
    }
    // if (this.highlights != null) {
    //   data['highlights'] = this.highlights!.toJson();
    // }
    return data;
  }
}

class Address {
  String? label;

  Address({this.label});

  Address.fromJson(Map<String, dynamic> json) {
    label = json['label'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['label'] = this.label;
    return data;
  }
}

class Position {
  double? lat;
  double? lng;

  Position({this.lat, this.lng});

  Position.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}

class Categories {
  String? id;
  String? name;
  bool? primary;

  Categories({this.id, this.name, this.primary});

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    primary = json['primary'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['primary'] = this.primary;
    return data;
  }
}

class References {
  Supplier? supplier;
  String? id;

  References({this.supplier, this.id});

  References.fromJson(Map<String, dynamic> json) {
    supplier = json['supplier'] != null ? new Supplier.fromJson(json['supplier']) : null;
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.supplier != null) {
      data['supplier'] = this.supplier!.toJson();
    }
    data['id'] = this.id;
    return data;
  }
}

class Supplier {
  String? id;

  Supplier({this.id});

  Supplier.fromJson(Map<String, dynamic> json) {
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    return data;
  }
}

//
// class Highlights {
//   List<String>? title;
//   Address? address;
//
//   Highlights({this.title, this.address});
//
//   Highlights.fromJson(Map<String, dynamic> json) {
//     if (json['title'] != null) {
//       title = <Null>[];
//       json['title'].forEach((v) {
//         title!.add(new Null.fromJson(v));
//       });
//     }
//     address =
//     json['address'] != null ? new Address.fromJson(json['address']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.title != null) {
//       data['title'] = this.title!.map((v) => v.toJson()).toList();
//     }
//     if (this.address != null) {
//       data['address'] = this.address!.toJson();
//     }
//     return data;
//   }
// }
//
// class Address {
//   List<Null>? label;
//
//   Address({this.label});
//
//   Address.fromJson(Map<String, dynamic> json) {
//     if (json['label'] != null) {
//       label = <Null>[];
//       json['label'].forEach((v) {
//         label!.add(new Null.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.label != null) {
//       data['label'] = this.label!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
