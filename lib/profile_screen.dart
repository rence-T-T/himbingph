import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => ProfileScreenState();
}

class ProfileScreenState extends State<ProfileScreen> {
  User? user = FirebaseAuth.instance.currentUser;
  bool isEditing = false;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController.text = user?.displayName ?? '';
    emailController.text = user?.email ?? '';
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> updateProfile() async {
    try {
      if (nameController.text.trim().isNotEmpty) {
        await user?.updateDisplayName(nameController.text.trim());
      }
      if (passwordController.text.trim().isNotEmpty) {
        await user?.updatePassword(passwordController.text.trim());
      }
      await user?.reload();
      setState(() {
        user = FirebaseAuth.instance.currentUser;
        isEditing = false;
        passwordController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profile updated!')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Update failed. Please re-login and try again.')));
    }
  }

  void showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF2D2B55),
        title: Text('Delete Account', style: TextStyle(color: Colors.white)),
        content: Text(
          'This action is irreversible. Are you sure you want to delete your account?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await user?.delete();
                Navigator.pop(context);
              } catch (e) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Delete failed. Please re-login and try again.')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          SizedBox(height: 12),
          CircleAvatar(
            radius: 42,
            backgroundColor: Color(0xFF9B59B6).withOpacity(0.3),
            backgroundImage: user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
            child: user?.photoURL == null ? Icon(Icons.person, size: 42, color: Color(0xFF9B59B6)) : null,
          ),
          SizedBox(height: 12),
          Text(
            user?.displayName ?? 'User',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(user?.email ?? '', style: TextStyle(color: Colors.white54)),
          SizedBox(height: 28),
          if (isEditing) ...[
            buildField(nameController, 'Name', false),
            SizedBox(height: 12),
            buildField(emailController, 'Email (read only)', false, readOnly: true),
            SizedBox(height: 12),
            buildField(passwordController, 'New Password (optional)', true),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() {
                      isEditing = false;
                      passwordController.clear();
                    }),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.white38),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text('Cancel', style: TextStyle(color: Colors.white54)),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: updateProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF9B59B6),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text('Save Changes'),
                  ),
                ),
              ],
            ),
          ] else ...[
            buildOption(Icons.edit, 'Edit Profile', () => setState(() => isEditing = true), Color(0xFF9B59B6)),
            buildOption(Icons.notifications_outlined, 'Wind-Down Reminder', () {}, Colors.orangeAccent),
            buildOption(Icons.dark_mode, 'Dark Mode', () {}, Colors.blueAccent),
            SizedBox(height: 12),
            buildOption(Icons.logout, 'Sign Out', () async => await FirebaseAuth.instance.signOut(), Colors.white54),
            buildOption(Icons.delete_forever, 'Delete Account', showDeleteDialog, Colors.redAccent),
          ],
        ],
      ),
    );
  }

  Widget buildField(TextEditingController controller, String label, bool obscure, {bool readOnly = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      readOnly: readOnly,
      style: TextStyle(color: readOnly ? Colors.white38 : Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Color(0xFF2D2B55),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }

  Widget buildOption(IconData icon, String label, VoidCallback onTap, Color color) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Icon(icon, color: color),
            SizedBox(width: 16),
            Text(label, style: TextStyle(color: Colors.white)),
            Spacer(),
            Icon(Icons.chevron_right, color: Colors.white38),
          ],
        ),
      ),
    );
  }
}