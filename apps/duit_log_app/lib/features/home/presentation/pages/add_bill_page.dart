import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AddBillPage extends StatefulWidget {
  const AddBillPage({super.key});

  @override
  State<AddBillPage> createState() => _AddBillPageState();
}

class _AddBillPageState extends State<AddBillPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();
  late DateTime _dueDate = DateTime.now().add(const Duration(days: 7));
  String _category = 'Internet & Mobile';
  String _frequency = 'Monthly';
  bool _paymentReminder = true;
  bool _autoDebit = false;

  static const _categories = [
    _BillCategory('Transportation', Icons.directions_car_rounded),
    _BillCategory('Housing', Icons.home_rounded),
    _BillCategory('Utilities', Icons.bolt_rounded),
    _BillCategory('Education', Icons.school_rounded),
    _BillCategory('Internet & Mobile', Icons.wifi_rounded),
    _BillCategory('Other', Icons.category_rounded),
  ];
  static const _frequencies = ['One-time', 'Weekly', 'Monthly', 'Yearly'];

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDueDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final selected = await showDatePicker(
      context: context,
      initialDate: _dueDate.isBefore(today) ? today : _dueDate,
      firstDate: today,
      lastDate: DateTime(today.year + 10),
    );
    if (selected != null) setState(() => _dueDate = selected);
  }

  void _saveBill() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Bill details are ready to save.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dateLabel = MaterialLocalizations.of(context)
        .formatMediumDate(_dueDate);

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(
          'Add Bill',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            _FormCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FieldLabel('Bill name', theme: theme),
                  TextFormField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      hintText: 'e.g. Internet & Mobile, Car Loan',
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Enter a bill name'
                        : null,
                  ),
                  const SizedBox(height: 20),
                  _FieldLabel('Amount', theme: theme),
                  TextFormField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      prefixText: 'RM ',
                      prefixStyle: theme.textTheme.titleMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                      hintText: '0.00',
                    ),
                    validator: (value) {
                      final amount = double.tryParse((value ?? '').trim());
                      if (amount == null || amount <= 0)
                        return 'Enter an amount greater than RM0.00';
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _FormCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: _FieldLabel('Category', theme: theme)),
                      Text(
                        'Select one',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 9,
                    children: _categories.map((category) {
                      final selected = _category == category.name;
                      return _CategoryChip(
                        category: category,
                        selected: selected,
                        onTap: () => setState(() => _category = category.name),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _FormCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FieldLabel('Due date', theme: theme),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: _selectDueDate,
                    borderRadius: BorderRadius.circular(14),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.calendar_today_rounded),
                      ),
                      child: Text(dateLabel, style: theme.textTheme.bodyMedium),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _FieldLabel('Recurring frequency', theme: theme),
                  const SizedBox(height: 10),
                  Row(
                    children: _frequencies.map((frequency) {
                      final selected = _frequency == frequency;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: frequency == _frequencies.last ? 0 : 7,
                          ),
                          child: _FrequencyButton(
                            label: frequency,
                            selected: selected,
                            onTap: () => setState(() => _frequency = frequency),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _FormCard(
              child: Column(
                children: [
                  _SettingRow(
                    icon: Icons.notifications_active_rounded,
                    iconBackground: colors.secondaryFixed,
                    iconColor: colors.onSecondaryFixedVariant,
                    title: 'Payment reminder',
                    subtitle: 'Notify 3 days before due date',
                    value: _paymentReminder,
                    onChanged: (value) =>
                        setState(() => _paymentReminder = value),
                  ),
                  Divider(
                    height: 26,
                    color: colors.outlineVariant.withValues(alpha: .35),
                  ),
                  _SettingRow(
                    icon: Icons.autorenew_rounded,
                    iconBackground: colors.primaryFixed,
                    iconColor: colors.onPrimaryFixedVariant,
                    title: 'Auto debit',
                    subtitle: 'Pay automatically from Sora Wallet',
                    value: _autoDebit,
                    onChanged: (value) => setState(() => _autoDebit = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _FormCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _FieldLabel('Notes', theme: theme),
                      const SizedBox(width: 6),
                      Text(
                        '(Optional)',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _notesController,
                    minLines: 3,
                    maxLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      hintText: 'Add account number, reference, or payment details...',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          decoration: BoxDecoration(
            color: colors.surface.withValues(alpha: .97),
            boxShadow: [
              BoxShadow(
                color: colors.primary.withValues(alpha: .08),
                blurRadius: 14,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: _saveBill,
              style: FilledButton.styleFrom(
                backgroundColor: colors.secondary,
                foregroundColor: colors.onSecondary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                'Save Bill',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BillCategory {
  const _BillCategory(this.name, this.icon);
  final String name;
  final IconData icon;
}

class _FormCard extends StatelessWidget {
  const _FormCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: .42)),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: .035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text, {required this.theme});
  final String text;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    ),
  );
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.category,
    required this.selected,
    required this.onTap,
  });
  final _BillCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: selected ? colors.secondaryFixed : colors.surfaceContainerLow,
      shape: StadiumBorder(
        side: BorderSide(
          color: selected
              ? colors.secondary
              : colors.outlineVariant.withValues(alpha: .65),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                category.icon,
                size: 17,
                color: selected
                    ? colors.onSecondaryFixedVariant
                    : colors.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              Text(
                category.name,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: selected
                      ? colors.onSecondaryFixedVariant
                      : colors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FrequencyButton extends StatelessWidget {
  const _FrequencyButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      height: 42,
      child: Material(
        color: selected ? colors.secondary : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: selected
                        ? colors.onSecondary
                        : colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });
  final IconData icon;
  final Color iconBackground, iconColor;
  final String title, subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: iconBackground,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: iconColor, size: 21),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: colors.onSecondary,
          activeTrackColor: colors.secondary,
        ),
      ],
    );
  }
}
