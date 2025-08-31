import 'package:flutter/material.dart';

class InvoicesPage extends StatefulWidget {
  @override
  _InvoicesPageState createState() => _InvoicesPageState();
}

class _InvoicesPageState extends State<InvoicesPage> {
  // Sample invoice data
  final List<Invoice> invoices = [
    Invoice('#Invoice No', 'Customer Name', 'SAR 10,000.00', 'Pending'),
    Invoice('#Invoice No', 'Customer Name', 'SAR 10,000.00', 'Invoiced'),
    Invoice('#Invoice No', 'Customer Name', 'SAR 10,000.00', 'Cancelled'),
    Invoice('#Invoice No', 'Customer Name', 'SAR 10,000.00', 'Pending'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(context),

            // Search and filter row
            _buildSearchFilter(),

            // Invoice list
            Expanded(child: _buildInvoiceList()),
          ],
        ),
      ),
    );
  }

  // Header with back button
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back, color: Colors.white, size: 24),
          ),
          SizedBox(width: 20),
          Text(
            'Invoices',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Search and filter section
  Widget _buildSearchFilter() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // Search box
          Expanded(
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search',
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          SizedBox(width: 10),

          // Filter button
          Container(
            height: 45,
            padding: EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.filter_list, color: Colors.blue, size: 20),
                SizedBox(width: 8),
                Text('Add Filters', style: TextStyle(color: Colors.blue)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Invoice list
  Widget _buildInvoiceList() {
    return ListView.builder(
      padding: EdgeInsets.all(20),
      itemCount: invoices.length,
      itemBuilder: (context, index) {
        return _buildInvoiceCard(invoices[index]);
      },
    );
  }

  // Individual invoice card
  Widget _buildInvoiceCard(Invoice invoice) {
    // Get color based on status
    Color statusColor = _getStatusColor(invoice.status);

    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Invoice number and status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                invoice.invoiceNo,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              Text(
                invoice.status,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),

          // Customer name and amount
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                invoice.customerName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                invoice.amount,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Get color based on status
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'invoiced':
        return Colors.blue;
      case 'cancelled':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }
}

// Invoice model class
class Invoice {
  final String invoiceNo;
  final String customerName;
  final String amount;
  final String status;

  Invoice(this.invoiceNo, this.customerName, this.amount, this.status);
}
