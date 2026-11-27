
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab B',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CarTableScreen(),
    );
  }
}

class Car {
  final String make;
  final String model;
  final int price;

  Car(this.make, this.model, this.price);
}

class CarTableScreen extends StatefulWidget {
  const CarTableScreen({super.key});

  @override
  State<CarTableScreen> createState() => _CarTableScreenState();
}

class _CarTableScreenState extends State<CarTableScreen> {
  bool sortAscending = true;
  int sortColumnIndex = 0;

  final List<Car> cars = [
    Car('Toyota', 'Vios', 90000),
    Car('Honda', 'Civic', 130000),
    Car('Perodua', 'Myvi', 50000),
    Car('Proton', 'X50', 100000),
    Car('Nissan', 'Almera', 85000),
  ];

  void sortCars<T>(
    Comparable<T> Function(Car car) getField,
    int columnIndex,
    bool ascending,
  ) {
    cars.sort((a, b) {
      final result = Comparable.compare(
        getField(a),
        getField(b),
      );
      return ascending ? result : -result;
    });

    setState(() {
      sortColumnIndex = columnIndex;
      sortAscending = ascending;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Information'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          sortColumnIndex: sortColumnIndex,
          sortAscending: sortAscending,
          columns: [
            DataColumn(
              label: const Text('Car Make'),
              onSort: (columnIndex, ascending) {
                sortCars((car) => car.make, columnIndex, ascending);
              },
            ),
            DataColumn(
              label: const Text('Model'),
              onSort: (columnIndex, ascending) {
                sortCars((car) => car.model, columnIndex, ascending);
              },
            ),
            DataColumn(
              label: const Text('Price (RM)'),
              numeric: true,
              onSort: (columnIndex, ascending) {
                sortCars((car) => car.price, columnIndex, ascending);
              },
            ),
          ],
          rows: cars.map((car) {
            return DataRow(
              cells: [
                DataCell(Text(car.make)),
                DataCell(Text(car.model)),
                DataCell(Text(car.price.toString())),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
