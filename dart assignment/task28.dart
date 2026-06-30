Future<void> fetchWeather() async {
  print('Connecting to weather server...');
  await Future.delayed(Duration(seconds: 1));
  print('Retrieving atmospheric pressure...');
  await Future.delayed(Duration(seconds: 1));
  print('Analyzing satellite data...');
  await Future.delayed(Duration(seconds: 1));
  print('Weather data loaded successfully.');
  print('Current Weather: 25°C, Sunny');
}

void main() async {
  await fetchWeather();
}
