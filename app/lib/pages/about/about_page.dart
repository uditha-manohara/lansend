import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lansend_app/config/brand.dart';
import 'package:lansend_app/gen/strings.g.dart';
import 'package:lansend_app/pages/about/legal_notices_page.dart';
import 'package:lansend_app/provider/version_provider.dart';
import 'package:lansend_app/widget/custom_basic_appbar.dart';
import 'package:lansend_app/widget/lansend_logo.dart';
import 'package:lansend_app/widget/lansend_ui.dart';
import 'package:lansend_app/widget/responsive_list_view.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: basicLANSendAppbar(t.aboutPage.title),
      body: ResponsiveListView(
        maxWidth: 760,
        padding: const EdgeInsets.fromLTRB(18, 28, 18, 48),
        children: [
          const LANSendLogo(withText: true, size: 104),
          const SizedBox(height: 26),
          LANSendPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Made for nearby sharing', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                const Text(LANSendBrand.shortDescription),
                const SizedBox(height: 22),
                _AboutDetail(
                  label: 'Developed by',
                  value: LANSendBrand.developerName,
                  onTap: () async => launchUrl(
                    Uri.parse(LANSendBrand.developerPortfolioUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
                const _AboutDetail(label: 'Published by', value: LANSendBrand.publisherName),
                _AboutDetail(
                  label: 'Version',
                  value: context.watch(versionProvider).maybeWhen(data: (version) => version, orElse: () => 'Loading…'),
                ),
                _AboutDetail(label: 'Platform', value: defaultTargetPlatform.name),
              ],
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () async => launchUrl(
              Uri.parse(LANSendBrand.developerPortfolioUrl),
              mode: LaunchMode.externalApplication,
            ),
            icon: const Icon(Icons.language_rounded),
            label: const Text('Uditha Manohara Prasad · Portfolio'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async => context.push(() => const LegalNoticesPage()),
            icon: const Icon(Icons.article_outlined),
            label: const Text('Legal & open-source notices'),
          ),
          const SizedBox(height: 18),
          const Text(LANSendBrand.copyrightNotice, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _AboutDetail extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _AboutDetail({required this.label, required this.value, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 112, child: Text(label, style: Theme.of(context).textTheme.bodySmall)),
          Expanded(
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Text(
                  value,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: onTap == null ? null : Theme.of(context).colorScheme.primary,
                    decoration: onTap == null ? null : TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
