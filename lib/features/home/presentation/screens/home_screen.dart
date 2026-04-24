import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sign_in_louder/core/theme/app_colors.dart';
import 'package:sign_in_louder/core/utils/responsive.dart';
import 'package:sign_in_louder/features/auth/presentation/providers/auth_notifier.dart';
import 'package:sign_in_louder/shared/widgets/custom_bottom_nav.dart';
import 'package:sign_in_louder/shared/widgets/success_dialog.dart';
import 'package:sign_in_louder/shared/widgets/wave_header.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({
    super.key,
    this.initialTabIndex = 1,
    this.showSuccessDialog = false,
  });

  final int initialTabIndex;
  final bool showSuccessDialog;

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late int _currentTab;

  @override
  void initState() {
    super.initState();
    _currentTab = widget.initialTabIndex.clamp(0, 3);

    if (widget.showSuccessDialog) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        showSuccessDialog(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(authNotifierProvider).session;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F8F8),
        bottomNavigationBar: CustomBottomNav(
          currentIndex: _currentTab,
          onTap: (index) => setState(() => _currentTab = index),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: Responsive.maxBodyWidth(context),
              ),
              child: _buildTabContent(session?.username ?? 'ShamsTest50'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(String username) {
    switch (_currentTab) {
      case 0:
        return _NotificationsTab();
      case 1:
        return _HomeTab();
      case 2:
        return const _ImportantQuestionsTab();
      case 3:
        return _ProfileTab(
          username: username,
          onOpenInfo: () => context.go('/account'),
          onLogout: () async {
            await ref.read(authNotifierProvider.notifier).signOut();
            if (!mounted) return;
            context.go('/login');
          },
        );
      default:
        return _HomeTab();
    }
  }
}

class _HomeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final categories = ['الكل', 'الكليات الطبية', 'الكليات الهندسية'];
    final items = ['طب بيطري', 'اسنان', 'صيدلة', 'تمريض'];

    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        const WaveHeader(title: 'الرئيسية', icon: Icons.home_outlined),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F2),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: const Row(
              children: [
                Icon(Icons.search, color: Color(0xFF9A9A9A), size: 28),
                SizedBox(width: 8),
                Text(
                  'بحث',
                  style: TextStyle(color: Color(0xFF9A9A9A), fontSize: 21),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 138,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemBuilder: (_, index) {
              return Container(
                width: 290,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  image: DecorationImage(
                    image: const AssetImage('assets/images/login.png'),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withValues(alpha: 0.18),
                      BlendMode.darken,
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (_, index) => const SizedBox(width: 14),
            itemCount: 3,
          ),
        ),
        const SizedBox(height: 14),
        const Center(
          child: Icon(Icons.stop_rounded, color: AppColors.brand, size: 14),
        ),
        const SizedBox(height: 6),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              SizedBox(
                height: 42,
                child: VerticalDivider(thickness: 2, color: Color(0xFF4A334E)),
              ),
              Text(
                'التصنيفات',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(categories.length, (index) {
              final selected = index == 0;
              return Column(
                children: [
                  Text(
                    categories[index],
                    style: TextStyle(
                      color: selected
                          ? const Color(0xFF35BCC8)
                          : const Color(0xFF525252),
                      fontSize: 21,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 44,
                    height: 3,
                    color: selected
                        ? const Color(0xFF35BCC8)
                        : Colors.transparent,
                  ),
                ],
              );
            }),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: GridView.builder(
            itemCount: items.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: .65,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemBuilder: (_, index) {
              return Column(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFF8F4B63),
                          width: 2,
                        ),
                      ),
                      child: CustomPaint(painter: _CrossPainter()),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(items[index], style: const TextStyle(fontSize: 15)),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _NotificationsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const WaveHeader(title: 'الإشعارات', icon: Icons.notifications_none),
        const SizedBox(height: 22),
        Center(
          child: Image.asset(
            'assets/images/login.png',
            width: 270,
            height: 270,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'الإشعارات',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 22, vertical: 8),
          child: Text(
            'أبقى على اطلاع بمواعيد الامتحان الوطني\nصدور النتائج، إضافة أسئلة، والكثير من\nالأخبار',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, height: 1.25),
          ),
        ),
      ],
    );
  }
}

class _ImportantQuestionsTab extends StatelessWidget {
  const _ImportantQuestionsTab();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        WaveHeader(title: 'الأسئلة المهمة', icon: Icons.star_border),
        Expanded(
          child: Center(
            child: Text('Important Questions', style: TextStyle(fontSize: 24)),
          ),
        ),
      ],
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab({
    required this.username,
    required this.onOpenInfo,
    required this.onLogout,
  });

  final String username;
  final VoidCallback onOpenInfo;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const WaveHeader(title: 'الملف الشخصي', icon: Icons.person_outline),
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 55,
          backgroundColor: Color(0xFF3FC0E2),
          child: Icon(Icons.person, color: Colors.white, size: 72),
        ),
        const SizedBox(height: 8),
        Text(
          username,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 26),
        _ProfileMenuItem(
          icon: Icons.edit_outlined,
          label: 'المعلومات الشخصية',
          onTap: onOpenInfo,
        ),
        _ProfileMenuItem(
          icon: Icons.send_outlined,
          label: 'ارسل شكاوي',
          color: const Color(0xFF3CC7D7),
          onTap: () {},
        ),
        _ProfileMenuItem(
          icon: Icons.error_outline,
          label: 'عن التطبيق',
          onTap: () {},
        ),
        const SizedBox(height: 28),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ElevatedButton(
            onPressed: onLogout,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.brand,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
              elevation: 3,
            ),
            child: const Text(
              'تسجيل خروج',
              style: TextStyle(color: Colors.white, fontSize: 28),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = Colors.black,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            SizedBox(
              height: 42,
              child: VerticalDivider(thickness: 2, color: color),
            ),
            const Spacer(),
            Text(
              label,
              style: TextStyle(
                fontSize: 26,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 14),
            Icon(icon, color: color, size: 32),
          ],
        ),
      ),
    );
  }
}

class _CrossPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8F4B63)
      ..strokeWidth = 2;
    canvas.drawLine(const Offset(0, 0), Offset(size.width, size.height), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
