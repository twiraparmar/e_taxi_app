import 'package:avees/app/splash_screen.dart';
import 'package:avees/ui/common/auth/auth_on_boarding_screen.dart';
import 'package:avees/ui/common/auth/create_user_screen.dart';
import 'package:avees/ui/common/auth/phone_auth_screen.dart';
import 'package:avees/ui/common/auth/verify_otp_screen.dart';
import 'package:avees/ui/common/chat/in_ride_chat_screen.dart';
import 'package:avees/ui/common/location_permission/location_permission_screen.dart';
import 'package:avees/ui/common/mode_switch/mode_switch_screen.dart';
import 'package:avees/ui/driver/home/driver_home_screen.dart';
import 'package:avees/ui/driver/vehicle_selection/driver_vehicle_selection_screen.dart';
import 'package:avees/ui/driver/verification/driver_verification_list_screen.dart';
import 'package:avees/ui/driver/verification/driving_license_screen.dart';
import 'package:avees/ui/driver/verification/vehicle_information_screen.dart';
import 'package:avees/ui/driver/verification/vehicle_photo_screen.dart';
import 'package:avees/ui/passenger/aid/aid_screen.dart';
import 'package:avees/ui/passenger/configuration/configuration_screen.dart';
import 'package:avees/ui/passenger/payment_method/payment_method_screen.dart';
import 'package:avees/ui/passenger/profile/passenger_profile_screen.dart';
import 'package:get/get.dart';

import '../ui/common/location_picker/location_picker_screen.dart';
import '../ui/driver/service_summary/service_summary_screen.dart';
import '../ui/driver/trip_history/driver_trip_details_screen.dart';
import '../ui/driver/trip_history/driver_trip_history_screen.dart';
import '../ui/driver/verification/basic_information_screen.dart';
import '../ui/driver/verification/soat_screen.dart';
import '../ui/driver/wallet/driver_wallet_screen.dart';
import '../ui/passenger/home/home_screen.dart';
import '../ui/passenger/place_autocomplete/address_selection_screen.dart';
import '../ui/passenger/trip_history/trip_details_screen.dart';
import '../ui/passenger/trip_history/trip_history_screen.dart';

class AppRoute {
  AppRoute._();

  static const String launcher = "/launcher";
  static const String authOnBoard = "/authOnBoard";
  static const String phoneAuth = "/phoneAuth";
  static const String verifyOtp = "/verifyOtp";
  static const String createUser = "/createUser";
  static const String locationPermission = "/locationPermission";
  static const String home = "/home";
  static const String passengerProfile = "/passengerProfile";
  static const String paymentMethod = "/paymentMethod";
  static const String aid = "/aid";
  static const String configuration = "/configuration";
  static const String driverVehicleSelection = "/driverVehicleSelection";
  static const String driverInfoVerificationList =
      "/driverInfoVerificationList";
  static const String driverBasicInfo = "/driverBasicInfo";
  static const String drivingLicenseInfo = "/drivingLicenseInfo";
  static const String soatInformation = "/soatInformation";
  static const String vehicleInformation = "/vehicleInformation";
  static const String vehiclePhoto = "/vehiclePhoto";
  static const String switchUserMode = "/switchUserMode";
  static const String driverHome = "/driverHome";
  static const String serviceSummary = "/serviceSummary";
  static const String addressSelection = "/addressSelection";
  static const String tripHistory = "/tripHistory";
  static const String tripDetails = "/tripDetails";
  static const String locationPicker = "/locationPicker";
  static const String driverTripHistory = "/driverTripHistory";
  static const String driverTripDetails = "/driverTripDetails";
  static const String driverWallet = "/driverWallet";
  static const String inRideChat = "/inRideChat";
}

var pages = [
  GetPage(
    name: AppRoute.launcher,
    transition: Transition.rightToLeft,
    page: () => SplashScreen(),
  ),
  GetPage(
    name: AppRoute.authOnBoard,
    transition: Transition.rightToLeft,
    page: () => AuthOnBoardingScreen(),
  ),
  GetPage(
    name: AppRoute.phoneAuth,
    transition: Transition.rightToLeft,
    page: () => PhoneAuthScreen(),
  ),
  GetPage(
    name: AppRoute.verifyOtp,
    transition: Transition.rightToLeft,
    page: () => VerifyOtpScreen(),
  ),
  GetPage(
    name: AppRoute.createUser,
    transition: Transition.rightToLeft,
    page: () => CreateUserScreen(),
  ),
  GetPage(
    name: AppRoute.locationPermission,
    transition: Transition.rightToLeft,
    page: () => LocationPermissionScreen(),
  ),
  GetPage(
    name: AppRoute.home,
    transition: Transition.rightToLeft,
    page: () => HomeScreen(),
  ),
  GetPage(
    name: AppRoute.passengerProfile,
    transition: Transition.rightToLeft,
    page: () => PassengerProfileScreen(),
  ),
  GetPage(
    name: AppRoute.paymentMethod,
    transition: Transition.rightToLeft,
    page: () => PaymentMethodScreen(),
  ),
  GetPage(
    name: AppRoute.aid,
    transition: Transition.rightToLeft,
    page: () => AidScreen(),
  ),
  GetPage(
    name: AppRoute.configuration,
    transition: Transition.rightToLeft,
    page: () => ConfigurationScreen(),
  ),
  GetPage(
    name: AppRoute.driverVehicleSelection,
    transition: Transition.rightToLeft,
    page: () => DriverVehicleSelectionScreen(),
  ),
  GetPage(
    name: AppRoute.driverInfoVerificationList,
    transition: Transition.rightToLeft,
    page: () => DriverVerificationListScreen(),
  ),
  GetPage(
    name: AppRoute.driverBasicInfo,
    transition: Transition.rightToLeft,
    page: () => BasicInformationScreen(),
  ),
  GetPage(
    name: AppRoute.drivingLicenseInfo,
    transition: Transition.rightToLeft,
    page: () => DrivingLicenseScreen(),
  ),
  GetPage(
    name: AppRoute.soatInformation,
    transition: Transition.rightToLeft,
    page: () => SoatScreen(),
  ),
  GetPage(
    name: AppRoute.vehicleInformation,
    transition: Transition.rightToLeft,
    page: () => VehicleInformationScreen(),
  ),
  GetPage(
    name: AppRoute.vehiclePhoto,
    transition: Transition.rightToLeft,
    page: () => VehiclePhotoScreen(),
  ),
  GetPage(
    name: AppRoute.switchUserMode,
    transition: Transition.rightToLeft,
    page: () => ModeSwitchScreen(),
  ),
  GetPage(
    name: AppRoute.driverHome,
    transition: Transition.rightToLeft,
    page: () => DriverHomeScreen(),
  ),
  GetPage(
    name: AppRoute.serviceSummary,
    transition: Transition.rightToLeft,
    page: () => ServiceSummaryScreen(),
  ),
  GetPage(
    name: AppRoute.addressSelection,
    transition: Transition.rightToLeft,
    page: () => AddressSelectionScreen(),
  ),
  GetPage(
    name: AppRoute.tripHistory,
    transition: Transition.rightToLeft,
    page: () => TripHistoryScreen(),
  ),
  GetPage(
    name: AppRoute.tripDetails,
    transition: Transition.rightToLeft,
    page: () => TripDetailsScreen(),
  ),
  GetPage(
    name: AppRoute.locationPicker,
    transition: Transition.rightToLeft,
    page: () => LocationPickerScreen(),
  ),
  GetPage(
    name: AppRoute.driverTripHistory,
    transition: Transition.rightToLeft,
    page: () => DriverTripHistoryScreen(),
  ),
  GetPage(
    name: AppRoute.driverTripDetails,
    transition: Transition.rightToLeft,
    page: () => DriverTripDetailsScreen(),
  ),
  GetPage(
    name: AppRoute.driverWallet,
    transition: Transition.rightToLeft,
    page: () => DriverWalletScreen(),
  ),
  GetPage(
    name: AppRoute.inRideChat,
    transition: Transition.rightToLeft,
    page: () => InRideChatScreen(),
  ),
];
