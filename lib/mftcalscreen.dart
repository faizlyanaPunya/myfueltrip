import 'package:flutter/material.dart';

class MFTCalScreen extends StatefulWidget {
  const MFTCalScreen({super.key});

  @override
  State<MFTCalScreen> createState() => _MFTCalScreenState();
}

class _MFTCalScreenState extends State<MFTCalScreen> {
  String fuelType = 'Ron95';
  double result = 0.0;

  TextEditingController distanceController = TextEditingController();
  TextEditingController fuelController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'MFT Calculator Screen',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color.fromARGB(255, 27, 92, 203),
      ),

      //main body layout
      body: Align(
        alignment: Alignment.topCenter,
        child: Container(
          padding: const EdgeInsets.all(16.0),
          margin: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(8.0),
          ),
          width: 350,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "My Fuel Trip App",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 27, 92, 203),
                ),
              ),
              Text(
                "Trip Fuel Cost Calculator",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 125, 123, 123),
                ),
              ),
              SizedBox(height: 25),

              //input field : distance
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 260,
                    child: TextField(
                      controller: distanceController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Distance (km)',
                        labelStyle: TextStyle(
                          color: const Color.fromARGB(255, 101, 98, 98),
                        ),
                        prefixIcon: Icon(
                          Icons.map,
                          color: Color.fromARGB(255, 27, 92, 203),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),

              //input field : fuel efficiency
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 260,
                    child: TextField(
                      controller: fuelController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Fuel Effieciency (km/l)',
                        labelStyle: TextStyle(
                          color: const Color.fromARGB(255, 101, 98, 98),
                        ),
                        prefixIcon: Icon(
                          Icons.local_gas_station,
                          color: Color.fromARGB(255, 27, 92, 203),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),

              //input field : fuel price with dropdown
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 180,
                    child: TextField(
                      controller: priceController,

                      //allow user to read only not type
                      readOnly: true,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Fuel Price (RM/l)',
                        labelStyle: TextStyle(
                          color: Color.fromARGB(255, 101, 98, 98),
                        ),
                        prefixText: 'RM ',
                        prefixIcon: Icon(
                          Icons.price_change,
                          color: Color.fromARGB(255, 27, 92, 203),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 80,
                    child: DropdownButton<String>(
                      value: fuelType,
                      items: <String>['Ron95', 'Ron97', 'Diesel'].map((
                        String value,
                      ) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          fuelType = newValue!;
                          if (fuelType == 'Ron95') {
                            priceController.text = '2.60';
                          } else if (fuelType == 'Ron97') {
                            priceController.text = '3.14';
                          } else if (fuelType == 'Diesel') {
                            priceController.text = '2.89';
                          }
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),

              //divider line
              Container(
                width: double.infinity,
                height: 6,
                color: Color.fromARGB(255, 27, 92, 203),
              ),
              SizedBox(height: 10),

              // display result
              Row(
                children: [Text('Total Cost:', style: TextStyle(fontSize: 15))],
              ),
              Row(
                children: [
                  Text(
                    'RM' + result.toStringAsFixed(2),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 40),

              //button rows: calculate and rset
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: CalculateFT,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 27, 92, 203),
                    ),
                    child: Text(
                      'Calculate Cost',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(onPressed: reset, child: Text('Reset')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // method to calculate Fuel Trip
  void CalculateFT() {
    // validate if the text field is empty
    if (distanceController.text.isEmpty ||
        fuelController.text.isEmpty ||
        priceController.text.isEmpty) {
      {
        SnackBar snackBar = SnackBar(
          content: Text('Please fill in all fields.'),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        return;
      }
    }

    RegExp numberRegExp = RegExp(r'^[0-9]*\.?[0-9]+$');
    if (!numberRegExp.hasMatch(distanceController.text) ||
        !numberRegExp.hasMatch(fuelController.text) ||
        !numberRegExp.hasMatch(priceController.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter only valid numeric values.')),
      );
      return;
    }

    // will parse the text to double
    double distance = double.parse(distanceController.text);
    double fuelEfficiency = double.parse(fuelController.text);
    double fuelPrice = double.parse(priceController.text);

    double totalCost = 0.0;

    // validate input values
    if (distance < 0 ||
        fuelEfficiency < 0 ||
        fuelPrice < 0 ||
        fuelEfficiency == 0) {
      SnackBar snackBar = SnackBar(
        content: Text('Please enter valid numbers.'),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      return;
    }

    // calculate the cost
    setState(() {
      // will refresh the screen with the latest data
      totalCost = (distance / fuelEfficiency) * fuelPrice;
      result = totalCost;
    });
  }

  // method to reset all input fields and result
  void reset() {
    distanceController.clear();
    fuelController.clear();
    priceController.clear();
    setState(() {
      result = 0.0;
      fuelType = 'Ron95';
    });
  }
}
