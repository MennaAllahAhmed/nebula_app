class Category {
  String? copyright;
  String? date;
  String? explanation;
  String? title;
  String? url;
  String? mediaType;
  String? thumbnailUrl;

  Category({
    this.copyright,
    this.date,
    this.explanation,
    this.title,
    this.url,
    this.mediaType,
    this.thumbnailUrl,
  });

  Category.fromJson(Map<String, dynamic> json) {
    copyright = json['copyright'];
    date = json['date'];
    explanation = json['explanation'];
    title = json['title'];
    url = json['url'];
    mediaType = json['media_type'];
    thumbnailUrl = json['thumbnail_url'];
  }
}
