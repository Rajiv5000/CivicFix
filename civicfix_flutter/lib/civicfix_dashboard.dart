import 'package:material_ui/material_ui.dart';
import 'package:civicfix_client/civicfix_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

const navy = Color(0xFF142B4A);
const blue = Color(0xFF246BCE);
const background = Color(0xFFF3F6FB);

class CivicFixDashboard extends StatefulWidget {
  const CivicFixDashboard({super.key, required this.client});

  final Client client;

  @override
  State<CivicFixDashboard> createState() => _CivicFixDashboardState();
}

class _CivicFixDashboardState extends State<CivicFixDashboard> {
  bool _isSignedIn = false;
  final _formKey = GlobalKey<FormState>();
  final _adminApplicationFormKey = GlobalKey<FormState>();

  final _applicationName = TextEditingController();
  final _applicationEmail = TextEditingController();
  final _applicationPhone = TextEditingController();
  final _applicationReason = TextEditingController();

  bool _applicationBusy = false;
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _location = TextEditingController();
  final _reporter = TextEditingController(text: 'Hackathon Demo User');

  bool _busy = false;
  String? _error;
  List<PublicComplaint> _complaints = [];
  Map<String, int> _stats = {};

  @override
  void initState() {
    super.initState();

    widget.client.auth.authInfoListenable.addListener(_updateAuthState);

    _updateAuthState();
    _refresh();
  }

  void _updateAuthState() {
    if (!mounted) return;

    final authenticated = widget.client.auth.isAuthenticated;

    debugPrint('========== AUTH DEBUG ==========');
    debugPrint('Is authenticated: $authenticated');
    debugPrint('Dashboard state before: $_isSignedIn');
    debugPrint('================================');

    setState(() {
      _isSignedIn = authenticated;
    });
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _location.dispose();
    _reporter.dispose();

    _applicationName.dispose();
    _applicationEmail.dispose();
    _applicationPhone.dispose();
    _applicationReason.dispose();

    widget.client.auth.authInfoListenable.removeListener(_updateAuthState);
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final results = await Future.wait([
        widget.client.complaint.listComplaints(),
        widget.client.complaint.dashboardStats(),
      ]);

      if (!mounted) return;

      setState(() {
        _complaints = results[0] as List<PublicComplaint>;
        _stats = results[1] as Map<String, int>;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Could not load server data: $e');
    }
  }

  Future<void> _submitAdminApplication() async {
    if (!_adminApplicationFormKey.currentState!.validate()) return;

    setState(() {
      _applicationBusy = true;
    });

    try {
      final submitted = await widget.client.adminApplication.submitApplication(
        fullName: _applicationName.text.trim(),
        email: _applicationEmail.text.trim(),
        phone: _applicationPhone.text.trim().isEmpty
            ? null
            : _applicationPhone.text.trim(),
        reason: _applicationReason.text.trim(),
      );

      if (!submitted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'You already have a pending application with this email.',
              ),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      _applicationName.clear();
      _applicationEmail.clear();
      _applicationPhone.clear();
      _applicationReason.clear();
      _adminApplicationFormKey.currentState?.reset();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Application received! It is now pending review.',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not submit application: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _applicationBusy = false;
        });
      }
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await widget.client.complaint.createComplaint(
        title: _title.text,
        description: _description.text,
        location: _location.text,
        reporterName: _reporter.text,
      );

      _title.clear();
      _description.clear();
      _location.clear();

      await _refresh();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Complaint submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } on DuplicateComplaintException catch (e) {
      if (mounted) {
        setState(() => _error = e.message);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Could not submit complaint: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _changeStatus(
    PublicComplaint complaint,
    String status,
  ) async {
    try {
      await widget.client.complaint.updateStatus(
        complaintId: complaint.complaintId,
        status: status,
      );
      await _refresh();
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refresh,
                child: ListView(
                  padding: const EdgeInsets.all(22),
                  children: [
                    _welcome(),
                    const SizedBox(height: 22),
                    _statistics(),
                    const SizedBox(height: 24),
                    _isSignedIn ? _submissionForm() : _signInPrompt(),
                    if (_error != null) ...[
                      const SizedBox(height: 14),
                      _errorBanner(),
                    ],
                    const SizedBox(height: 28),
                    _complaintHeading(),
                    const SizedBox(height: 12),
                    if (_complaints.isEmpty) _emptyState(),
                    ..._complaints.map(_complaintCard),
                    const SizedBox(height: 32),
                    _adminApplicationForm(),
                    const SizedBox(height: 24),
                    _footer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    Future<void> logout() async {
      try {
        await widget.client.auth.signOutDevice();

        if (!mounted) return;

        _updateAuthState();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('You have been signed out successfully.'),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Logout failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    return Container(
      color: navy,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 19,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.location_city_rounded,
              color: Colors.white,
              size: 27,
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CivicFix AI',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Smarter communities. Better cities.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: _refresh,
            tooltip: 'Refresh dashboard',
            icon: const Icon(
              Icons.refresh_rounded,
              color: Colors.white,
            ),
          ),

          if (_isSignedIn)
            IconButton(
              onPressed: logout,
              tooltip: 'Logout',
              icon: const Icon(
                Icons.logout_rounded,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }

  Widget _welcome() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Community Dashboard',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Report local issues, track progress, and help improve your community.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.blueGrey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _statistics() {
    final items = [
      _StatData('Total', _stats['total'] ?? 0, Icons.assignment_outlined, blue),
      _StatData(
        'Open',
        _stats['open'] ?? 0,
        Icons.inbox_outlined,
        Colors.orange,
      ),
      _StatData(
        'In Progress',
        _stats['inProgress'] ?? 0,
        Icons.autorenew_rounded,
        Colors.indigo,
      ),
      _StatData(
        'Resolved',
        _stats['resolved'] ?? 0,
        Icons.check_circle_outline,
        Colors.green,
      ),
      _StatData(
        'High Priority',
        _stats['highPriority'] ?? 0,
        Icons.priority_high_rounded,
        Colors.red,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth < 600
            ? (constraints.maxWidth - 12) / 2
            : constraints.maxWidth < 1000
            ? (constraints.maxWidth - 24) / 3
            : (constraints.maxWidth - 48) / 5;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: items
              .map(
                (item) => SizedBox(
                  width: width,
                  child: _statCard(item),
                ),
              )
              .toList(),
        );
      },
    );
  }

  Widget _statCard(_StatData item) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Colors.blueGrey.shade50),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(item.icon, color: item.color, size: 24),
            const SizedBox(height: 12),
            Text(
              '${item.value}',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: item.color,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              item.label,
              style: TextStyle(
                color: Colors.blueGrey.shade600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _signInPrompt() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: BorderSide(color: Colors.blueGrey.shade50),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Want to report an issue?',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Sign in with your email to submit a community complaint. '
              'You can browse all complaints without signing in.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.blueGrey.shade600,
              ),
            ),
            const SizedBox(height: 16),
            SignInWidget(
              client: widget.client,
              onAuthenticated: () {
                debugPrint('SIGN IN CALLBACK TRIGGERED');
                _updateAuthState();
              },
              onError: (error) {
                if (mounted) {
                  setState(() {
                    _error = 'Sign-in failed: $error';
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _submissionForm() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: BorderSide(color: Colors.blueGrey.shade50),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.add_circle_outline, color: blue),
                  SizedBox(width: 9),
                  Text(
                    'Report a Community Issue',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              Text(
                'Submit an issue for automatic category and priority assessment.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.blueGrey.shade600,
                ),
              ),
              const SizedBox(height: 20),
              _field(
                _title,
                'Issue title',
                min: 5,
                max: 100,
                icon: Icons.title_rounded,
              ),
              _field(
                _description,
                'Describe the issue',
                min: 15,
                max: 1500,
                lines: 3,
                icon: Icons.description_outlined,
              ),
              _field(
                _location,
                'Location',
                min: 1,
                max: 160,
                icon: Icons.place_outlined,
              ),
              _field(
                _reporter,
                'Your name',
                min: 1,
                max: 60,
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 5),
              SizedBox(
                width: double.infinity,
                height: 49,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                  onPressed: _busy ? null : _submit,
                  icon: _busy
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.send_rounded),
                  label: Text(
                    _busy ? 'Submitting...' : 'Submit Complaint',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    required int min,
    required int max,
    int lines = 1,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        maxLength: max,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20),
          alignLabelWithHint: lines > 1,
          counterText: '',
          filled: true,
          fillColor: const Color(0xFFF8FAFD),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: BorderSide(color: Colors.blueGrey.shade100),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: BorderSide(color: Colors.blueGrey.shade100),
          ),
        ),
        validator: (value) {
          final text = value?.trim() ?? '';
          if (text.length < min) {
            return 'Please enter at least $min characters.';
          }
          if (text.length > max) return 'Maximum $max characters.';
          return null;
        },
      ),
    );
  }

  Widget _errorBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: Colors.red.shade700),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _error!,
              style: TextStyle(color: Colors.red.shade800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _complaintHeading() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Recent Complaints',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
        ),
        Text(
          '${_complaints.length} reports',
          style: TextStyle(
            color: Colors.blueGrey.shade600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 42,
              color: Colors.blueGrey.shade300,
            ),
            const SizedBox(height: 10),
            const Text(
              'No complaints yet',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              'Your community reports will appear here.',
              style: TextStyle(color: Colors.blueGrey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _complaintCard(PublicComplaint complaint) {
    final priorityColor = switch (complaint.priority) {
      'High' => Colors.red,
      'Medium' => Colors.orange,
      _ => Colors.green,
    };

    final statusColor = switch (complaint.status) {
      'Resolved' => Colors.green,
      'In Progress' => Colors.indigo,
      _ => Colors.orange,
    };

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.blueGrey.shade50),
      ),
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    complaint.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: navy,
                    ),
                  ),
                ),
                _tag(complaint.priority, priorityColor),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Icons.category_outlined,
                  size: 16,
                  color: Colors.blueGrey.shade500,
                ),
                const SizedBox(width: 5),
                Text(
                  complaint.category,
                  style: TextStyle(color: Colors.blueGrey.shade700),
                ),
                const SizedBox(width: 14),
                Icon(
                  Icons.place_outlined,
                  size: 16,
                  color: Colors.blueGrey.shade500,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    complaint.location,
                    style: TextStyle(color: Colors.blueGrey.shade700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              complaint.description,
              style: TextStyle(
                color: Colors.blueGrey.shade700,
                height: 1.45,
              ),
            ),
            const Divider(height: 24),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _tag(complaint.status, statusColor),
                PopupMenuButton<String>(
                  tooltip: 'Change complaint status',
                  onSelected: (value) => _changeStatus(complaint, value),
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: 'Open',
                      child: Text('Open'),
                    ),
                    PopupMenuItem(
                      value: 'In Progress',
                      child: Text('In Progress'),
                    ),
                    PopupMenuItem(
                      value: 'Resolved',
                      child: Text('Resolved'),
                    ),
                  ],
                  child: OutlinedButton.icon(
                    onPressed: null,
                    icon: const Icon(Icons.edit_outlined, size: 16),
                    label: const Text('Update status'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _adminApplicationForm() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: BorderSide(color: Colors.blueGrey.shade50),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _adminApplicationFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.admin_panel_settings_outlined, color: blue),
                  SizedBox(width: 9),
                  Text(
                    'Apply to Become an Admin',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Interested in helping manage community complaints? '
                'Submit an application for review.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.blueGrey.shade600,
                ),
              ),
              const SizedBox(height: 18),

              _field(
                _applicationName,
                'Full name',
                min: 2,
                max: 100,
                icon: Icons.person_outline,
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 13),
                child: TextFormField(
                  controller: _applicationEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email address',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final email = value?.trim() ?? '';
                    if (!RegExp(
                      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                    ).hasMatch(email)) {
                      return 'Please enter a valid email address.';
                    }
                    return null;
                  },
                ),
              ),

              _field(
                _applicationPhone,
                'Phone number (optional)',
                min: 0,
                max: 25,
                icon: Icons.phone_outlined,
              ),

              _field(
                _applicationReason,
                'Why do you want to become an admin?',
                min: 20,
                max: 1500,
                lines: 4,
                icon: Icons.description_outlined,
              ),

              SizedBox(
                width: double.infinity,
                height: 49,
                child: FilledButton.icon(
                  onPressed: _applicationBusy ? null : _submitAdminApplication,
                  icon: _applicationBusy
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.send_rounded),
                  label: Text(
                    _applicationBusy
                        ? 'Submitting...'
                        : 'Submit Admin Application',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _footer() {
    return Center(
      child: Text(
        'CivicFix AI • Building better communities together',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.blueGrey.shade400,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _StatData {
  const _StatData(this.label, this.value, this.icon, this.color);

  final String label;
  final int value;
  final IconData icon;
  final Color color;
}
