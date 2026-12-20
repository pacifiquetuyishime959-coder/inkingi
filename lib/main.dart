import 'package:flutter/material.dart';
import 'data/inkingi_data.dart';

void main() {
  runApp(const InkingiApp());
}

class InkingiReport {
  final String category;
  final String location;
  final String description;

  const InkingiReport({
    required this.category,
    required this.location,
    required this.description,
  });
}

class InkingiApp extends StatefulWidget {
  const InkingiApp({super.key});

  @override
  State<InkingiApp> createState() => _InkingiAppState();
}

class _InkingiAppState extends State<InkingiApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<InkingiCampaign> _campaigns = initialInkingiCampaigns
      .map((c) => InkingiCampaign(
            id: c.id,
            titleFr: c.titleFr,
            titleRn: c.titleRn,
            location: c.location,
            date: c.date,
            organizer: c.organizer,
            volunteers: c.volunteers,
            joined: c.joined,
          ))
      .toList();
  final List<InkingiReport> _reports = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inkingi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          primary: const Color(0xFF1B5E20),
          secondary: const Color(0xFF0277BD),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF2F7F3),
      ),
      home: !_entered
          ? InkingiWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : InkingiMainShell(
              isKirundi: _isKirundi,
              campaigns: _campaigns,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onToggleJoin: (i) {
                setState(() {
                  final c = _campaigns[i];
                  c.joined = !c.joined;
                  c.volunteers += c.joined ? 1 : -1;
                });
              },
              onAddReport: (category, location, description) {
                setState(() {
                  _reports.insert(
                    0,
                    InkingiReport(
                      category: category,
                      location: location,
                      description: description,
                    ),
                  );
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class InkingiWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const InkingiWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF00695C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'INKINGI',
                    style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Gukingira ibidukikije uno musi, kuzigama ubuzima n’kazoza kacu ejo. »'
                        : '« Protéger notre environnement aujourd’hui, préserver nos vies et notre avenir demain. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Menyesha ivyago vy’ibidukikije, itabe ibikorwa vyo gutera ibiti n’ugukura amaplastiki.'
                        : 'Signalez les risques environnementaux, rejoignez les campagnes de reboisement et apprenez à protéger notre climat.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.eco),
                label: Text(
                  rn ? 'TANGURA INKINGI' : 'COMMENCER',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InkingiMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<InkingiCampaign> campaigns;
  final List<InkingiReport> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onToggleJoin;
  final void Function(String category, String location, String description) onAddReport;
  final VoidCallback onBackHome;

  const InkingiMainShell({
    super.key,
    required this.isKirundi,
    required this.campaigns,
    required this.reports,
    required this.onLanguageChanged,
    required this.onToggleJoin,
    required this.onAddReport,
    required this.onBackHome,
  });

  @override
  State<InkingiMainShell> createState() => _InkingiMainShellState();
}

class _InkingiMainShellState extends State<InkingiMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      InkingiReportScreen(
        isKirundi: rn,
        onAddReport: widget.onAddReport,
      ),
      InkingiCampaignsScreen(
        isKirundi: rn,
        campaigns: widget.campaigns,
        onToggleJoin: widget.onToggleJoin,
      ),
      InkingiAcademyScreen(isKirundi: rn),
      InkingiImpactScreen(
        isKirundi: rn,
        campaigns: widget.campaigns,
        reports: widget.reports,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('Inkingi', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF1B5E20), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.warning_amber_outlined),
            selectedIcon: const Icon(Icons.warning_amber),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups_outlined),
            selectedIcon: const Icon(Icons.groups),
            label: rn ? 'Ibikorwa' : 'Campagnes',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Inyigisho' : 'Académie',
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights),
            label: rn ? 'Suivi' : 'Impact',
          ),
        ],
      ),
    );
  }
}

class InkingiReportScreen extends StatefulWidget {
  final bool isKirundi;
  final void Function(String category, String location, String description) onAddReport;

  const InkingiReportScreen({
    super.key,
    required this.isKirundi,
    required this.onAddReport,
  });

  @override
  State<InkingiReportScreen> createState() => _InkingiReportScreenState();
}

class _InkingiReportScreenState extends State<InkingiReportScreen> {
  int _selectedIdx = 0;
  final _locCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _locCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final cat = inkingiCategories[_selectedIdx];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'MENYESHA IKIZA C’IBIDUKIKIJE' : 'SIGNALER UN DANGER ENVIRONNEMENTAL',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF1B5E20)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<int>(
          value: _selectedIdx,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: List.generate(
            inkingiCategories.length,
            (i) => DropdownMenuItem(
              value: i,
              child: Text('${inkingiCategories[i].icon} ${rn ? inkingiCategories[i].labelRn : inkingiCategories[i].labelFr}'),
            ),
          ),
          onChanged: (v) {
            if (v != null) setState(() => _selectedIdx = v);
          },
        ),
        const SizedBox(height: 10),
        Card(
          color: const Color(0xFFFFF8E1),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn ? cat.safetyTipRn : cat.safetyTipFr,
              style: const TextStyle(fontSize: 12.5, color: Color(0xFFE65100), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _locCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Aho biri (Komine / Umusozi)' : 'Localisation (Commune / Quartier)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _descCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Sigura ivyo wabonye' : 'Description de la situation',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 14),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1B5E20),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'BIKA RAPORO (HORS-LIGNE)' : 'ENREGISTRER LE SIGNALEMENT'),
          onPressed: () {
            final loc = _locCtrl.text.trim();
            final desc = _descCtrl.text.trim();
            if (desc.isEmpty) return;
            widget.onAddReport(
              rn ? cat.labelRn : cat.labelFr,
              loc.isEmpty ? (rn ? 'Ntitwamenyekanye' : 'Non précisée') : loc,
              desc,
            );
            _locCtrl.clear();
            _descCtrl.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  rn
                      ? 'Raporo yabitswe (irindiriye interineti).'
                      : 'Signalement enregistré localement (en attente de connexion).',
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class InkingiCampaignsScreen extends StatelessWidget {
  final bool isKirundi;
  final List<InkingiCampaign> campaigns;
  final ValueChanged<int> onToggleJoin;

  const InkingiCampaignsScreen({
    super.key,
    required this.isKirundi,
    required this.campaigns,
    required this.onToggleJoin,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: campaigns.length,
      itemBuilder: (context, i) {
        final c = campaigns[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? c.titleRn : c.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                const SizedBox(height: 4),
                Text('📍 ${c.location} · ${c.date}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                Text(c.organizer, style: const TextStyle(fontSize: 12, color: Colors.black45)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text('${c.volunteers} ${rn ? 'abitavye' : 'volontaires'}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: c.joined ? Colors.grey.shade700 : const Color(0xFF1B5E20),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => onToggleJoin(i),
                      child: Text(c.joined ? (rn ? 'Uraryitabiriye ✓' : 'Inscrit ✓') : (rn ? 'Kwitaba' : 'Participer')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class InkingiAcademyScreen extends StatelessWidget {
  final bool isKirundi;
  const InkingiAcademyScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: inkingiLessons.length,
      itemBuilder: (context, i) {
        final l = inkingiLessons[i];
        final pts = rn ? l.pointsRn : l.pointsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(l.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? l.titleRn : l.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: pts
                      .map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class InkingiImpactScreen extends StatelessWidget {
  final bool isKirundi;
  final List<InkingiCampaign> campaigns;
  final List<InkingiReport> reports;

  const InkingiImpactScreen({
    super.key,
    required this.isKirundi,
    required this.campaigns,
    required this.reports,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final joinedCount = campaigns.where((c) => c.joined).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE8F5E9),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'IBIHARURO VYANJE (DEMO)' : 'MON IMPACT (DÉMO)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                const SizedBox(height: 6),
                Text('${reports.length} ${rn ? 'raporo zabitswe' : 'signalement(s) enregistré(s)'}'),
                Text('$joinedCount ${rn ? 'ibikorwa witavye' : 'campagne(s) rejointe(s)'}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (reports.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                rn ? 'Nta raporo irabikwa.' : 'Aucun signalement enregistré pour le moment.',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          )
        else
          ...reports.map((r) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.report_problem, color: Color(0xFF1B5E20)),
                  title: Text(r.category, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text('📍 ${r.location}\n${r.description}'),
                  isThreeLine: true,
                ),
              )),
      ],
    );
  }
}
