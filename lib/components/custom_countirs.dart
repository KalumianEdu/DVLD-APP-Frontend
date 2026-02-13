import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:userapp/services/get_countrires_api.dart';

class CustomCountries extends StatefulWidget {
  int selectedCountry;
  void Function(Object?)? customOnChanged;
  CustomCountries({
    super.key,
    required this.selectedCountry,
    required this.customOnChanged,
  });

  @override
  State<CustomCountries> createState() => _CustomCountries();
}

class Country {
  final int id;
  final String name;

  Country({required this.id, required this.name});
}

class _CustomCountries extends State<CustomCountries> {
  final countriesApi = CountriesApi();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: countriesApi.GetCountries(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          print(snapshot.error);
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        var dataList = snapshot.data as List;
        /* List<SelectedListItem<Map<String, String>>> dataList = data.map((
          country,
        ) {
          return SelectedListItem<Map<String, String>>(
            data: {
              "value": country["CountryID"].toString(),
              "Name": country["CountryName"],
            },

            //country["CountryID"].toString() + "  " +
          );
        }).toList(); */

        List<Map<String, dynamic>> dataMap = [];
        for (var singleData in dataList) {}

        //List<SelectedListItem<Map<String, String>>> itmes = dataList;
        return DropdownButtonFormField(
          menuMaxHeight: 400,

          style: TextStyle(fontSize: 14),

          value: 1,
          items: dataList.map((c) {
            return DropdownMenuItem(
              value: c['CountryID'],
              child: Text(c["CountryName"]),
            );
          }).toList(),
          onChanged: widget.customOnChanged,
          hint: Text("Choose Your country"),
        );
      },
    );
  }
}

/* <DropdownMenuItem<String>>[
            DropdownMenuItem(child: Text('Saudi Arabia')),
            DropdownMenuItem(child: Text('Eygpt')),
          ], */

/* <SelectedListItem<String>>[
                  SelectedListItem<String>(data: "Saudi Arabia"),
                ], */


      /* ElevatedButton(
          onPressed: () {
            DropDownState<Map<String, String>>(
              dropDown: DropDown<Map<String, String>>(
                data: itmes,
                onSelected: (selectedItem) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(selectedItem[1].toString())),
                  );
                },
              ),
            ).showModal(context);
          },
          child: Text("Choose your country"),
        ); */          
