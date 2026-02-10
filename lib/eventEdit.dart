import 'package:evently_app/main.dart';
import 'package:flutter/material.dart';

class Eventedit extends StatefulWidget {
  final Event event;
  const Eventedit({super.key, required this.event});

  @override
  State<Eventedit> createState() => _EventeditState();
}

class _EventeditState extends State<Eventedit> {
  late TextEditingController titleController;
  late TextEditingController descController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.event.title);
    descController = TextEditingController(text: widget.event.description);
  }

  DateTime? selectedDate;
  void getSelectedDate() async {
    var currentdate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (currentdate != null) {
      selectedDate == currentdate;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Image(image: AssetImage('assets/images/back.png')),
          ),
        ),
        title: Text(
          'Edit event',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Image(image: AssetImage('assets/images/book.png')),
          ),
          DefaultTabController(
            length: 4,
            child: TabBar(
              dividerColor: Colors.transparent,
              indicator: BoxDecoration(),
              isScrollable: true,
              labelPadding: EdgeInsets.symmetric(horizontal: 8),
              tabAlignment: TabAlignment.start,
              tabs: [
                Container(
                  width: 120,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Color(0xff0E3A99),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      spacing: 10,
                      children: [
                        Icon(Icons.menu_book_rounded, color: Colors.white),
                        Text(
                          'Book Club',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 90,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      spacing: 10,
                      children: [
                        Icon(Icons.motorcycle, color: Color(0xff0E3A99)),
                        Text('Sports'),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 90,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    spacing: 10,
                    children: [
                      Icon(Icons.cake_outlined, color: Color(0xff0E3A99)),
                      Text('Birthday'),
                    ],
                  ),
                ),
                Container(
                  width: 120,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Title',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              width: 323,
              height: 28,
              decoration: BoxDecoration(color: Colors.white),
              child: Text(
                'Reading book club ',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xff1C1C1C),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Description',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              margin: EdgeInsets.all(8),
              width: 343,
              height: 129,
              decoration: BoxDecoration(color: Colors.white),
              child: Text(
                'Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis  feugiat.',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xff1C1C1C),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.all(8),
            child: Row(
              spacing: 8,
              children: [
                Icon(Icons.calendar_month_rounded, color: Color(0xff0E3A99)),
                Expanded(
                  child: Text(
                    'Event Date',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
                GestureDetector(
                  onTap: getSelectedDate,
                  child: Text(
                    selectedDate == null
                        ? 'Jan 30 2026'
                        : selectedDate!.toString(),
                    style: TextStyle(
                      color: Color(0xff0E3A99),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.all(8),
            child: Row(
              spacing: 8,
              children: [
                Icon(Icons.watch_later_outlined, color: Color(0xff0E3A99)),
                Expanded(
                  child: Text(
                    'Event Time',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
                Text(
                  '11:22 PM',
                  style: TextStyle(
                    color: Color(0xff0E3A99),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                final updatedEvent = Event(
                  id: widget.event.id,
                  title: titleController.text,
                  description: descController.text,
                  date: widget.event.date,
                );
                Navigator.pop(context, updatedEvent);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff0E3A99),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Update Event',
                style: TextStyle(
                  color: Color(0xffFFFFFF),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
