import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDarkTheme;
  final ValueChanged<bool> onThemeChanged;

  const SettingsScreen({
    super.key,
    required this.isDarkTheme,
    required this.onThemeChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool isDarkTheme;

  @override
  void initState() {
    super.initState();
    isDarkTheme = widget.isDarkTheme;
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    // Load theme
    final savedTheme = prefs.getBool("isDarkTheme");
    if (savedTheme != null) {
      setState(() {
        isDarkTheme = savedTheme;
      });
      widget.onThemeChanged(savedTheme);
    }

    // Load language
    final langCode = prefs.getString("languageCode");
    if (langCode != null) {
      context.setLocale(Locale(langCode));
    }
  }

  Future<void> _saveTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isDarkTheme", value);
  }

  Future<void> _saveLanguage(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("languageCode", locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "settings".tr(),
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          // User info
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage("assets/profileImage.png"),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "profile_name".tr(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "profile_phone".tr(),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 20,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
          const Divider(),

          Expanded(
            child: ListView(
              children: [
                // Dark mode toggle
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.deepPurpleAccent,
                    child: Icon(Icons.dark_mode_sharp, color: Colors.white),
                  ),
                  title: Text(
                    "dark_mode".tr(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: Switch(
                    value: isDarkTheme,
                    onChanged: (value) {
                      setState(() => isDarkTheme = value);
                      widget.onThemeChanged(value);
                      _saveTheme(value); // Save preference
                    },
                  ),
                ),

                _buildSettingsTile(
                  Icons.notifications,
                  Colors.red,
                  "notifications".tr(),
                ),
                _buildSettingsTile(Icons.lock, Colors.yellow, "privacy".tr()),
                _buildSettingsTile(
                  Icons.security_outlined,
                  Colors.blue,
                  "security".tr(),
                ),
                _buildSettingsTile(Icons.settings, Colors.green, "main".tr()),
                _buildSettingsTile(
                  Icons.color_lens,
                  Colors.purple,
                  "appearance".tr(),
                ),

                // Language switch
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.teal.withOpacity(0.1),
                    child: const Icon(Icons.language, color: Colors.teal),
                  ),
                  title: Text(
                    "language".tr(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    context.locale.languageCode == 'en' ? "English" : "العربية",
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                    color: Colors.grey,
                  ),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              leading: const Icon(Icons.language),
                              title: const Text("English"),
                              onTap: () {
                                context.setLocale(const Locale('en'));
                                _saveLanguage(const Locale('en'));
                                Navigator.pop(context);
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.language),
                              title: const Text("العربية"),
                              onTap: () {
                                context.setLocale(const Locale('ar'));
                                _saveLanguage(const Locale('ar'));
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),

                _buildSettingsTile(
                  Icons.chat_bubble,
                  Colors.indigo,
                  "ask_question".tr(),
                ),
                _buildSettingsTile(Icons.menu_book, Colors.pink, "faq".tr()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildSettingsTile(IconData icon, Color bgColor, String title) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: bgColor.withOpacity(0.1),
        child: Icon(icon, color: bgColor),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
        color: Colors.grey,
      ),
      onTap: () {},
    );
  }
}
