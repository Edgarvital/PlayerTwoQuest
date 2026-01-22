import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:player_2_quest/ui/pages/game_page.dart';
import 'package:player_2_quest/ui/pages/menu_page.dart';
import 'package:player_2_quest/ui/pages/proposal_page.dart';
import 'routes_constants.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteConstants.menuPath,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        name: RouteConstants.menuName,
        path: RouteConstants.menuPath,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MenuPage(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          );
        },
      ),

      // TELA 2: O JOGO (PERGUNTAS)
      GoRoute(
        name: RouteConstants.gameName,
        path: RouteConstants.gamePath,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const GamePage(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          );
        },
      ),

      // TELA 3: O PEDIDO (BOSS FINAL)
      GoRoute(
        name: RouteConstants.proposalName,
        path: RouteConstants.proposalPath,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const ProposalPage(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: CurveTween(curve: Curves.easeIn).animate(animation),
                child: child,
              );
            },
          );
        },
      ),
    ],

    errorBuilder: (context, state) => const Scaffold(
      body: Center(child: Text('404: Página não encontrada')),
    ),
  );
}