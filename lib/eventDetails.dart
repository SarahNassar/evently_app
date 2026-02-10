import 'package:evently_app/eventEdit.dart';
import 'package:evently_app/main.dart';
import 'package:flutter/material.dart';

class Eventdetails extends StatefulWidget {
  final Event event;
  const Eventdetails({super.key, required this.event});

  @override
  State<Eventdetails> createState() => _EventdetailsState();
}

class _EventdetailsState extends State<Eventdetails> {
  late Event event;
  @override
  void initState() {
    super.initState();
    event = widget.event;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            child: Image(image: AssetImage('assets/images/back.png')),
          ),
        ),
        title: Text(
          'Event details',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          InkWell(
            onTap: () async {
              final updatedEvent = await Navigator.push<Event>(
                context,
                MaterialPageRoute(
                  builder: (_) => Eventedit(event: widget.event),
                ),
              );
              if (updatedEvent != null) {
                setState(() {
                  event = updatedEvent;
                });
              }
            },
            child: Image.asset('assets/images/edit.png'),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Image.asset('assets/images/delete.png'),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Image(image: AssetImage('assets/images/sport.png')),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'We’re going to play football',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
              textAlign: TextAlign.start,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: EdgeInsets.all(16),
              width: 343,
              height: 76,
              decoration: BoxDecoration(color: Color(0xffFFFFFF)),
              child: Row(
                spacing: 20,
                children: [
                  Icon(Icons.calendar_month_sharp, color: Color(0xff0E3A99)),
                  Column(
                    children: [
                      Text(
                        '21 January ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff1C1C1C),
                        ),
                      ),
                      Text(
                        '12:12 PM ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffB9B9B9),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'Description ',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
              textAlign: TextAlign.start,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              width: 343,
              height: 179,
              decoration: BoxDecoration(color: Colors.white),
              child: Text(
                '\nLorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis  feugiat.',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xff1C1C1C),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
