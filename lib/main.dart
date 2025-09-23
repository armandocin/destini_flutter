import 'package:destini_flutter/components/button.dart';
import 'package:destini_flutter/story_brain.dart';
import 'package:flutter/material.dart';

void main() => runApp(Destini());

class Destini extends StatelessWidget {
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData.dark(), home: StoryPage());
  }
}

class StoryPage extends StatefulWidget {
  _StoryPageState createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  StoryBrain brain = StoryBrain();

  nextStory(choiceNumber) {
    setState(() {
      brain.nextStory(choiceNumber);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        padding: EdgeInsets.symmetric(vertical: 50.0, horizontal: 15.0),
        constraints: BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                flex: 12,
                child: Center(
                  child: Text(
                    brain.getFirstStoryTitle(),
                    style: TextStyle(fontSize: 25.0),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Button(
                  color: Colors.red,
                  pressedColor: Colors.red[800],
                  label: brain.getChoice1(),
                  onPress: () {
                    nextStory(1);
                  },
                ),
              ),
              SizedBox(height: 20.0),
              Expanded(
                flex: 2,
                child: Visibility(
                  visible: brain.choiceExists(),
                  child: Button(
                    pressedColor: Colors.blue[800],
                    color: Colors.blue,
                    label: brain.getChoice2(),
                    onPress: () {
                      nextStory(2);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
