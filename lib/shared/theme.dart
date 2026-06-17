import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Gradient utama (hijau)
const LinearGradient primaryGradient = LinearGradient(
  colors: [Color(0xFF3E7C47), Color(0xFF2F5D36)],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

// Warna utama SiPilah
const Color primaryColor = Color(0xFF3E7C47);
const Color secondaryColor = Color(0xFFD9F99D); // hijau muda
const Color darkGreenColor = Color(0xFF2F5D36);
const Color lightGreenColor = Color(0xFFB7E4C7);

const Color whiteColor = Color(0xFFFFFFFF);
const Color greyColor = Color(0xFF878F95);

// 🔤 Font weight
const FontWeight weightBold = FontWeight.bold;
const FontWeight weightNormal = FontWeight.normal;
const FontWeight weightMedium = FontWeight.w500;
const FontWeight weightSemiBold = FontWeight.w600;
const FontWeight weightLight = FontWeight.w300;

// 🔤 Text styles
TextStyle opensansTextStyle = GoogleFonts.openSans(
  fontSize: 16,
);

TextStyle latoTextStyle = GoogleFonts.lato(
  fontSize: 16,
);