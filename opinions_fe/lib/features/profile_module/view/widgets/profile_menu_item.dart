import "package:flutter/material.dart";
import "package:go_router/go_router.dart";
import "package:opinions/features/profile_module/models/profile_menu_item_model.dart";
import "package:opinions/router/routes.dart";

class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({super.key, required this.item});

  final ProfileMenuItemModel item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(item.navigationRoute == AppRoutes.loginScreen){
          context.go(item.navigationRoute);
        }
        context.push(item.navigationRoute);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 25
          ),
          decoration: BoxDecoration(
            color: Colors.black26
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(item.icon, size: 25),
              Text(item.text, style: TextStyle(fontSize: 22)),
            ],
          ),
        ),
      ),
    );
  }
}
