import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: JobForm(),
    );
  }
}

class JobForm extends StatefulWidget {
  @override
  _JobFormState createState() => _JobFormState();
}

class _JobFormState extends State<JobForm> {
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String email = '';
  String phone = '';
  String position = 'Yazılımcı';
  String experience = '';
  String about = '';
  int age = 18;
  bool accepted = false;

  List<String> positions = [
    "Yazılımcı",
    "Tasarımcı",
    "Veri Analisti",
    "Stajyer"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("İş Başvuru Formu"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 10,
            margin: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Text(
                      "Başvuru Formu",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple),
                    ),
                    SizedBox(height: 20),

                    TextFormField(
                      decoration: InputDecoration(labelText: "Ad Soyad"),
                      validator: (value) =>
                          value!.isEmpty ? "Boş bırakılamaz" : null,
                      onSaved: (value) => name = value!,
                    ),

                    TextFormField(
                      decoration: InputDecoration(labelText: "Email"),
                      validator: (value) =>
                          !value!.contains("@") ? "Geçersiz email" : null,
                      onSaved: (value) => email = value!,
                    ),

                    TextFormField(
                      decoration: InputDecoration(labelText: "Telefon"),
                      keyboardType: TextInputType.phone,
                      onSaved: (value) => phone = value!,
                    ),

                    SizedBox(height: 10),

                    Row(
                      children: [
                        Text("Yaş: $age"),
                        Expanded(
                          child: Slider(
                            value: age.toDouble(),
                            min: 18,
                            max: 60,
                            divisions: 42,
                            onChanged: (value) {
                              setState(() {
                                age = value.toInt();
                              });
                            },
                          ),
                        ),
                      ],
                    ),

                    DropdownButtonFormField(
                      value: position,
                      items: positions
                          .map((p) => DropdownMenuItem(
                                child: Text(p),
                                value: p,
                              ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          position = value!;
                        });
                      },
                      decoration:
                          InputDecoration(labelText: "Pozisyon Seç"),
                    ),

                    TextFormField(
                      decoration:
                          InputDecoration(labelText: "Deneyim (yıl)"),
                      keyboardType: TextInputType.number,
                      onSaved: (value) => experience = value!,
                    ),

                    TextFormField(
                      decoration: InputDecoration(
                          labelText: "Kendinizden bahsedin"),
                      maxLines: 3,
                      onSaved: (value) => about = value!,
                    ),

                    CheckboxListTile(
                      title: Text("Şartları kabul ediyorum"),
                      value: accepted,
                      onChanged: (value) {
                        setState(() {
                          accepted = value!;
                        });
                      },
                    ),

                    SizedBox(height: 10),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding:
                            EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate() && accepted) {
                          _formKey.currentState!.save();

                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Başvuru Gönderildi"),
                              content: Text(
                                  "Ad: $name\nYaş: $age\nPozisyon: $position"),
                            ),
                          );
                        }
                      },
                      child: Text("Başvur"),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}