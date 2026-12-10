import 'package:app_rent/views/login_views.dart';
import 'package:flutter/material.dart';
import 'package:app_rent/constans.dart';

void main() {
  runApp(const RegisterViews());
}

class RegisterViews extends StatelessWidget {
  const RegisterViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE5E5E5),
      body: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Buat Akun",
                style: textTextStyle.copyWith(fontSize: 30, fontWeight: bold),
              ),
              SizedBox(height: 11),
              Text(
                "Temukan Alat Berat sesuai kebutuhan Anda",
                style: secondaryTextStyle.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 104),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Nama Lengkap",
                    style: textTextStyle.copyWith(
                      fontSize: 12,
                      fontWeight: bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: whiteColor,
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Nama Lengkap",
                        hintStyle: textTextStyle.copyWith(
                          fontSize: 12,
                          color: textColor.withOpacity(0.6),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 17,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Email",
                    style: textTextStyle.copyWith(
                      fontSize: 12,
                      fontWeight: bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: whiteColor,
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "email@gmail.com",
                        hintStyle: textTextStyle.copyWith(
                          fontSize: 12,
                          color: textColor.withOpacity(0.6),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 17,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Password",
                    style: textTextStyle.copyWith(
                      fontSize: 12,
                      fontWeight: bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: whiteColor,
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "**********",
                        hintStyle: textTextStyle.copyWith(
                          fontSize: 12,
                          color: textColor.withOpacity(0.6),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 17,
                        ),
                        suffixIcon: Icon(Icons.visibility_off_outlined),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: buttonColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      SizedBox(width: 15),
                      Text(
                        "Ingatkan saya",
                        style: greyTextStyle.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  Text(
                    "Lupa password ?",
                    style: textTextStyle.copyWith(fontSize: 12),
                  ),
                ],
              ),
              SizedBox(height: 32),
              Container(
                width: double.infinity,
                height: 50,
                margin: EdgeInsets.symmetric(horizontal: 25),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryButtonColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        6,
                      ), // ubah angka untuk atur radius
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    "SIGN UP",
                    style: whiteTextStyle.copyWith(fontWeight: bold),
                  ),
                ),
              ),
              // Container(
              //   width: double.infinity,
              //   height: 50,
              //   margin: EdgeInsets.symmetric(horizontal: 25, vertical: 19),
              //   child: ElevatedButton(
              //     style: ElevatedButton.styleFrom(backgroundColor: buttonColor),
              //      shape: RoundedRectangleBorder(
              //              borderRadius: BorderRadius.circular(
              //                6,
              //              ), // ubah angka untuk atur radius
              //            ),
              //     onPressed: () {},
              //     child: Row(
              //       mainAxisAlignment: MainAxisAlignment.center,
              //       children: [
              //         Image.network(
              //           "https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/1200px-Google_%22G%22_logo.svg.png",
              //           height: 20,
              //         ),
              //         SizedBox(width: 12),
              //         Text(
              //           "SIGN IN WITH GOOGLE",
              //           style: textTextStyle.copyWith(fontWeight: bold),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              SizedBox(height: 11),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Anda sudah memiliki akun?",
                    style: secondaryTextStyle.copyWith(fontSize: 12),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Arahkan ke halaman Register
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginViews()),
                      );
                    },
                    child: Text(
                      "   Login",
                      style: secondaryTextStyle.copyWith(fontSize: 12),
                    ),
                  ),
                  // Text(
                  //   "Register",
                  //   style: secondaryTextStyle.copyWith(fontSize: 12),
                  // ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
