import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'task_page.dart';

class CalendarPage extends StatefulWidget {
  final String userEmail;
  CalendarPage({required this.userEmail});

  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  String _toIso(DateTime d) {
    return "${d.year.toString().padLeft(4, '0')}-"
           "${d.month.toString().padLeft(2, '0')}-"
           "${d.day.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A1A2F), 

      appBar: AppBar(
        backgroundColor: Color(0xFF0A1A2F),
        elevation: 0,
        title: Text(
          "Calendário - ${widget.userEmail}",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            
            Card(
              color: Color(0xFF0A1A2F),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: EdgeInsets.all(8),
                child: TableCalendar(
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _focusedDay,

                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),

                  onDaySelected: (selected, focused) {
                    setState(() {
                      _selectedDay = selected;
                      _focusedDay = focused;
                    });

                    // ABRIR TAREFAS DO DIA
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TasksPage(dateIso: _toIso(selected)),
                      ),
                    );
                  },

                 
                  calendarStyle: CalendarStyle(
                    defaultDecoration: BoxDecoration(
                      color: Color(0xFF1B263B),
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    weekendDecoration: BoxDecoration(
                      color: Color(0xFF1B263B),
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    selectedDecoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    selectedTextStyle: TextStyle(
                        color: Color(0xFF0A1A2F), fontWeight: FontWeight.bold),

                    todayDecoration: BoxDecoration(
                      color: Colors.blueAccent,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(8),
                    ),

                    defaultTextStyle: TextStyle(color: Colors.white),
                    weekendTextStyle: TextStyle(color: Colors.white),
                    todayTextStyle: TextStyle(color: Colors.white),
                  ),

                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: TextStyle(color: Colors.white70),
                    weekendStyle: TextStyle(color: Colors.white70),
                  ),

                  headerStyle: HeaderStyle(
                    titleCentered: true,
                    formatButtonVisible: false,
                    titleTextStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                    leftChevronIcon:
                        Icon(Icons.chevron_left, color: Colors.white),
                    rightChevronIcon:
                        Icon(Icons.chevron_right, color: Colors.white),
                  ),
                ),
              ),
            ),

            SizedBox(height: 16),

          
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Color(0xFF0A1A2F),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              onPressed: () {
                final today = _toIso(DateTime.now());
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TasksPage(dateIso: today),
                  ),
                );
              },
              icon: Icon(Icons.list_alt),
              label: Text("Tarefas de hoje"),
            ),
          ],
        ),
      ),
    );
  }
}
