abstract final class AppConstants {
  static const String appName = 'AfroCode Events';
  static const String appTagline = 'Discover Events in Ghana';
  static const String appVersion = '1.0.0';

  static const String deepLinkScheme = 'afrocode';
  static const String deepLinkHost = 'afrocode.app';

  static const int otpLength = 6;
  static const int otpExpirySeconds = 60;
  static const int maxOtpAttempts = 3;
  static const int otpLockoutMinutes = 5;
  static const int sessionExpiryDays = 30;
  static const int eventsPerPage = 20;
  static const int maxEventImages = 10;
  static const int maxImageSizeBytes = 1024 * 1024; // 1MB
  static const int draftAutoSaveSeconds = 30;

  static const String ghanaCountryCode = '+233';
  static const String ghanaCurrencyCode = 'GHS';
  static const String ghanaCurrencySymbol = 'GH₵';
  static const String ghanaTimezone = 'Africa/Accra';

  static const List<String> eventCategories = [
    'All',
    'Music',
    'Nightlife',
    'Business',
    'Food & Drink',
    'Arts & Culture',
    'Sports',
    'Conferences',
    'Festivals',
    'Community',
    'Education',
    'Health & Wellness',
    'Technology',
    'Charity',
  ];

  static const List<String> ghanaRegions = [
    'Greater Accra',
    'Ashanti',
    'Western',
    'Central',
    'Eastern',
    'Volta',
    'Northern',
    'Upper East',
    'Upper West',
    'Bono',
    'Bono East',
    'Ahafo',
    'Western North',
    'Oti',
    'Savannah',
    'North East',
  ];

  static const Map<String, List<String>> regionCities = {
    'Greater Accra': ['Accra', 'Tema', 'Madina', 'Kasoa', 'Ashaiman'],
    'Ashanti': ['Kumasi', 'Obuasi', 'Ejisu', 'Mampong', 'Konongo'],
    'Western': ['Takoradi', 'Sekondi', 'Tarkwa', 'Axim', 'Prestea'],
    'Central': ['Cape Coast', 'Winneba', 'Mankessim', 'Agona Swedru', 'Elmina'],
    'Eastern': ['Koforidua', 'Nkawkaw', 'Nsawam', 'Akosombo', 'Suhum'],
    'Volta': ['Ho', 'Hohoe', 'Keta', 'Kpando', 'Aflao'],
    'Northern': ['Tamale', 'Yendi', 'Savelugu', 'Damongo'],
    'Upper East': ['Bolgatanga', 'Bawku', 'Navrongo', 'Zebilla'],
    'Upper West': ['Wa', 'Tumu', 'Lawra', 'Nandom'],
    'Bono': ['Sunyani', 'Berekum', 'Dormaa Ahenkro'],
    'Bono East': ['Techiman', 'Kintampo', 'Nkoranza', 'Atebubu'],
    'Ahafo': ['Goaso', 'Bechem', 'Duayaw-Nkwanta'],
    'Western North': ['Sefwi Wiawso', 'Bibiani', 'Enchi'],
    'Oti': ['Dambai', 'Nkwanta', 'Kadjebi'],
    'Savannah': ['Damongo', 'Bole', 'Salaga'],
    'North East': ['Nalerigu', 'Gambaga', 'Walewale'],
  };
}
