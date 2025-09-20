import 'package:destini_flutter/choice.dart';

import 'story.dart';

class StoryBrain {
  final List<Story> _storyData = [
    Story(
      storyTitle:
          'Your car has blown a tire on a winding road in the middle of nowhere with no cell phone reception. You decide to hitchhike. A rusty pickup truck rumbles to a stop next to you. A man with a wide brimmed hat with soulless eyes opens the passenger door for you and asks: "Need a ride, boy?".',
      choice1: Choice('I\'ll hop in. Thanks for the help!', 2),
      choice2: Choice('Better ask him if he\'s a murderer first.', 1),
    ),
    Story(
      storyTitle: 'He nods slowly, unphased by the question.',
      choice1: Choice('At least he\'s honest. I\'ll climb in.', 2),
      choice2: Choice('Wait, I know how to change a tire.', 3),
    ),
    Story(
      storyTitle:
          'As you begin to drive, the stranger starts talking about his relationship with his mother. He gets angrier and angrier by the minute. He asks you to open the glovebox. Inside you find a bloody knife, two severed fingers, and a cassette tape of Elton John. He reaches for the glove box.',
      choice1: Choice('I love Elton John! Hand him the cassette tape.', 5),
      choice2: Choice('It\'s him or me! You take the knife and stab him.', 4),
    ),
    Story(
      storyTitle:
          'What? Such a cop out! Did you know traffic accidents are the second leading cause of accidental death for most adult age groups?',
      choice1: Choice('Restart', 0),
      choice2: Choice('', null),
    ),
    Story(
      storyTitle:
          'As you smash through the guardrail and careen towards the jagged rocks below you reflect on the dubious wisdom of stabbing someone while they are driving a car you are in.',
      choice1: Choice('Restart', 0),
      choice2: Choice('', null),
    ),
    Story(
      storyTitle:
          'You bond with the murderer while crooning verses of "Can you feel the love tonight". He drops you off at the next town. Before you go he asks you if you know any good places to dump bodies. You reply: "Try the pier".',
      choice1: Choice('Restart', 0),
      choice2: Choice('', null),
    ),
  ];

  int _storyNumber = 0;

  getFirstStoryTitle() {
    return _storyData[_storyNumber].storyTitle;
  }

  getChoice1() {
    return _storyData[_storyNumber].choice1?.text;
  }

  getChoice2() {
    return _storyData[_storyNumber].choice2?.text;
  }

  nextStory(int choiceNumber) {
    if (choiceNumber == 1) {
      _storyNumber = _storyData[_storyNumber].choice1.nextStoryIndex!;
    } else if (choiceNumber == 2 &&
        _storyData[_storyNumber].choice2?.nextStoryIndex != null) {
      _storyNumber = _storyData[_storyNumber].choice2!.nextStoryIndex!;
    } else {
      _storyNumber = 0;
    }
  }

  choiceExists() {
    return _storyData[_storyNumber].choice2?.nextStoryIndex != null;
  }
}
