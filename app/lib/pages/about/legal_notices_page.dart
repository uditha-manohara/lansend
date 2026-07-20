import 'package:flutter/material.dart';
import 'package:lansend_app/config/brand.dart';
import 'package:lansend_app/widget/custom_basic_appbar.dart';
import 'package:lansend_app/widget/lansend_ui.dart';
import 'package:lansend_app/widget/responsive_list_view.dart';
import 'package:routerino/routerino.dart';
import 'package:url_launcher/url_launcher.dart';

class LegalNoticesPage extends StatelessWidget {
  const LegalNoticesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: basicLANSendAppbar('Legal notices'),
      body: ResponsiveListView(
        maxWidth: 760,
        padding: const EdgeInsets.fromLTRB(18, 24, 18, 50),
        children: [
          Text('LANSend', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          const Text(LANSendBrand.copyrightNotice),
          const SizedBox(height: 20),
          const LANSendPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Open-source acknowledgement', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                SizedBox(height: 10),
                Text(LANSendBrand.acknowledgement),
              ],
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () async => launchUrl(Uri.parse(LANSendBrand.apacheLicenseUrl), mode: LaunchMode.externalApplication),
            icon: const Icon(Icons.description_outlined),
            label: const Text('Apache License 2.0'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async => context.push(() => const LicensePage()),
            icon: const Icon(Icons.inventory_2_outlined),
            label: const Text('Third-party licenses'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () async => launchUrl(
              Uri.parse('https://github.com/localsend/localsend'),
              mode: LaunchMode.externalApplication,
            ),
            child: const Text('Original LocalSend source'),
          ),
        ],
      ),
    );
  }
}
