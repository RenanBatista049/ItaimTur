import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

/// Tela "Sobre o Aplicativo", com informações gerais do template.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre o Aplicativo')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: Icon(
              Icons.travel_explore_rounded,
              size: 72,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              AppConstants.appName,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              'Versão ${AppConstants.appVersion}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            AppConstants.appDescription,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 32),
          const _InfoTile(
            icon: Icons.code_rounded,
            title: 'Tecnologia',
            subtitle: 'Desenvolvido em Flutter, com Material Design 3.',
          ),
          const _InfoTile(
            icon: Icons.architecture_rounded,
            title: 'Arquitetura',
            subtitle: 'Organizado em camadas: core, models, services, screens e widgets.',
          ),
          const _InfoTile(
            icon: Icons.favorite_outline_rounded,
            title: 'Propósito',
            subtitle: 'Template profissional, pronto para ser expandido em um app real.',
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _InfoTile({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subtitle),
      ),
    );
  }
}
