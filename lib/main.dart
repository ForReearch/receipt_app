import 'package:flutter/material.dart';

void main() {
  runApp(const ChargingReceiptApp());
}

class ChargingReceiptApp extends StatelessWidget {
  const ChargingReceiptApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Charging Session Receipt',
      theme: ThemeData(
        fontFamily: 'SF Pro Text',
        brightness: Brightness.light,
        primaryColor: const Color(0xFF1A3CBE),
        scaffoldBackgroundColor: const Color(0xFFF0F0F0),
      ),
      home: const ReceiptScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ReceiptScreen extends StatefulWidget {
  const ReceiptScreen({super.key});

  @override
  State<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends State<ReceiptScreen> {
  // Editable fields
  late TextEditingController txIdController;
  late TextEditingController startDateController;
  late TextEditingController endDateController;
  late TextEditingController durationController;
  late TextEditingController chargePointController;
  late TextEditingController locationController;
  late TextEditingController unitsController;
  late TextEditingController rateController;

  bool showEditPanel = true;

  // Display values
  String displayTxId = 'CX_42211';
  String displayStart = '03/06/26 • 19:04';
  String displayEnd = '03/06/26 • 19:41';
  String displayDuration = '00h 38m 43s';
  String displayChargePoint = 'sala5-2';
  String displayLocation = 'LimLong Sala5';
  double units = 93.49;
  double rate = 1200;

  @override
  void initState() {
    super.initState();
    txIdController = TextEditingController(text: 'CX_42211');
    startDateController = TextEditingController(text: '03/06/26 • 19:04');
    endDateController = TextEditingController(text: '03/06/26 • 19:41');
    durationController = TextEditingController(text: '00h 38m 43s');
    chargePointController = TextEditingController(text: 'sala5-2');
    locationController = TextEditingController(text: 'LimLong Sala5');
    unitsController = TextEditingController(text: '93.49');
    rateController = TextEditingController(text: '1200');
  }

  @override
  void dispose() {
    txIdController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    durationController.dispose();
    chargePointController.dispose();
    locationController.dispose();
    unitsController.dispose();
    rateController.dispose();
    super.dispose();
  }

  double get totalCost => units * rate;

  String formatMoney(double amount) {
    return 'KHR ${amount.toStringAsFixed(2)}';
  }

  void updateReceipt() {
    setState(() {
      displayTxId = txIdController.text;
      displayStart = startDateController.text;
      displayEnd = endDateController.text;
      displayDuration = durationController.text;
      displayChargePoint = chargePointController.text;
      displayLocation = locationController.text;
      units = double.tryParse(unitsController.text) ?? 0;
      rate = double.tryParse(rateController.text) ?? 0;
    });
  }

  void toggleEditPanel() {
    setState(() {
      showEditPanel = !showEditPanel;
    });
  }

  void downloadInvoice() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Download Invoice'),
        content: const Text(
          'Invoice download triggered!\n(In production, this would generate a PDF.)',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFFF2F2F2),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  children: [
                    const SizedBox(height: 12),

                    // Edit Panel
                    if (showEditPanel)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Edit Session Data',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF222222),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: toggleEditPanel,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: const Color(0xFF1A3CBE),
                                          width: 1.5,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        'Hide',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1A3CBE),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              child: Column(
                                children: [
                                  _buildTextField(
                                    'Transaction ID',
                                    txIdController,
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildTextField(
                                          'Session Started',
                                          startDateController,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _buildTextField(
                                          'Session Ended',
                                          endDateController,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  _buildTextField(
                                    'Duration',
                                    durationController,
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildTextField(
                                          'Charge Point',
                                          chargePointController,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _buildTextField(
                                          'Charge Location',
                                          locationController,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildNumberField(
                                          'Units Consumed (kWh)',
                                          unitsController,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _buildNumberField(
                                          'Cost per kWh (KHR)',
                                          rateController,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: updateReceipt,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xFF1A3CBE,
                                        ),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 11,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                      ),
                                      child: const Text(
                                        'Update Receipt',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(
                              color: const Color(0xFFAAAAAA),
                              width: 1.5,
                            ),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.arrow_back,
                              size: 18,
                              color: Color(0xFF333333),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A3CBE),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Help',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Amount Hero
                    Column(
                      children: [
                        Text(
                          formatMoney(totalCost),
                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111111),
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'For your charging session',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF777777),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0xFFCCCCCC),
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.bolt,
                                size: 16,
                                color: Color(0xFF555555),
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Charging Session',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF333333),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Session Details Card
                    _buildCard(
                      title: 'Session details',
                      children: [
                        _buildDetailRow(
                          icon: Icons.receipt_outlined,
                          label: 'Transaction Id',
                          value: displayTxId,
                        ),
                        _buildDetailRow(
                          icon: Icons.schedule_outlined,
                          label: 'Session started',
                          value: displayStart,
                        ),
                        _buildDetailRow(
                          icon: Icons.schedule_outlined,
                          label: 'Session ended',
                          value: displayEnd,
                        ),
                        _buildDetailRow(
                          icon: Icons.timer_outlined,
                          label: 'Duration of charging',
                          value: displayDuration,
                        ),
                        _buildDetailRow(
                          icon: Icons.bolt_outlined,
                          label: 'Charge point',
                          value: displayChargePoint,
                        ),
                        _buildDetailRow(
                          icon: Icons.location_on_outlined,
                          label: 'Charge location',
                          value: displayLocation,
                          underlined: true,
                          multiline: true,
                        ),
                      ],
                    ),

                    // Billing Details Card
                    _buildCard(
                      title: 'Billing details',
                      children: [
                        _buildBillingRow(
                          icon: Icons.bolt_outlined,
                          label: 'Unit consumed',
                          value: '${units.toStringAsFixed(2)} kWh',
                        ),
                        _buildBillingRow(
                          icon: Icons.attach_money,
                          label: 'Total cost',
                          value: formatMoney(totalCost),
                        ),
                        _buildBillingRow(
                          icon: Icons.receipt_outlined,
                          label: 'Sales Tax (0%)',
                          value: 'KHR 0.00',
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFFF2F2F2),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // You Paid Footer
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'You paid',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111111),
                          ),
                        ),
                        Text(
                          formatMoney(totalCost),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111111),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Download Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: downloadInvoice,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF1A3CBE),
                      side: const BorderSide(
                        color: Color(0xFF1A3CBE),
                        width: 2,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    child: const Text(
                      'Download invoice',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Color(0xFF888888),
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFDDDDDD),
                width: 1.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFDDDDDD),
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFF1A3CBE),
                width: 1.5,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 9,
            ),
          ),
          style: const TextStyle(fontSize: 14, color: Color(0xFF111111)),
        ),
      ],
    );
  }

  Widget _buildNumberField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Color(0xFF888888),
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFDDDDDD),
                width: 1.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFDDDDDD),
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFF1A3CBE),
                width: 1.5,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 9,
            ),
          ),
          style: const TextStyle(fontSize: 14, color: Color(0xFF111111)),
        ),
      ],
    );
  }

  Widget _buildCard({required String title, required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF222222),
                letterSpacing: 0.13,
              ),
            ),
            const SizedBox(height: 14),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    bool underlined = false,
    bool multiline = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: multiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 28,
            child: Icon(icon, size: 18, color: const Color(0xFF555555)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
          ),
          const SizedBox(width: 12),
          if (multiline)
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF111111),
                  decoration: underlined ? TextDecoration.underline : null,
                ),
              ),
            )
          else
            Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF111111),
                decoration: underlined ? TextDecoration.underline : null,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBillingRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Icon(icon, size: 18, color: const Color(0xFF555555)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF111111),
            ),
          ),
        ],
      ),
    );
  }
}
