import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:vikn_codes/View/invoices/invoice.dart';

class Homepage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildRevenueSection(),
                    _buildChart(),
                    _buildDateSelector(),
                    _buildBookingCards(context),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.local_taxi, color: Colors.blue, size: 30),
              SizedBox(width: 10),
              Text(
                'CabZing',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Stack(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey[800],
                child: Icon(Icons.person, color: Colors.grey),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Revenue display section
  Widget _buildRevenueSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Revenue', style: TextStyle(color: Colors.grey, fontSize: 16)),
          SizedBox(height: 5),
          Row(
            children: [
              Text('SAR ', style: TextStyle(fontSize: 16, color: Colors.white)),
              Text(
                '2,78,000.00',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Text(
            '+0% than last month',
            style: TextStyle(color: Colors.green, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildChart() {
    return Container(
      height: 180,
      padding: EdgeInsets.all(20),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: [
                FlSpot(0, 1),
                FlSpot(1, 1.5),
                FlSpot(2, 1.2),
                FlSpot(3, 2),
                FlSpot(4, 2.8),
                FlSpot(5, 2.5),
                FlSpot(6, 2.2),
                FlSpot(7, 1.8),
              ],
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,
              belowBarData: BarAreaData(
                show: true,
                color: Colors.blue.withOpacity(0.3),
              ),
              dotData: FlDotData(show: false),
            ),
          ],
        ),
      ),
    );
  }

  // Date selector
  Widget _buildDateSelector() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Text(
            'September 2023',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  ['01', '02', '03', '04', '05', '06', '07', '08']
                      .map(
                        (day) => Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4),
                          child: _buildDayItem(day, day == '03'),
                        ),
                      )
                      .toList(),
            ),
          ),
        ],
      ),
    );
  }

  // Individual day item
  Widget _buildDayItem(String day, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        day,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  // Booking cards
  Widget _buildBookingCards(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          _buildBookingCard(
            context: context,
            title: 'Bookings',
            value: '123',
            color: Colors.grey[800]!,
            letter: 'B',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BookingsPage()),
              );
            },
          ),
          SizedBox(height: 15),
          _buildBookingCard(
            context: context,
            title: 'Invoices',
            value: '10,232.00',
            color: Colors.teal[700]!,
            letter: 'I',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InvoicesPage()),
              );
            },
          ),
        ],
      ),
    );
  }

  // Individual booking card - clickable
  Widget _buildBookingCard({
    required BuildContext context,
    required String title,
    required String value,
    required Color color,
    required String letter,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// Sample Bookings Page
class BookingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: Color(0xFF0A0A0A),
        title: Text('Bookings'),
        elevation: 0,
      ),
      body: Center(
        child: Text(
          'Bookings Page',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
