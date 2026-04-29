class User {
  final String name;
  final String state;
  final String city;
  String phoneNo;
  final String pinCode;
  String rating = "0";
  Map<String, List<dynamic>> crops;
  User(
      {required this.name,
      required this.state,
      required this.city,
      required this.phoneNo,
      required this.pinCode,
      required this.rating,
      required this.crops});
}

List<User> userList = [
  User(
      name: "Emily Davis",
      state: "Texas",
      city: "San Diego",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "5",
      crops: {
        'Barley': [1277, 61, 'http://example.com/Barley'],
        'Corn': [1967, 77, 'http://example.com/Corn']
      }),
  User(
      name: "Jane Doe",
      state: "North Carolina",
      city: "San Diego",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "2",
      crops: {
        'Soybean': [1692, 53, 'http://example.com/Soybean'],
        'Barley': [1687, 10, 'http://example.com/Barley'],
        'Rice': [1158, 27, 'http://example.com/Rice'],
        'Wheat': [1573, 66, 'http://example.com/Wheat']
      }),
  User(
      name: "Michael Johnson",
      state: "Michigan",
      city: "Chicago",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "1",
      crops: {
        'Cotton': [1904, 62, 'http://example.com/Cotton'],
        'Barley': [1131, 2, 'http://example.com/Barley'],
        'Rice': [1635, 53, 'http://example.com/Rice'],
        'Soybean': [1967, 96, 'http://example.com/Soybean']
      }),
  User(
      name: "Emily Davis",
      state: "Texas",
      city: "Philadelphia",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "2",
      crops: {
        'Oats': [1579, 38, 'http://example.com/Oats'],
        'Sugarcane': [1215, 14, 'http://example.com/Sugarcane'],
        'Wheat': [1662, 50, 'http://example.com/Wheat']
      }),
  User(
      name: "Emily Davis",
      state: "Pennsylvania",
      city: "Miami",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "3",
      crops: {
        'Oats': [1207, 62, 'http://example.com/Oats'],
        'Sugarcane': [1541, 93, 'http://example.com/Sugarcane']
      }),
  User(
      name: "Sophia Wilson",
      state: "Illinois",
      city: "New York City",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "4",
      crops: {
        'Oats': [1458, 16, 'http://example.com/Oats'],
        'Soybean': [1350, 56, 'http://example.com/Soybean'],
        'Barley': [1723, 54, 'http://example.com/Barley'],
        'Corn': [1494, 3, 'http://example.com/Corn']
      }),
  User(
      name: "Olivia Taylor",
      state: "Florida",
      city: "Dallas",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "2",
      crops: {
        'Cotton': [1445, 20, 'http://example.com/Cotton'],
        'Sugarcane': [1385, 55, 'http://example.com/Sugarcane'],
        'Wheat': [1257, 32, 'http://example.com/Wheat']
      }),
  User(
      name: "Emily Davis",
      state: "Michigan",
      city: "Phoenix",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "5",
      crops: {
        'Wheat': [1956, 28, 'http://example.com/Wheat'],
        'Oats': [1191, 44, 'http://example.com/Oats'],
        'Corn': [1295, 88, 'http://example.com/Corn']
      }),
  User(
      name: "Daniel Brown",
      state: "California",
      city: "Phoenix",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "1",
      crops: {
        'Rice': [1853, 3, 'http://example.com/Rice'],
        'Sugarcane': [1821, 1, 'http://example.com/Sugarcane'],
        'Corn': [1200, 16, 'http://example.com/Corn'],
        'Cotton': [1966, 79, 'http://example.com/Cotton']
      }),
  User(
      name: "Olivia Taylor",
      state: "New York",
      city: "Dallas",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "4",
      crops: {
        'Oats': [1492, 14, 'http://example.com/Oats'],
        'Cotton': [1984, 37, 'http://example.com/Cotton'],
        'Corn': [1250, 57, 'http://example.com/Corn']
      }),
  User(
      name: "Jane Doe",
      state: "Illinois",
      city: "Los Angeles",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "3",
      crops: {
        'Corn': [1683, 83, 'http://example.com/Corn'],
        'Rice': [1985, 54, 'http://example.com/Rice'],
        'Barley': [1950, 98, 'http://example.com/Barley'],
        'Sugarcane': [1230, 25, 'http://example.com/Sugarcane']
      }),
  User(
      name: "Daniel Brown",
      state: "Texas",
      city: "Philadelphia",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "1",
      crops: {
        'Cotton': [1444, 70, 'http://example.com/Cotton'],
        'Corn': [1255, 17, 'http://example.com/Corn'],
        'Oats': [1527, 59, 'http://example.com/Oats']
      }),
  User(
      name: "Daniel Brown",
      state: "Michigan",
      city: "Philadelphia",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "2",
      crops: {
        'Cotton': [1166, 13, 'http://example.com/Cotton'],
        'Barley': [1447, 5, 'http://example.com/Barley'],
        'Corn': [1222, 76, 'http://example.com/Corn']
      }),
  User(
      name: "Isabella Thomas",
      state: "Michigan",
      city: "San Antonio",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "3",
      crops: {
        'Oats': [1521, 61, 'http://example.com/Oats'],
        'Soybean': [1335, 99, 'http://example.com/Soybean'],
        'Barley': [1569, 100, 'http://example.com/Barley']
      }),
  User(
      name: "Emily Davis",
      state: "Michigan",
      city: "San Antonio",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "1",
      crops: {
        'Oats': [1076, 34, 'http://example.com/Oats'],
        'Rice': [1688, 6, 'http://example.com/Rice'],
        'Corn': [1883, 22, 'http://example.com/Corn'],
        'Barley': [1471, 14, 'http://example.com/Barley']
      }),
  User(
      name: "Sophia Wilson",
      state: "Illinois",
      city: "Los Angeles",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "2",
      crops: {
        'Barley': [1584, 52, 'http://example.com/Barley'],
        'Oats': [1324, 62, 'http://example.com/Oats'],
        'Wheat': [1433, 94, 'http://example.com/Wheat']
      }),
  User(
      name: "Jane Doe",
      state: "Texas",
      city: "San Antonio",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "4",
      crops: {
        'Rice': [1732, 12, 'http://example.com/Rice'],
        'Oats': [1829, 49, 'http://example.com/Oats']
      }),
  User(
      name: "Isabella Thomas",
      state: "Michigan",
      city: "Los Angeles",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "5",
      crops: {
        'Sugarcane': [1277, 23, 'http://example.com/Sugarcane'],
        'Soybean': [1103, 41, 'http://example.com/Soybean'],
        'Oats': [1099, 38, 'http://example.com/Oats'],
        'Barley': [1662, 65, 'http://example.com/Barley']
      }),
  User(
      name: "Sophia Wilson",
      state: "Texas",
      city: "Miami",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "2",
      crops: {
        'Rice': [1078, 71, 'http://example.com/Rice'],
        'Barley': [1438, 78, 'http://example.com/Barley'],
        'Cotton': [1459, 51, 'http://example.com/Cotton'],
        'Soybean': [1333, 97, 'http://example.com/Soybean']
      }),
  User(
      name: "Daniel Brown",
      state: "New York",
      city: "New York City",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "3",
      crops: {
        'Corn': [1249, 49, 'http://example.com/Corn'],
        'Sugarcane': [1403, 95, 'http://example.com/Sugarcane']
      }),
  User(
      name: "William Anderson",
      state: "Ohio",
      city: "New York City",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "5",
      crops: {
        'Oats': [1702, 62, 'http://example.com/Oats'],
        'Wheat': [1700, 63, 'http://example.com/Wheat'],
        'Sugarcane': [1320, 78, 'http://example.com/Sugarcane']
      }),
  User(
      name: "Sophia Wilson",
      state: "North Carolina",
      city: "Miami",
      phoneNo: "123-456-7890",
      pinCode: "00000",
      rating: "3",
      crops: {
        'Wheat': [1361, 85, 'http://example.com/Wheat'],
        'Sugarcane': [1272, 47, 'http://example.com/Sugarcane']
      }),
];
