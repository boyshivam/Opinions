import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:opinions/features/create_module/route_extras/create_screen_extras.dart";
import "package:opinions/features/create_module/view/presentation/screens/create_post_screen.dart";
import "package:opinions/features/home%20screen/enums/bottom_navbar_enums.dart";
import "package:opinions/features/home%20screen/models/fetched_post_model.dart";
import "package:opinions/features/home%20screen/router_extra/post_screen_router_args.dart";
import "package:opinions/features/home%20screen/view/presentation/screen/home_screen.dart";
import "package:opinions/features/home%20screen/view/presentation/screen/post_screen.dart";
import "package:opinions/features/home%20screen/view/presentation/widgets/bottom_nav_bar.dart";
import "package:opinions/features/home%20screen/view_model/provider/navigation_visibility_provider.dart";
import "package:opinions/features/profile_module/view/presentation/screens/profile_dashboard.dart";
import "package:opinions/features/registration/view/presentation/screens/login_screen.dart";
import "package:opinions/features/registration/view/presentation/screens/sign_up_screen.dart";
import "package:opinions/router/routes.dart";

final appRouter = GoRouter(
  initialLocation: AppRoutes.loginScreen,
  routes: [
    // bottom navigation bar
    ShellRoute(
      builder: (context, state, child) {
        return Consumer(
          builder: (context, ref, _) {
            final scrollNotifierUi = ref.watch(navigationVisibilityProvider);

            return Scaffold(
              extendBody: true,
              body: child,
              bottomNavigationBar: AnimatedSize(
                duration: const Duration(milliseconds: 300),
                child: scrollNotifierUi
                    ? BottomNavBar(
                        changeTab: (tab) {
                          switch (tab) {
                            case BottomNavbarEnums.explore:
                              context.goNamed("homeScreen");
                            case BottomNavbarEnums.create:
                              context.goNamed("createScreen");
                            case BottomNavbarEnums.you:
                              context.goNamed("profileScreen");
                          }
                        },
                      )
                    : const SizedBox.shrink(),
              ),
            );
          },
        );
      },
      routes: [
        GoRoute(
          path: AppRoutes.homeScreen,
          name: "homeScreen",
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.createScreen,
          name: "createScreen",
          builder: (context, state) {
            final args = state.extra as CreateScreenExtras?;

            final argEditMode = args?.editMode ?? false;
            final argSharedPost = args?.sharedPost;

            return CreatePostScreen(
              editMode: argEditMode,
              sharedPost: argSharedPost,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.profileScreen,
          name: "profileScreen",
          builder: (context, state) => const ProfileDashboardScreen(),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.loginScreen,
      name: "loginScreen",
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.signUpScreen,
      name: "signUpScreen",
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: AppRoutes.postScreen,
      name: "postScreen",
      builder: (context, state) {
        final args = state.extra as PostScreenRouterArgs;

        final FetchedPostModel post = args.post;
        return PostScreen(post: post);
      },
    ),
  ],
);
