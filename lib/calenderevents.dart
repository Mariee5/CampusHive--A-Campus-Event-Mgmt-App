import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'upload_service.dart';

class CalendarEventsScreen extends StatefulWidget {
  final String category;
  CalendarEventsScreen({required this.category});

  @override
  _CalendarEventsScreenState createState() => _CalendarEventsScreenState();
}

class _CalendarEventsScreenState extends State<CalendarEventsScreen> {
  final UploadService _uploadService = UploadService();
  DateTime _selectedDate = DateTime.now();
  List<Map<String, String>> _filteredEvents = [];
  bool _isLoading = false;  // ✅ Added to track loading state

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    setState(() {
      _isLoading = true;  // ✅ Show loading before fetching data
    });

    try {
      List<Map<String, String>> allEvents = await _uploadService.fetchEvents();

      setState(() {
        _filteredEvents = allEvents.where((event) {
          return event['date'] == _formatDate(_selectedDate) &&
              event['type'] == widget.category;
        }).toList();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading events: $e")),
      );
    }

    setState(() {
      _isLoading = false;  // ✅ Hide loading after fetching
    });
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.category} Events")),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2023, 1, 1),
            lastDay: DateTime.utc(2025, 12, 31),
            focusedDay: _selectedDate,
            calendarFormat: CalendarFormat.month,
            selectedDayPredicate: (day) => isSameDay(_selectedDate, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDate = selectedDay;
              });
              _loadEvents();
            },
          ),
          SizedBox(height: 20),
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())  // ✅ Show loading spinner
                : _filteredEvents.isEmpty
                ? Center(child: Text("No events on this date"))
                : ListView.builder(
              itemCount: _filteredEvents.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text(_filteredEvents[index]['title']!, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(_filteredEvents[index]['details']!),
                    leading: Icon(Icons.event, color: Colors.blue),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
