class Tourist {
  final String id, name, phone, nationality, emergencyContact, status;
  final int safetyScore;
  final String digitalIdHash;
  Tourist({required this.id,required this.name,required this.phone,required this.nationality,required this.emergencyContact,required this.status,required this.safetyScore,required this.digitalIdHash});
  factory Tourist.fromJson(Map<String,dynamic> j)=>Tourist(id:j['id'],name:j['name'],phone:j['phone'],nationality:j['nationality'],emergencyContact:j['emergencyContact'],status:j['status']??'safe',safetyScore:j['safetyScore']??100,digitalIdHash:j['digitalIdHash']??'');
}
class LocationPoint {
  final double latitude,longitude,accuracy,speed;
  final String timestamp,zoneName,zoneType;
  LocationPoint({required this.latitude,required this.longitude,required this.accuracy,required this.speed,required this.timestamp,required this.zoneName,required this.zoneType});
  factory LocationPoint.fromJson(Map<String,dynamic> j)=>LocationPoint(latitude:(j['latitude'] as num).toDouble(),longitude:(j['longitude'] as num).toDouble(),accuracy:(j['accuracy'] as num? ?? 0).toDouble(),speed:(j['speed'] as num? ?? 0).toDouble(),timestamp:j['timestamp']??'',zoneName:j['zoneName']??'Unknown',zoneType:j['zoneType']??'unknown');
}
