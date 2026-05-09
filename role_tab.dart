import 'package:flutter/material.dart';

class ResidentDashboard extends StatefulWidget {
  const ResidentDashboard({super.key});

  @override
  State<ResidentDashboard> createState() => _ResidentDashboardState();
}

class _ResidentDashboardState extends State<ResidentDashboard> {

  final List<Map<String, dynamic>> residents = [

    {
      "name": "Juan Dela Cruz",
      "age": "25",
      "gender": "Male",
      "status": "Single",
      "purok": "Purok 1",
    },

    {
      "name": "Maria Santos",
      "age": "30",
      "gender": "Female",
      "status": "Married",
      "purok": "Purok 2",
    },

    {
      "name": "Pedro Reyes",
      "age": "40",
      "gender": "Male",
      "status": "Married",
      "purok": "Purok 3",
    },
  ];

  static const Color primaryBlue = Color(0xFF2F6BBA);

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(25),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // ================= HEADER =================

            Container(

              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(

                gradient: const LinearGradient(

                  colors: [
                    Color(0xFF2F6BBA),
                    Color(0xFF3E7BD1),
                  ],
                ),

                borderRadius: BorderRadius.circular(25),
              ),

              child: Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(

                        "Resident Management",

                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(

                        "Manage all barangay residents records",

                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(.9),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(

                        children: [

                          infoChip(
                            Icons.people,
                            "${residents.length} Residents",
                          ),

                          const SizedBox(width: 10),

                          infoChip(
                            Icons.location_on,
                            "3 Puroks",
                          ),
                        ],
                      ),
                    ],
                  ),

                  Container(

                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(

                      color: Colors.white.withOpacity(.15),

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: const Column(

                      children: [

                        Icon(
                          Icons.groups,
                          size: 50,
                          color: Colors.white,
                        ),

                        SizedBox(height: 10),

                        Text(

                          "Residents",

                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ================= STATISTICS =================

            Row(

              children: [

                Expanded(
                  child: statsCard(
                    "Total Residents",
                    residents.length.toString(),
                    Icons.people,
                    const Color(0xFF2F6BBA),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: statsCard(
                    "Male",
                    "2",
                    Icons.male,
                    Colors.blue,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: statsCard(
                    "Female",
                    "1",
                    Icons.female,
                    Colors.pink,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: statsCard(
                    "Voters",
                    "3",
                    Icons.how_to_vote,
                    Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ================= TABLE CONTAINER =================

            Container(

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(20),

                boxShadow: [

                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Column(

                children: [

                  // ================= TOP BAR =================

                  Row(

                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      const Text(

                        "Resident List",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      ElevatedButton.icon(

                        onPressed: () {},

                        style: ElevatedButton.styleFrom(

                          backgroundColor: primaryBlue,
                          foregroundColor: Colors.white,

                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 18,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        icon: const Icon(Icons.add),

                        label: const Text("Add Resident"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // ================= SEARCH =================

                  TextField(

                    decoration: InputDecoration(

                      hintText: "Search residents...",

                      prefixIcon: const Icon(Icons.search),

                      filled: true,
                      fillColor: const Color(0xFFF5F7FB),

                      border: OutlineInputBorder(

                        borderRadius: BorderRadius.circular(15),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ================= TABLE =================

                  SingleChildScrollView(

                    scrollDirection: Axis.horizontal,

                    child: DataTable(

                      headingRowColor:

                          MaterialStateProperty.all(
                            const Color(0xFFF5F7FB),
                          ),

                      columns: const [

                        DataColumn(
                          label: Text(
                            "Full Name",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        DataColumn(
                          label: Text(
                            "Age",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        DataColumn(
                          label: Text(
                            "Gender",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        DataColumn(
                          label: Text(
                            "Civil Status",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        DataColumn(
                          label: Text(
                            "Purok",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        DataColumn(
                          label: Text(
                            "Action",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],

                      rows: residents.map((resident) {

                        return DataRow(

                          cells: [

                            DataCell(
                              Text(resident['name']),
                            ),

                            DataCell(
                              Text(resident['age']),
                            ),

                            DataCell(
                              Text(resident['gender']),
                            ),

                            DataCell(
                              Text(resident['status']),
                            ),

                            DataCell(
                              Text(resident['purok']),
                            ),

                            DataCell(

                              Row(

                                children: [

                                  IconButton(

                                    onPressed: () {},

                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.blue,
                                    ),
                                  ),

                                  IconButton(

                                    onPressed: () {},

                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INFO CHIP =================

  Widget infoChip(
    IconData icon,
    String text,
  ) {

    return Container(

      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 10,
      ),

      decoration: BoxDecoration(

        color: Colors.white.withOpacity(.15),

        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(

        children: [

          Icon(
            icon,
            color: Colors.white,
            size: 18,
          ),

          const SizedBox(width: 8),

          Text(

            text,

            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ================= STATS CARD =================

  Widget statsCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {

    return Container(

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              Text(

                title,

                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),

              CircleAvatar(

                backgroundColor: color.withOpacity(.1),

                child: Icon(
                  icon,
                  color: color,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(

            value,

            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}