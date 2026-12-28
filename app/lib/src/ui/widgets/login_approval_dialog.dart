import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../app/responsive.dart';

typedef LoginDecision = ({bool approve, bool rememberPassword});

Future<LoginDecision?> showLoginApprovalDialog(
  BuildContext context, {
  required String title,
  required List<Widget> details,
  required String rejectLabel,
  required String approveLabel,
}) {
  // Preserve the previous Persistent default for each new sign-in request.
  var rememberPassword = true;
  return showDialog<LoginDecision>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        void respond(bool approve) => Navigator.pop(ctx, (
          approve: approve,
          rememberPassword: rememberPassword,
        ));

        return AlertDialog(
          scrollable: true,
          title: Text(title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...details,
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
                value: rememberPassword,
                onChanged: (v) => setState(() => rememberPassword = v ?? false),
                title: Text(
                  AppLocalizations.of(ctx).approveRememberPassword,
                  style: TextStyle(fontSize: ctx.r(13)),
                ),
              ),
            ],
          ),
          actions: [
            OutlinedButton(
              onPressed: () => respond(false),
              child: Text(rejectLabel),
            ),
            FilledButton(
              onPressed: () => respond(true),
              child: Text(approveLabel),
            ),
          ],
        );
      },
    ),
  );
}
