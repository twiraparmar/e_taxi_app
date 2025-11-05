class RouteDirectionRequest {
  double? originLat;
  double? originLng;
  double? destinationLat;
  double? destinationLng;
  List<Intermediates>? intermediates;

  RouteDirectionRequest(
      {this.originLat,
      this.originLng,
      this.destinationLat,
      this.destinationLng,
      this.intermediates});

  RouteDirectionRequest.fromJson(Map<String, dynamic> json) {
    originLat = json['origin_lat'];
    originLng = json['origin_lng'];
    destinationLat = json['destination_lat'];
    destinationLng = json['destination_lng'];
    if (json['intermediates'] != null) {
      intermediates = <Intermediates>[];
      json['intermediates'].forEach((v) {
        intermediates!.add(Intermediates.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['origin_lat'] = originLat;
    data['origin_lng'] = originLng;
    data['destination_lat'] = destinationLat;
    data['destination_lng'] = destinationLng;
    if (intermediates != null) {
      data['intermediates'] = intermediates!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Intermediates {
  double? lat;
  double? lng;

  Intermediates({this.lat, this.lng});

  Intermediates.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lat'] = lat;
    data['lng'] = lng;
    return data;
  }
}
