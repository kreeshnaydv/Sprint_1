class DummyData {
  static const stats = [
    {'title': 'Active crops', 'value': '12', 'unit': 'fields', 'icon': 'sprout'},
    {'title': 'Land area', 'value': '5.5', 'unit': 'acres', 'icon': 'land'},
    {'title': 'Temperature', 'value': '28°', 'unit': 'Celsius', 'icon': 'weather'},
    {'title': 'Rice price', 'value': '3,200', 'unit': 'NPR / quintal', 'icon': 'market'},
  ];

  static const activities = [
    {'title': 'Rice plantation', 'subtitle': 'Completed · Today', 'status': 'Done'},
    {'title': 'Field irrigation', 'subtitle': 'Scheduled · Tomorrow', 'status': 'Upcoming'},
    {'title': 'Check crop health', 'subtitle': 'Reminder · Friday', 'status': 'Reminder'},
  ];

  static const crops = [
    {'name': 'Paddy rice', 'stage': 'Growing', 'progress': 0.65, 'area': '2.0 acres'},
    {'name': 'Maize', 'stage': 'Flowering', 'progress': 0.82, 'area': '1.5 acres'},
    {'name': 'Wheat', 'stage': 'Seedling', 'progress': 0.25, 'area': '2.0 acres'},
  ];

  static const market = [
    {'name': 'Basmati rice', 'price': 'NPR 3,200', 'change': '+2.4%'},
    {'name': 'Maize', 'price': 'NPR 2,450', 'change': '+1.1%'},
    {'name': 'Wheat', 'price': 'NPR 3,050', 'change': '-0.5%'},
  ];
}
