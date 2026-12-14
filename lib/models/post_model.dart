enum MediaType {
  image,
  verticalVideo,
  landscapeVideo,
}


class PostModel {
  final String avatarUrl;
  final String name;
  final bool isVerified;
  final String? brandLogoUrl;
  final String username;
  final String time;
  final String text;
  final List<String> mediaUrls;
  final MediaType mediaType;
  final String comments;
  final String reposts;
  final String likes;
  final String share;


PostModel({
  required this.avatarUrl,
  required this.name,
  this.isVerified=false,
  this.brandLogoUrl,
  required this.username,
  required this.time,
  required this.text,
  required this.mediaUrls,
  required this.mediaType,
  required this.comments,
  required this.reposts,
  required this.likes,
  required this.share,
});

}