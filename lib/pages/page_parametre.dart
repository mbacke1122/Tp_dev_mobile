import 'package:flutter/material.dart';

class PageParametre extends StatelessWidget {
  const PageParametre({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(width: 280, child: _GmailSidebar()),
      appBar: AppBar(
        title: const Text('Paramètres'),
        elevation: 0,
      ),
      body: const Center(
        child: Text('Bienvenue sur la page de paramètres'),
      ),
    );
  }
}

class _GmailSidebar extends StatelessWidget {
  const _GmailSidebar();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFF1F2028),
      child: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(30, 18, 20, 18),
              child: Row(
                children: [
                  Text(
                    'Gmail',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: Color(0xFF393B44), height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 10),
                children: [
                  _NavigationItem(
                    icon: Icons.all_inbox,
                    label: 'Toutes les boîtes',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.inbox,
                    label: 'Principale',
                    selected: true,
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.local_offer_outlined,
                    label: 'Promotions',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.people_outline,
                    label: 'Réseaux sociaux',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.info_outline,
                    label: 'Notifications',
                    onTap: () => Navigator.pop(context),
                  ),
                  const _SectionLabel(label: 'Tous les libellés'),
                  _NavigationItem(
                    icon: Icons.star_outline,
                    label: 'Messages suivis',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.access_time,
                    label: 'En attente',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.label_important_outline,
                    label: 'Important',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.shopping_bag_outlined,
                    label: 'Achats',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.send_outlined,
                    label: 'Envoyés',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.schedule,
                    label: 'Planifié',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.outbox_outlined,
                    label: 'Boîte d\'envoi',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.description_outlined,
                    label: 'Brouillons',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.mail_outline,
                    label: 'Tous les messages',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.report_gmailerrorred_outlined,
                    label: 'Spam',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.delete_outline,
                    label: 'Corbeille',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.subscriptions_outlined,
                    label: 'Gérer les abonnements',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.add,
                    label: 'Créer un libellé',
                    onTap: () => Navigator.pop(context),
                  ),
                  const _SectionLabel(label: 'Applications Google'),
                  _NavigationItem(
                    icon: Icons.calendar_today_outlined,
                    label: 'Agenda',
                    onTap: () => Navigator.pop(context),
                  ),
                  _NavigationItem(
                    icon: Icons.contacts_outlined,
                    label: 'Contacts',
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(color: Color(0xFF393B44), height: 1),
            _NavigationItem(
              icon: Icons.settings_outlined,
              label: 'Paramètres',
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF9FB0CD),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      child: Material(
        color: selected ? const Color(0xFF40495D) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 21,
                  color: selected
                      ? const Color(0xFF9FBEFF)
                      : const Color(0xFFC5D1E6),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : const Color(0xFFD5DEEF),
                      fontSize: 15,
                      fontWeight:
                          selected ? FontWeight.w600 : FontWeight.normal,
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

}