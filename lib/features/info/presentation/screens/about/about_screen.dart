import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';
import 'about_content_widget.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static final Uri _facebookUri =
      Uri.parse('https://www.facebook.com/waleed.elrefaiee');

  Future<void> _openFacebook() async {
    try {
      await launchUrl(_facebookUri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bg,
      body: SafeArea(
        child: BlocBuilder<SettingBloc, SettingState>(
          builder: (_, _) => AboutContentWidget(onOpenFacebook: _openFacebook),
        ),
      ),
    );
  }
}
