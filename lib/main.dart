import 'package:flutter/material.dart';
import 'features/story/story_brain.dart';

void main() {
  runApp(const Destini());
}

// void main() => runApp(const Destini());

class Destini extends StatelessWidget {
  const Destini({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData.dark(), home: StoryPage());
  }
}

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});
  @override
  StoryPageState createState() => StoryPageState();
}

class StoryPageState extends State<StoryPage> {
  void checkChoice(int choiceNumber) {
    setState(() {
      setNextStory(choiceNumber);
      getStory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/background.png'),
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
                    getStory().storyTitle,

                    style: TextStyle(fontSize: 25.0),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: TextButton(
                  onPressed: () {
                    checkChoice(1);
                  },
                  style: TextButton.styleFrom(backgroundColor: Colors.red),
                  child: Text(
                    getStory().choice1,
                    style: TextStyle(fontSize: 20.0),
                  ),
                ),
              ),
              SizedBox(height: 20.0),

              getStory().nextStory.length > 1
                  ? Expanded(
                      flex: 2,
                      child: TextButton(
                        onPressed: () {
                          checkChoice(2);
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.blue,
                        ),
                        child: Text(
                          getStory().choice2,
                          style: TextStyle(fontSize: 20.0),
                        ),
                      ),
                    )
                  : Expanded(
                      flex: 2,
                      child: Visibility(
                        visible: false,
                        child: TextButton(
                          onPressed: () {
                            checkChoice(2);
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.blue,
                          ),
                          child: Text(
                            getStory().choice2,
                            style: TextStyle(fontSize: 20.0),
                          ),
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
