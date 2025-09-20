import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/utils/apptheme.dart';
import 'package:glaubetech_test/data/models/country_model.dart';
import 'package:google_fonts/google_fonts.dart';

class CountryTile extends StatelessWidget {
  final Datum countryModel;
  const CountryTile({super.key, required this.countryModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Material(
        elevation: 1,
        borderRadius: BorderRadius.circular(9),
        child: ExpansionTile(
          textColor: Apptheme().appblue,
          collapsedTextColor: Apptheme().appblue,
          iconColor: Apptheme().appblue,
          collapsedIconColor: Apptheme().appblue,
          childrenPadding: EdgeInsets.all(8),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          title: Text(
            countryModel.city,
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            "Country : " + countryModel.country,
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w400, color: Colors.grey),
          ),
          children: [
            Divider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
              child: Text(
                "Population count",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold, color: Apptheme().appblue),
              ),
            ),
            Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                      width: MediaQuery.of(context).size.width / 3.7,
                      child: Center(
                          child: Text(
                        "Year",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold, color: Colors.black),
                      ))),
                  SizedBox(
                      width: MediaQuery.of(context).size.width / 3.5,
                      child: Center(
                          child: Text(
                        "Population",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold, color: Colors.black),
                      ))),
                  SizedBox(
                      width: MediaQuery.of(context).size.width / 3.7,
                      child: Center(
                          child: Text(
                        "Sex",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold, color: Colors.black),
                      )))
                ],
              ),
            ),
            Divider(),
            SizedBox(
              height: 200,
              child: ListView.builder(
                  itemCount: countryModel.populationCounts.length,
                  itemBuilder: (context, index) {
                    final data = countryModel.populationCounts[index];
                    return Container(
                      height: 25,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width / 3.7,
                            child: Text(
                              data.year,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey),
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width / 3.5,
                            child: Text(
                              data.value ?? "0",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey),
                            ),
                          ),
                          Text(
                            data.sex!.name,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                color: Colors.grey),
                          )
                        ],
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
