import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MYapp());
}

class MYapp extends StatelessWidget {
  const MYapp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StopwatchHomeScreen(),
    );
  }
}

class StopwatchHomeScreen extends StatefulWidget {
  const StopwatchHomeScreen({super.key});

  @override
  State<StopwatchHomeScreen> createState() => _StopwatchHomeScreenState();
}

class _StopwatchHomeScreenState extends State<StopwatchHomeScreen> {
  int miliseconds = 0, seconds = 0, minutes = 0, hours = 0;
  String digitSeconds = "00",
      digitMinutes = "00",
      digitHours = "00",
      digitMiliseconds = "00";
  Timer? timer;
  bool started = false;
  List<String> laps = [];

  void stop() {
    timer?.cancel();
    setState(() {
      started = false;
    });
  }

  void reset() {
    timer?.cancel();
    setState(() {
      miliseconds = 0;
      seconds = 0;
      minutes = 0;
      hours = 0;

      digitMiliseconds = "00";
      digitSeconds = "00";
      digitMinutes = "00";
      digitHours = "00";
      started = false;
      laps.clear();
    });
  }

  void addLaps() {
    String currentLap =
        "$digitHours:$digitMinutes:$digitSeconds:$digitMiliseconds";
    setState(() {
      laps.insert(0, currentLap);
    });
  }

  void start() {
    started = true;
    timer = Timer.periodic(const Duration(milliseconds: 10), (timer) {
      int localMiliseconds = miliseconds + 10;
      int localSeconds = seconds;
      int localMinutes = minutes;
      int localHours = hours;
      if (localMiliseconds >= 1000) {
        localSeconds++;
        localMiliseconds = 0;
        if (localSeconds >= 60) {
          localMinutes++;
          localSeconds = 0;
          if (localMinutes >= 60) {
            localHours++;
            localMinutes = 0;
          }
        }
      }

      setState(() {
        miliseconds = localMiliseconds;
        seconds = localSeconds;
        minutes = localMinutes;
        hours = localHours;
        digitMiliseconds = (miliseconds ~/ 10).toString().padLeft(2, '0');
        digitSeconds = seconds.toString().padLeft(2, '0');
        digitMinutes = minutes.toString().padLeft(2, '0');
        digitHours = hours.toString().padLeft(2, '0');
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C2757),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Center(
                child: Text(
                  "Stopwatch App",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "$digitHours:$digitMinutes:$digitSeconds:$digitMiliseconds",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 70,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                height: 400,
                decoration: BoxDecoration(
                  color: const Color(0xFF323F68),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListView.builder(
                  itemCount: laps.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: Dismissible(
                        key: UniqueKey(),
                        direction: DismissDirection.startToEnd,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(Icons.delete, color: Colors.white),
                                Text(
                                  "Delete the Lap",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        onDismissed: (direction) {
                          setState(() {
                            laps.removeAt(index);
                          });
                        },
                        child: ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          leading: Icon(Icons.timer, color: Colors.white),
                          title: Text(
                            "Lap ${laps.length - index}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                          trailing: Text(
                            laps[index],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: RawMaterialButton(
                      onPressed: () {
                        (!started) ? start() : stop();
                      },
                      shape: const StadiumBorder(
                        side: BorderSide(color: Colors.blue),
                      ),
                      child: Text(
                        (!started) ? "Start" : "Pause",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      if (started) {
                        addLaps();
                      }
                    },
                    icon: const Icon(Icons.flag),
                    color: Colors.white,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RawMaterialButton(
                      onPressed: reset,
                      fillColor: Colors.blue,
                      shape: const StadiumBorder(
                        side: BorderSide(color: Colors.blue),
                      ),
                      child: const Text(
                        "Reset",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
