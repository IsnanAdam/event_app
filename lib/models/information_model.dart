class InformationModel {
  final String id;
  final String title;
  final String content;
  final String event_date;
  final String imageUrl;
  final String registration;
  final String creatorId; 

  InformationModel({
    required this.id,
    required this.title,
    required this.content,
    required this.event_date,
    required this.imageUrl,
    required this.registration,
    required this.creatorId,
  });

  factory InformationModel.fromJson(Map<String, dynamic> json) {
    return InformationModel(
      id: json["id"],
      title: json["title"],
      content: json["content"],
      event_date: json["event_date"],
      imageUrl: json["imageUrl"],
      registration: json["registration"],
      creatorId: json["creatorId"], 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "content": content,
      "event_date": event_date,
      "imageUrl": imageUrl,
      "registration": registration,
      "creatorId": creatorId, 
    };
  }
}
