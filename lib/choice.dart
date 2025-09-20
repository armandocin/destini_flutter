class Choice {
  final String text;
  final int? nextStoryIndex; // Nullable if it's an ending choice

  Choice(this.text, this.nextStoryIndex);
}
