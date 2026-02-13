import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:userapp/providers/client_provider.dart';
import 'package:userapp/services/client_api.dart';

import 'package:userapp/services/get_data_api.dart';

class MyApplicationScreen extends ConsumerStatefulWidget {
  const MyApplicationScreen({super.key});

  @override
  ConsumerState<MyApplicationScreen> createState() =>
      _MyApplicationScreenState();
}

class _MyApplicationScreenState extends ConsumerState<MyApplicationScreen> {
  final searchControlller = TextEditingController();
  int searchAppID = 0;

  final scrollController = ScrollController();

  @override
  void dispose() {
    searchControlller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dataAPI = DataApi();
    final clientInfo = ref.read(clientProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text("Application Status"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(10),

        ///------- The BEGINNIN -------
        child: Column(
          children: [
            //----------- Search Bar ----------
            TextFormField(
              controller: searchControlller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.search),
                hintText: "Search Application by ID",
              ),
              onChanged: (value) {
                if (value.isEmpty) {
                  searchAppID = 0;
                }
                searchAppID = int.parse(value);
                setState(() {});
              },
            ),
            SizedBox(height: 10),
            //----------- List of Watting Applications -----------------
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 2, color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade200,
              ),
              height: 200,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Wating Applications",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.surface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: FutureBuilder(
                      future: dataAPI.getWatingApplications(
                        clientInfo.client.clientID,
                      ),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text(
                              "There is an error in the server ${snapshot.error}",
                            ),
                          );
                        } else if (!snapshot.hasData ||
                            snapshot.data!.isEmpty) {
                          return Center(
                            child: Text(
                              "No Waiting Application",
                              style: TextStyle(color: Colors.red),
                            ),
                          );
                        }

                        final watingApplications = snapshot.data;
                        return ListView(
                          padding: EdgeInsets.zero,
                          children: [
                            ...watingApplications!.map((application) {
                              return Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Colors.grey,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: ListTile(
                                  title: Text(
                                    "Wating Application ID: ${application["WatingAppID"]}",
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Status: Wating for approval"),
                                      Text(
                                        "Submitted Date: ${application["SubmitDate"]}",
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            //---------------- list of applications return by listTile ------------------
            Expanded(
              child: FutureBuilder<List<dynamic>>(
                future: dataAPI.getAllApplication(clientInfo.client.clientID),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        "There is an error in the server ${snapshot.error}",
                      ),
                    );
                  } else if (!snapshot.hasData) {
                    return Center(child: Text("No Application"));
                  }

                  // if there is data and everything is good
                  final applications = snapshot.data;
                  return ListView(
                    shrinkWrap: true,
                    primary: false,
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    children: [
                      ...applications!
                          .where(
                            (element) => searchAppID != 0
                                ? element["ApplicationID"] == searchAppID
                                : true,
                          )
                          .map((application) {
                            return Container(
                              padding: EdgeInsets.all(5),
                              child: ListTile(
                                hoverColor: Colors.grey.shade300,
                                tileColor: Colors.grey.shade300,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    color: Colors.grey,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadiusGeometry.circular(
                                    12,
                                  ),
                                ),
                                leading: Container(
                                  child: Text(
                                    "ID: " +
                                        application["ApplicationID"].toString(),
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ),
                                title: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // personID
                                    Text(
                                      "App. Person ID: ${application["ApplicationPersonID"]}",
                                    ),

                                    // application type id
                                    Text(
                                      "App. Type ID: ${application["ApplicationTypeID"]}",
                                    ),
                                  ],
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // application date
                                    Text(
                                      "Application Date: ${application["ApplicationDate"]}",
                                    ),
                                    // last application update date
                                    Text(
                                      "Last Status Date: ${application["LastStatusDate"]}",
                                    ),
                                    // fees paid
                                    Text(
                                      "Paid Fees: ${application["PaidFees"]}",
                                    ),

                                    // application created by user id
                                    Text(
                                      "Created By: ${application["CreatedByUserID"]}",
                                    ),
                                  ],
                                ),
                                trailing: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // title of status
                                    Text(
                                      "Status:",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),

                                    // value of status
                                    Text(
                                      "${application["ApplicationStatus"] == 3 ? "Completed" : (application["ApplicationStatus"] == 2 ? "Canceled" : "New")}",
                                      style: TextStyle(
                                        color:
                                            application["ApplicationStatus"] ==
                                                3
                                            ? const Color.fromARGB(
                                                255,
                                                0,
                                                137,
                                                5,
                                              )
                                            : (application["ApplicationStatus"] ==
                                                      2
                                                  ? Colors.red
                                                  : Colors.white),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          })
                          .toList(),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
