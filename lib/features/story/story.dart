class Story {
  int id;
  String storyTitle;
  String choice1;
  String choice2;
  List<int> nextStory = [];

  Story({
    required this.id,
    required this.storyTitle,
    required this.choice1,
    required this.choice2,
    required this.nextStory,
  });
}
