import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomCalendar extends StatefulWidget {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final Function(DateTime, DateTime) onDaySelected;
  final Function(int, int) onMonthChanged;
  final Set<DateTime> blueDotDays;
  final Set<DateTime> greenDotDays;

  const CustomCalendar({
    Key? key,
    required this.focusedDay,
    this.selectedDay,
    required this.onDaySelected,
    required this.blueDotDays,
    required this.greenDotDays,
    required this.onMonthChanged,
  }) : super(key: key);

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  late DateTime _focusedDay;
  late DateTime _firstDay;
  late DateTime _lastDay;
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _focusedDay = widget.focusedDay;
    _selectedDay = widget.selectedDay;
    _updateDateRange();
  }

  void _updateDateRange() {
    _firstDay = DateTime(_focusedDay.year - 1, _focusedDay.month, 1);
    _lastDay = DateTime(_focusedDay.year + 1, _focusedDay.month, 31);
  }

  void _onLeftArrowTap() {
    setState(() {
      if (_focusedDay.month == 1) {
        _focusedDay = DateTime(_focusedDay.year - 1, 12, 1);
      } else {
        _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1, 1);
      }
      widget.onMonthChanged(_focusedDay.year, _focusedDay.month);
      _updateDateRange();
    });
  }

  void _onRightArrowTap() {
    setState(() {
      if (_focusedDay.month == 12) {
        _focusedDay = DateTime(_focusedDay.year + 1, 1, 1);
      } else {
        _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1, 1);
      }
      widget.onMonthChanged(_focusedDay.year, _focusedDay.month);
      _updateDateRange();
    });
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });
    widget.onDaySelected(selectedDay, focusedDay);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390,
      height: 370,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(Icons.chevron_left),
                  onPressed: _onLeftArrowTap,
                  color: Colors.black,
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  iconSize: 24,
                ),
                Text(
                  '${_focusedDay.year}년 ${_focusedDay.month}월',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF222222),
                    letterSpacing: -0.005,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.chevron_right),
                  onPressed: _onRightArrowTap,
                  color: Colors.black,
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  iconSize: 24,
                ),
              ],
            ),
            SizedBox(height: 10),
            Expanded(
              child: TableCalendar(
                firstDay: _firstDay,
                lastDay: _lastDay,
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                calendarFormat: CalendarFormat.month,
                headerVisible: false,
                daysOfWeekHeight: 40,
                rowHeight: 40,
                availableGestures: AvailableGestures.none,
                calendarStyle: CalendarStyle(
                  outsideDaysVisible: true,
                  defaultTextStyle: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF222222),
                  ),
                  weekendTextStyle: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF222222),
                  ),
                  selectedDecoration: BoxDecoration(
                    color: Color(0xFFE67624),
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0xFFE67624)),
                  ),
                  todayTextStyle: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFE67624),
                  ),
                  outsideTextStyle: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFC2C2C2),
                  ),
                  cellMargin: EdgeInsets.zero,
                  cellPadding: EdgeInsets.zero,
                ),
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF707070),
                  ),
                  weekendStyle: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF707070),
                  ),
                ),
                onDaySelected: _onDaySelected,
                calendarBuilders: CalendarBuilders(
                  dowBuilder: (context, day) {
                    final text =
                        ['일', '월', '화', '수', '목', '금', '토'][day.weekday % 7];
                    return Center(
                      child: Text(
                        text,
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF707070),
                        ),
                      ),
                    );
                  },
                  markerBuilder: (context, date, events) {
                    final markers = <Widget>[];

                    if (widget.blueDotDays
                        .contains(DateTime(date.year, date.month, date.day))) {
                      markers.add(
                        Positioned(
                          bottom: 1,
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: Color(0xFF2196F3),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      );
                    }

                    if (widget.greenDotDays
                        .contains(DateTime(date.year, date.month, date.day))) {
                      markers.add(
                        Positioned(
                          bottom: 1,
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: Color(0xFF4CAF50),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      );
                    }

                    return Stack(
                      alignment: Alignment.center,
                      children: markers,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
