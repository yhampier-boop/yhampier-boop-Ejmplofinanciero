import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ==================================================
// APP PRINCIPAL
// ==================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Financiero',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2A2D3E),
        ),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

// ==================================================
// DASHBOARD
// ==================================================
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CustomAppBar(),
                SizedBox(height: 24),
                BalanceCard(),
                SizedBox(height: 20),
                ExpenseProgress(),
                SizedBox(height: 24),
                QuickActions(),
                SizedBox(height: 32),
                TransactionsList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==================================================
// APP BAR
// ==================================================
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Bienvenido 👋",
              style: TextStyle(color: Colors.grey),
            ),
            Text(
              "Yhampier",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.deepPurple.shade100,
          child: const Icon(Icons.person, color: Colors.deepPurple),
        ),
      ],
    );
  }
}

// ==================================================
// BALANCE CARD
// ==================================================
class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF2A2D3E), Color(0xFF5A5D72)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 16,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Balance total",
              style: TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 12),
            Text(
              "S/. 5,430.00",
              style: TextStyle(
                fontSize: 32,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            Chip(
              label: Text(
                "Cuenta Principal",
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.black26,
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// PROGRESO DE GASTOS
// ==================================================
class ExpenseProgress extends StatelessWidget {
  const ExpenseProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Gastos del mes",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        LinearProgressIndicator(
          value: 0.65,
          minHeight: 10,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        SizedBox(height: 6),
        Text(
          "65% del presupuesto usado",
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

// ==================================================
// ACCIONES
// ==================================================
class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: const [
        ActionButton(icon: Icons.send, label: "Enviar"),
        ActionButton(icon: Icons.download, label: "Recibir"),
        ActionButton(icon: Icons.receipt_long, label: "Pagos"),
        ActionButton(icon: Icons.credit_card, label: "Tarjetas"),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 28, color: const Color(0xFF2A2D3E)),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// ==================================================
// TRANSACCIONES
// ==================================================
class TransactionsList extends StatelessWidget {
  const TransactionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Últimas transacciones",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        TransactionItem(
          icon: Icons.shopping_bag,
          title: "Supermercado",
          date: "Hoy",
          amount: "- S/. 120",
          isExpense: true,
        ),
        SizedBox(height: 12),
        TransactionItem(
          icon: Icons.attach_money,
          title: "Salario",
          date: "Ayer",
          amount: "+ S/. 2,500",
          isExpense: false,
        ),
      ],
    );
  }
}

class TransactionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;
  final String amount;
  final bool isExpense;

  const TransactionItem({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    required this.amount,
    required this.isExpense,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
                isExpense ? Colors.red.shade100 : Colors.green.shade100,
            child: Icon(
              icon,
              color: isExpense ? Colors.red : Colors.green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(date, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isExpense ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}