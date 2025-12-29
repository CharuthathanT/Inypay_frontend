import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inpay_app/presentation/screen/homepage/home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());
    
    // Modern Color Palette
    const Color primaryDark = Color(0xFF0F172A); // Deep Navy
    const Color accentBlue = Color(0xFF3B82F6);  // Electric Blue
    const Color surfaceColor = Colors.white;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Light grey-blue background
      body: CustomScrollView(
        slivers: [
          // --- STYLISH APP BAR ---
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: primaryDark,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: const Text(
                "InyPay Dashboard",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryDark, Color(0xFF1E293B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () => controller.logout(context),
                icon: const Icon(Icons.power_settings_new, color: Colors.white),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- PREMIUM BALANCE CARD ---
                  Obx(() => Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [accentBlue, Color(0xFF2563EB)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: accentBlue.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Total Balance", style: TextStyle(color: Colors.white70, fontSize: 16)),
                            Icon(Icons.contactless_outlined, color: Colors.white.withOpacity(0.5), size: 30),
                          ],
                        ),
                        const SizedBox(height: 10),
                        controller.isLoading.value
                            ? const CircularProgressIndicator(color: Colors.white)
                            : Text(
                                '₹ ${controller.balance.value}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1,
                                ),
                              ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  )),

                  const SizedBox(height: 30),

                  // --- PILL STYLE ACTION BUTTONS ---
                  // Row(
                  //   children: [
                  //     Expanded(
                       
                  //     const SizedBox(width: 15),
                  //     Expanded(
                  //       child: _buildActionButton(
                  //         label: "Refresh",
                  //         icon: Icons.refresh_rounded,
                  //         color: Colors.white,
                  //         textColor: primaryDark,
                  //         isOutlined: true,
                  //         onTap: () => controller.refreshData(),
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  const SizedBox(height: 35),

                  const Text(
                    "Recent Activity",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryDark),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),

          // --- MODERN TRANSACTION LIST ---
          Obx(() {
            if (controller.isLoading.value && controller.transactions.isEmpty) {
              return const SliverFillRemaining(child: Center(child: CircularProgressIndicator()));
            }

            if (controller.transactions.isEmpty) {
              return const SliverFillRemaining(child: Center(child: Text("No transactions yet")));
            }

            return SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final tx = controller.transactions[index];
                    final bool isDebit = tx.type == 'DEBIT' || tx.type == 'TRANSFER';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade100),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDebit ? Colors.red.shade50 : Colors.green.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isDebit ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                            color: isDebit ? Colors.red : Colors.green,
                            size: 20,
                          ),
                        ),
                        title: Text(
                          tx.description,
                          style: const TextStyle(fontWeight: FontWeight.bold, color: primaryDark),
                        ),
                        subtitle: Text(tx.createdAt.split('T')[0], style: TextStyle(color: Colors.grey.shade500)),
                        trailing: Text(
                          '${isDebit ? "-" : "+"} ₹${tx.amount}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDebit ? Colors.red : Colors.green,
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: controller.transactions.length,
                ),
              ),
            );
          }),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }

  // Helper Widget for modern buttons
  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color color,
    Color textColor = Colors.white,
    bool isOutlined = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isOutlined ? Colors.transparent : color,
          borderRadius: BorderRadius.circular(16),
          border: isOutlined ? Border.all(color: color.withOpacity(0.2), width: 2) : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isOutlined ? color : textColor, size: 20),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: isOutlined ? color : textColor, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}