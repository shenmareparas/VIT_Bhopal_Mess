import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:confetti/confetti.dart';
import 'package:vit_bhopal_mess/utils/app_motion.dart';
import 'package:vit_bhopal_mess/widgets/responsive_layout.dart';

class About extends StatefulWidget {
  const About({super.key});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  final _controller = ConfettiController();
  bool isPlaying = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Scaffold(
          appBar: AppBar(
            title: const Text('About'),
            centerTitle: true,
          ),
          body: ResponsiveContentWrapper(
            maxWidth: 640,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GentleScaleEntrance(
                      beginScale: 0.88,
                      child: CircleAvatar(
                        radius: 120,
                        backgroundImage: ResizeImage(
                          const AssetImage('assets/images/icon.png'),
                          width: 480,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    StaggeredEntrance(
                      index: 1,
                      child: Column(
                        children: [
                          Text(
                            'VITB Mess',
                            style: Theme.of(context)
                                .textTheme
                                .headlineLargeEmphasized,
                          ),
                          const Text(
                            'v1.2.0',
                            style: TextStyle(
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    const StaggeredEntrance(
                      index: 2,
                      child: Text(
                        "App aims to make it easier for\nVIT Bhopal University Students\nto find the correct food item\navailable at the mess based on\nthe current day and time",
                        style: TextStyle(
                          fontSize: 17,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 15),
                    const StaggeredEntrance(
                      index: 3,
                      child: Text(
                        'Developed by Paras Shenmare\n Made with 💚 in Flutter',
                        style: TextStyle(
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 15),
                    StaggeredEntrance(
                      index: 4,
                      child: ElevatedButton(
                        onPressed: () {
                          launchUrlString(
                              "mailto:shenmareparas+vitbmess@gmail.com?subject=VIT%20Bhopal%20Mess%20Feedback");
                        },
                        child: const IntrinsicWidth(
                          child: Row(
                            children: [
                              Text('Send Feedback   '),
                              Icon(Icons.send_rounded)
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    StaggeredEntrance(
                      index: 5,
                      child: ElevatedButton(
                        onPressed: () {
                          if (isPlaying) {
                            _controller.stop();
                          } else {
                            _controller.play();
                          }
                          isPlaying = !isPlaying;
                        },
                        child: const IntrinsicWidth(
                          child: Row(
                            children: [
                              Text('1.5K+ Downloads  '),
                              Icon(Icons.celebration_rounded)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        ConfettiWidget(
          confettiController: _controller,
          blastDirection: pi / 2,
          gravity: 0.01,
          emissionFrequency: 0.07,
          colors: const [
            Colors.lightGreenAccent,
            Colors.lightGreen,
            Colors.green,
            Colors.white,
          ],
        ),
      ],
    );
  }
}
