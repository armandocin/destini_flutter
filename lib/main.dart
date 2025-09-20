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
                child: FilledButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.fromMap({
                      WidgetState.pressed | WidgetState.hovered:
                          Colors.red[800],
                      WidgetState.any: Colors.red,
                    }),
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                  ),
                  child: Text(
                    brain.getChoice1(),
                    style: TextStyle(fontSize: 20.0),
                  ),
                  onPressed: () {
                    nextStory(1);
                  },
                ),
              ),
              SizedBox(height: 20.0),
              Expanded(
                flex: 2,
                child: Visibility(
                  visible: brain.choiceExists(),
                  child: FilledButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.fromMap({
                        WidgetState.pressed | WidgetState.hovered:
                            Colors.blue[800],
                        WidgetState.any: Colors.blue,
                      }),
                      foregroundColor: WidgetStateProperty.all(Colors.white),
                    ),
                    child: Text(
                      brain.getChoice2(),
                      style: TextStyle(fontSize: 20.0),
                    ),
                    onPressed: () {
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
