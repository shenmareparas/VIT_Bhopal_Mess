import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:vit_bhopal_mess/utils/app_motion.dart';
import 'package:vit_bhopal_mess/widgets/dev_card.dart';
import 'package:vit_bhopal_mess/widgets/responsive_layout.dart';

class Developer extends StatelessWidget {
  const Developer({super.key});

  static int _calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    var age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final parasAge = _calculateAge(DateTime(2003, 5, 26));
    final amanAge = _calculateAge(DateTime(2001, 11, 13));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Developer & Contributors'),
        centerTitle: true,
      ),
      body: ResponsiveContentWrapper(
        maxWidth: 780,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StaggeredEntrance(
                index: 0,
                child: Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 8),
                  child: Text(
                    'Creator',
                    style: Theme.of(context)
                        .textTheme
                        .titleMediumEmphasized
                        ?.copyWith(
                          color: colorScheme.primary,
                          letterSpacing: 0.5,
                        ),
                  ),
                ),
              ),
              StaggeredEntrance(
                index: 1,
                child: DevCard(
                  name: "Paras Shenmare",
                  description: "$parasAge | Yavatmal, Maharashtra",
                  image: "assets/images/paras_shenmare.jpg",
                  socials: [
                    Socials(
                      tooltip: "GitHub",
                      iconSize: 22,
                      icon: const FaIcon(FontAwesomeIcons.github),
                      link: "https://github.com/shenmareparas",
                    ),
                    Socials(
                      tooltip: "LinkedIn",
                      iconSize: 22,
                      icon: const FaIcon(FontAwesomeIcons.linkedin),
                      link: "https://www.linkedin.com/in/parasshenmare",
                    ),
                    Socials(
                      tooltip: "Google Play",
                      iconSize: 20,
                      icon: const FaIcon(FontAwesomeIcons.googlePlay),
                      link:
                          "https://play.google.com/store/apps/dev?id=5625933656259473047",
                    ),
                    Socials(
                      tooltip: "Instagram",
                      iconSize: 22,
                      icon: const FaIcon(FontAwesomeIcons.instagram),
                      link: "https://www.instagram.com/parasshenmare/",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              StaggeredEntrance(
                index: 2,
                child: Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 8),
                  child: Text(
                    'Contributor',
                    style: Theme.of(context)
                        .textTheme
                        .titleMediumEmphasized
                        ?.copyWith(
                          color: colorScheme.primary,
                          letterSpacing: 0.5,
                        ),
                  ),
                ),
              ),
              StaggeredEntrance(
                index: 3,
                child: DevCard(
                  name: "Aman Kumar",
                  description: "$amanAge | Meerut, Uttar Pradesh",
                  image: "assets/images/aman_singh.jpg",
                  socials: [
                    Socials(
                      tooltip: "Instagram",
                      iconSize: 22,
                      icon: const FaIcon(FontAwesomeIcons.instagram),
                      link: "https://www.instagram.com/aman_1311_",
                    ),
                    Socials(
                      tooltip: "LinkedIn",
                      iconSize: 22,
                      icon: const FaIcon(FontAwesomeIcons.linkedin),
                      link: "https://www.linkedin.com/in/amankumarsingh1311",
                    ),
                    Socials(
                      tooltip: "Twitter",
                      iconSize: 22,
                      icon: const FaIcon(FontAwesomeIcons.twitter),
                      link: "https://twitter.com/Aman_Kumar_1311",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
