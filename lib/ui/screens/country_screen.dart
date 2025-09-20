import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/utils/apptheme.dart';
import 'package:glaubetech_test/providers/country_provider.dart';
import 'package:glaubetech_test/ui/widgets/country_tile.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CountryScreen extends StatefulWidget {
  const CountryScreen({super.key});

  @override
  State<CountryScreen> createState() => _CountryScreenState();
}

class _CountryScreenState extends State<CountryScreen> {
  @override
  void initState() {
    Provider.of<CountryProvider>(context, listen: false).fetchCountries();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final countryProvider = Provider.of<CountryProvider>(context);
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 20, 12, 10),
              child: Text(
                "All cities with population",
                style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              child: countryProvider.loading
                  ? SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * 0.8,
                        child: Center(
                            child: CircularProgressIndicator(
                          color: Apptheme().appblue,
                        )),
                      ),
                    )
                  : countryProvider.countries.isEmpty
                      ? SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.8,
                              child: Center(child: Text("No Cities found"))),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(8),
                          itemCount: countryProvider.countries.length,
                          itemBuilder: (context, index) {
                            return CountryTile(
                                countryModel: countryProvider.countries[index]);
                          }),
            )
          ],
        ),
      ),
    );
  }
}
