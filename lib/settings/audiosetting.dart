import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class AudioSettingsScreen extends StatefulWidget {
  const AudioSettingsScreen({super.key});

  @override
  State<AudioSettingsScreen> createState() =>
      _AudioSettingsScreenState();
}

class _AudioSettingsScreenState extends State<AudioSettingsScreen> {

  //bool audioEnabled = true;
  bool backgroundMusic = false;
  //String selectedVoice = 'Male Voice';
  double selectedSpeed = 1.0;
  double volume = 0.7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new,color: AppColors.primary,size: 20, ),
        ),
        title: CustomText(text: 'Audio Settings',fontSize: 20,color: AppColors.primary, ),),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             SizedBox(height: 20),
              // Playback speed
              CustomText(
                text: 'Playback Speed',
                fontSize: 17,
                color: AppColors.primary,
              ),
            SizedBox(height: 10),
              settingsContainer(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${selectedSpeed}x',style: TextStyle(fontSize: 16,color: AppColors.primary,
                        ),
                      ),

                      Slider(
                        value: selectedSpeed,
                        min: 0.5,
                        max: 2.0,
                        divisions: 3,
                        activeColor: AppColors.heading,

                        onChanged: (value) {
                          setState(() {
                            selectedSpeed = value;
                          });
                        },
                      ),
                       Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text('0.5x'),
                          Text('1.0x'),
                          Text('1.5x'),
                          Text('2.0x'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

            SizedBox(height: 20),
              CustomText(text: 'Volume',fontSize: 17,color: AppColors.primary,
              ),
                SizedBox(height: 10),
              settingsContainer(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.volume_down,color: AppColors.primary,),

                          Expanded(
                            child: Slider(
                              value: volume,
                              min: 0,
                              max: 1,
                              activeColor: AppColors.heading,
                              onChanged: (value) {
                                setState(() {
                                  volume = value;
                                });
                              },
                            ),
                          ),
                          Icon(Icons.volume_up,color: AppColors.primary,),
                        ],
                      ),
                      Text(
                        '${(volume * 100).toInt()}%',
                        style: TextStyle( color: AppColors.primary, fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
                  SizedBox(height: 20),
              settingsContainer(
                child: SwitchListTile(
                  title: CustomText(text: 'Background Music',fontSize: 16,color: AppColors.primary,),
                  subtitle: const Text('Play background music while listening',style: TextStyle(fontSize: 13),),
                  value: backgroundMusic,
                  activeColor: AppColors.heading,
                  onChanged: (value) {
                    setState(() {
                      backgroundMusic = value;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable container
  Widget settingsContainer({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.heading.withOpacity(0.4),),
      ),

      child: child,
    );
  }
}