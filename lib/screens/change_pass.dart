import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  static String routeName = "/change_pass";

  @override
  State<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState
    extends State<ChangePasswordScreen> {
  final oldPassController = TextEditingController();
  final newPassController = TextEditingController();
  final confirmPassController = TextEditingController();

  bool loading = false;

  /// PASSWORD VISIBILITY
  bool oldVisible = false;
  bool newVisible = false;
  bool confirmVisible = false;

  Future<void> updatePassword() async {
    if (newPassController.text !=
        confirmPassController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("New passwords do not match"),
        ),
      );
      return;
    }

    setState(() => loading = true);

    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user == null || user.email == null) return;

      AuthCredential credential =
      EmailAuthProvider.credential(
        email: user.email!,
        password: oldPassController.text.trim(),
      );

      await user.reauthenticateWithCredential(
        credential,
      );

      await user.updatePassword(
        newPassController.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Password updated successfully",
          ),
        ),
      );

      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      String msg = "Something went wrong";

      if (e.code == "wrong-password") {
        msg = "Current password is incorrect";
      } else if (e.code == "weak-password") {
        msg = "Password is too weak";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }

    setState(() => loading = false);
  }

  /// CUSTOM TEXTFIELD
  Widget customField({
    required String label,
    required TextEditingController controller,
    required bool visible,
    required VoidCallback onTap,
  }) {
    return TextField(
      controller: controller,
      obscureText: !visible,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
      ),
      decoration: InputDecoration(
        labelText: label,

        labelStyle: const TextStyle(
          color: Colors.deepPurple,
          fontWeight: FontWeight.w600,
        ),

        filled: true,
        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(
            color: Colors.deepPurple.shade100,
            width: 1.5,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: Colors.deepPurple,
            width: 2,
          ),
        ),

        suffixIcon: IconButton(
          icon: Icon(
            visible
                ? Icons.visibility
                : Icons.visibility_off,
            color: Colors.deepPurple,
          ),
          onPressed: onTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F0FF),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.deepPurple,

        title: const Text(
          "Change Password",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        iconTheme:
        const IconThemeData(color: Colors.white),
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(
                    0.12,
                  ),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Center(
                  child: CircleAvatar(
                    radius: 38,
                    backgroundColor:
                    Color(0xffEEE6FF),
                    child: Icon(
                      Icons.lock_reset_rounded,
                      size: 40,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Center(
                  child: Text(
                    "Update Your Password",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                const Center(
                  child: Text(
                    "Create a strong and secure password",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                customField(
                  label: "Current Password",
                  controller: oldPassController,
                  visible: oldVisible,
                  onTap: () {
                    setState(() {
                      oldVisible = !oldVisible;
                    });
                  },
                ),

                const SizedBox(height: 18),

                customField(
                  label: "New Password",
                  controller: newPassController,
                  visible: newVisible,
                  onTap: () {
                    setState(() {
                      newVisible = !newVisible;
                    });
                  },
                ),

                const SizedBox(height: 18),

                customField(
                  label: "Confirm Password",
                  controller:
                  confirmPassController,
                  visible: confirmVisible,
                  onTap: () {
                    setState(() {
                      confirmVisible =
                      !confirmVisible;
                    });
                  },
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: ElevatedButton(
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      Colors.deepPurple,

                      foregroundColor:
                      Colors.white,

                      elevation: 6,

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                          18,
                        ),
                      ),
                    ),

                    onPressed:
                    loading
                        ? null
                        : updatePassword,

                    child: loading
                        ? const SizedBox(
                      height: 24,
                      width: 24,
                      child:
                      CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    )
                        : const Text(
                      "Update Password",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight:
                        FontWeight.bold,
                        letterSpacing: 0.5,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}