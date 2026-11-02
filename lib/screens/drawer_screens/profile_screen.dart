import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:userapp/components/custom_list_tile_profile.dart';
import 'package:userapp/models/dimensions.dart';
import 'package:userapp/providers/client_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customClientProvider = ref.read(clientProvider.notifier);

    List<Widget> listInfo = [
      CustomListTileProfile(
        title: "Mobile Number",
        choseIcon: Icon(Icons.phone_android_rounded),
        trailingText: customClientProvider.getPhone(),
      ),
      CustomListTileProfile(
        title: "Nationality",
        choseIcon: Icon(Icons.numbers),
        trailingText: customClientProvider.getNationalityCountryID().toString(),
      ),
      CustomListTileProfile(
        title: "National Number",
        choseIcon: Icon(Icons.public),
        trailingText: customClientProvider.getNationalNo(),
      ),
      CustomListTileProfile(
        title: 'Client ID',
        choseIcon: Icon(Icons.person),
        trailingText: "ID: " + customClientProvider.getClientID().toString(),
      ),
      CustomListTileProfile(
        title: 'Gendor',
        choseIcon: Icon(Icons.man_4_outlined),
        trailingText: customClientProvider.getGendor() == 0 ? "Male" : "Female",
      ),
      CustomListTileProfile(
        title: 'Date of Birth',
        choseIcon: Icon(Icons.date_range_outlined),
        trailingText: customClientProvider.getDateOfBirth(),
      ),
      CustomListTileProfile(
        title: 'Address',
        choseIcon: Icon(Icons.location_on),
        trailingText: customClientProvider.getAddress(),
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(8),
          child: Column(
            /*  crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center, */
            children: [
              // image
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSecondary,
                    borderRadius: BorderRadius.circular(70),
                  ),

                  child: Image.asset(
                    'assets/agreement.png',
                    width: 150,
                    height: 150,
                  ),
                ),
              ),
              // name
              Container(
                child: Text(
                  '${customClientProvider.getName()} ${customClientProvider.getLastName()}',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,

                    //color: Colors.red,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              // email
              Container(
                child: Text(
                  customClientProvider.getEmail(),
                  style: TextStyle(fontSize: 15),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 25),

              // List of information
              Flexible(
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(width: 2, color: Colors.grey),
                  ),
                  child: size(context).width < 600
                      ? ListView(shrinkWrap: true, children: listInfo)
                      : GridView(
                          shrinkWrap: true,
                          primary: false,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 5,
                                childAspectRatio: 6,
                              ),
                          children: listInfo,
                        ),
                ),
              ),

              // Account Created at
              Container(
                padding: EdgeInsets.only(top: 20),
                child: Text(
                  "Created at: ${customClientProvider.getDateCreated()}",
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
