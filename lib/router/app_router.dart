// router/app_router.dart

import 'package:go_router/go_router.dart';
import '../views/home_view.dart';
import '../views/about_view.dart';
import '../views/projects_view.dart';
import '../views/contact_view.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, _) => const HomeView()),
    GoRoute(path: '/about', builder: (context, _) => const AboutView()),
    GoRoute(path: '/projects', builder: (context, _) => const ProjectsView()),
    GoRoute(path: '/contact', builder: (context, _) => const ContactView()),
  ],
);