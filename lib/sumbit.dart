import 'package:flutter/material.dart';
import 'package:localizations_test_app/login/login_screen.dart';

import 'animation/RotattionTranition.dart';

class RatingScreen extends StatefulWidget {
  @override
  _RatingScreenState createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int _selectedStars = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rate Our App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'How would you rate our app?',
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                IconButton(
                  icon: _selectedStars >= 1
                      ? Icon(Icons.star, color: Colors.orange)
                      : Icon(Icons.star_border),
                  onPressed: () {
                    setState(() {
                      _selectedStars = 1;
                    });
                  },
                ),
                IconButton(
                  icon: _selectedStars >= 2
                      ? Icon(Icons.star, color: Colors.orange)
                      : Icon(Icons.star_border),
                  onPressed: () {
                    setState(() {
                      _selectedStars = 2;
                    });
                  },
                ),
                IconButton(
                  icon: _selectedStars >= 3
                      ? Icon(Icons.star, color: Colors.orange)
                      : Icon(Icons.star_border),
                  onPressed: () {
                    setState(() {
                      _selectedStars = 3;
                    });
                  },
                ),
                IconButton(
                  icon: _selectedStars >= 4
                      ? Icon(Icons.star, color: Colors.orange)
                      : Icon(Icons.star_border),
                  onPressed: () {
                    setState(() {
                      _selectedStars = 4;
                    });
                  },
                ),
                IconButton(
                  icon: _selectedStars >= 5
                      ? Icon(Icons.star, color: Colors.orange)
                      : Icon(Icons.star_border),
                  onPressed: () {
                    setState(() {
                      _selectedStars = 5;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(RotateTranition(page: LoginIn(),));
              },
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildThankYouScreen() {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AnimatedContainer(
              duration: Duration(seconds: 1),
              width: 200,
              height: 200,
              color: Colors.yellow,
              alignment: Alignment.center,
              child: Text(
                'Thank you for your rating!',
                style: TextStyle(fontSize: 20.0),
              ),
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(RotateTranition(page: LoginIn(),));
              },
              child: Text('Close'),
            ),
          ],
        ),
      ),
    );
  }
}


