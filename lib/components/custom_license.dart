import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:userapp/models/dimensions.dart';
import 'package:userapp/providers/client_provider.dart';

class CustomLicense extends ConsumerWidget {
  String className;
  String licenseNumber;

  String issuedDate;
  String expiredDate;
  CustomLicense({
    super.key,
    required this.className,
    required this.licenseNumber,

    required this.issuedDate,
    required this.expiredDate,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clientInfo = ref.read(clientProvider.notifier);
    return Padding(
      // first page
      padding: EdgeInsets.only(left: 10),

      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(left: 10),
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            // this padding for element inside the container
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade100),
            ),

            width: size(context).width > 300
                ? size(context).width > 600
                      ? 500
                      : size(context).width - (size(context).width * 0.1)
                : 300,
            child: Row(
              // you  should split both column by some space or use mainAxis
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // should split the row into two column
                //First column that holds all the attributes

                // this row should also have two columns one part for the title and other for values
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Class: ${className}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),
                    Text(
                      'License ID: ${licenseNumber}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),
                    Text(
                      'National No:',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      clientInfo.getNationalNo(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Issued Date:',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      issuedDate,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Expried Date:",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      expiredDate,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                // Second Column that holds the picture and FirstName + LastName
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 160,
                      width: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.black,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(12),
                        child: Image.asset(
                          'assets/MyPicture.jpg',

                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Row(children: [Text("---------------------------")]),
                    Text(clientInfo.getName()),
                    Text(clientInfo.getLastName()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
