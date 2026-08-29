import 'package:flutter/material.dart';
import '../../app_localizations.dart';
import '../features/interactive_map_page.dart';
import '../../widgets/feature_card.dart';

class HomePage extends StatelessWidget {
  final Function(Locale) setLocale;
  final Function(ThemeMode) setThemeMode;
  final bool isLoggedIn;
  final String? userEmail;
  final VoidCallback onLogout;

  const HomePage({
    required this.setLocale,
    required this.setThemeMode,
    required this.isLoggedIn,
    required this.userEmail,
    required this.onLogout,
    super.key,
  });

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Language'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('English'),
                onTap: () {
                  setLocale(const Locale('en'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('हिंदी (Hindi)'),
                onTap: () {
                  setLocale(const Locale('hi'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('मराठी (Marathi)'),
                onTap: () {
                  setLocale(const Locale('mr'));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  List<PopupMenuEntry<String>> _buildMenuItems(BuildContext context) {
    return [
      PopupMenuItem<String>(
        value: 'home',
        child: ListTile(
          leading: const Icon(Icons.home),
          title: const Text('Home'),
          onTap: () => Navigator.pushReplacementNamed(context, '/home'),
        ),
      ),
      PopupMenuItem<String>(
        value: 'price_estimator',
        child: ListTile(
          leading: const Icon(Icons.attach_money),
          title: const Text('Price Estimator'),
          onTap: () => Navigator.pushNamed(context, '/priceEstimator'),
        ),
      ),
      PopupMenuItem<String>(
        value: 'land_properties',
        child: ListTile(
          leading: const Icon(Icons.landscape),
          title: const Text('Land Properties'),
          onTap: () => Navigator.pushNamed(context, '/landProperties'),
        ),
      ),
      PopupMenuItem<String>(
        value: 'land_verification',
        child: ListTile(
          leading: const Icon(Icons.verified),
          title: const Text('Land Verification'),
          onTap: () => Navigator.pushNamed(context, '/landVerification'),
        ),
      ),
      PopupMenuItem<String>(
        value: 'land_visualization',
        child: ListTile(
          leading: const Icon(Icons.map),
          title: const Text('Land Visualization'),
          onTap: () => Navigator.pushNamed(context, '/landVisualization'),
        ),
      ),
      const PopupMenuDivider(),
      PopupMenuItem<String>(
        value: 'about',
        child: ListTile(
          leading: const Icon(Icons.info),
          title: const Text('About'),
        ),
      ),
      PopupMenuItem<String>(
        value: 'help',
        child: ListTile(
          leading: const Icon(Icons.help),
          title: const Text('Help'),
        ),
      ),
      if (isLoggedIn)
        PopupMenuItem<String>(
          value: 'logout',
          child: ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              onLogout();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        )
      else
        PopupMenuItem<String>(
          value: 'login',
          child: ListTile(
            leading: const Icon(Icons.login),
            title: const Text('Login'),
            onTap: () => Navigator.pushNamed(context, '/login'),
          ),
        ),
    ];
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1500382017468-9049fed747ef?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'Connecting Sellers to Buyers',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Find Agricultural Land',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search by location, price...',
              filled: true,
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  value: 'All',
                  items: ['All', 'Agricultural', 'Residential', 'Commercial']
                      .map((type) => DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  ))
                      .toList(),
                  onChanged: (value) {},
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  value: 'Maharashtra',
                  items: ['Maharashtra', 'Karnataka', 'Gujarat']
                      .map((state) => DropdownMenuItem(
                    value: state,
                    child: Text(state),
                  ))
                      .toList(),
                  onChanged: (value) {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Features',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.0,
                children: [
                  FeatureCard(
                    icon: Icons.map,
                    title: 'Interactive Map',
                    color: Colors.blue,
                    onTap: () {
                      Navigator.pushNamed(context, '/interactiveMap');
                    },
                  ),
                  FeatureCard(
                    icon: Icons.landscape,
                    title: 'Land 2D View',
                    color: Colors.green,
                    onTap: () => Navigator.pushNamed(context, '/landVisualization'),
                    tooltip: 'Land 2D View',
                  ),
                  FeatureCard(
                    icon: Icons.attach_money,
                    title: 'Price Estimator',
                    color: Colors.orange,
                    onTap: () => Navigator.pushNamed(context, '/priceEstimator'),
                    tooltip: 'Price Estimator',
                  ),
                  FeatureCard(
                    icon: Icons.verified,
                    title: 'Land Verification',
                    color: Colors.purple,
                    onTap: () => Navigator.pushNamed(context, '/landVerification'),
                    tooltip: 'Land Verification',
                  ),
                  FeatureCard(
                    icon: Icons.agriculture,
                    title: 'Land Properties',
                    color: Colors.teal,
                    onTap: () => Navigator.pushNamed(context, '/landProperties'),
                    tooltip: 'Land Properties',
                  ),
                  FeatureCard(
                    icon: Icons.location_on,
                    title: 'Find Office',
                    color: Colors.red,
                    onTap: () => Navigator.pushNamed(context, '/findTehsilOffice'),
                    tooltip: 'Find Office',
                  ),
                  FeatureCard(
                    icon: Icons.add_business,
                    title: 'Add Land',
                    color: Colors.indigo,
                    onTap: () => Navigator.pushNamed(context, '/addLand'),
                    tooltip: 'Add New Land',
                  ),
                  FeatureCard(
                    icon: Icons.list_alt,
                    title: 'My Lands',
                    color: Colors.green,
                    onTap: () {
                      Navigator.pushNamed(context, '/myLands');
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  static const List<Map<String, dynamic>> _registrationOffices = [
    {'name': 'Pune Registration Office', 'lat': 18.5204, 'lng': 73.8567},
    {'name': 'Mumbai Registration Office', 'lat': 19.0760, 'lng': 72.8777},
    {'name': 'Nagpur Registration Office', 'lat': 21.1458, 'lng': 79.0882},
    {'name': 'Nashik Registration Office', 'lat': 19.9975, 'lng': 73.7898},
  ];

  void _showRegistrationOffices(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Find Registration Office'),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: Column(
            children: [
              const Icon(Icons.map, size: 50, color: Colors.blue),
              const SizedBox(height: 16),
              const Text(
                'Registration Offices in Maharashtra',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: _registrationOffices.length,
                  itemBuilder: (context, index) {
                    final office = _registrationOffices[index];
                    return ListTile(
                      leading: const Icon(Icons.location_on, color: Colors.red),
                      title: Text(office['name']),
                      subtitle: Text('Lat: ${office['lat']}, Lng: ${office['lng']}'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentListings(BuildContext context) {
    final List<Map<String, dynamic>> properties = [
      {
        'id': 1,
        'title': 'Agricultural Land in Pune',
        'size': '5 acres',
        'price': '₹5,00,00,000',
        'location': 'Pune, Maharashtra',
        'description': 'Fertile agricultural land with good irrigation facilities and road access.',
        'type': 'Agricultural',
        'posted': '2 days ago',
        'image': 'https://via.placeholder.com/200x120?text=Land+1',
      },
      {
        'id': 2,
        'title': 'Residential Plot in Mumbai',
        'size': '2400 sq.ft.',
        'price': '₹1,20,00,000',
        'location': 'Mumbai, Maharashtra',
        'description': 'Premium residential plot in developing area with all amenities nearby.',
        'type': 'Residential',
        'posted': '1 week ago',
        'image': 'https://via.placeholder.com/200x120?text=Land+2',
      },
      {
        'id': 3,
        'title': 'Commercial Land in Nagpur',
        'size': '1 acre',
        'price': '₹7,50,00,000',
        'location': 'Nagpur, Maharashtra',
        'description': 'Commercial land on main road with high visibility and heavy footfall.',
        'type': 'Commercial',
        'posted': '3 days ago',
        'image': 'https://via.placeholder.com/200x120?text=Land+3',
      },
      {
        'id': 4,
        'title': 'Farm Land in Nashik',
        'size': '10 acres',
        'price': '₹8,00,00,000',
        'location': 'Nashik, Maharashtra',
        'description': 'Excellent farm land with water source and ready for grape cultivation.',
        'type': 'Agricultural',
        'posted': '5 days ago',
        'image': 'https://via.placeholder.com/200x120?text=Land+4',
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Listings',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: properties.length,
              itemBuilder: (context, index) {
                final property = properties[index];
                return Container(
                  width: 200,
                  margin: const EdgeInsets.only(right: 16),
                  child: Card(
                    elevation: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                          child: Image.network(
                            property['image'],
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              height: 120,
                              color: Colors.grey[300],
                              child: const Icon(Icons.landscape, size: 40),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                property['title'],
                                style: const TextStyle(fontWeight: FontWeight.bold),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(property['size']),
                              const SizedBox(height: 4),
                              Text(
                                property['price'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 70, 159, 73),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agri Land Bridge'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              final currentMode = Theme.of(context).brightness == Brightness.dark
                  ? ThemeMode.light
                  : ThemeMode.dark;
              setThemeMode(currentMode);
            },
            tooltip: 'Toggle theme',
          ),
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () => _showLanguageDialog(context),
            tooltip: 'Change Language',
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu),
            itemBuilder: (context) => _buildMenuItems(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(context),
            _buildSearchSection(context),
            _buildFeaturesGrid(context),
            _buildRecentListings(context),
          ],
        ),
      ),
    );
  }
}