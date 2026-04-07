import 'dart:developer';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';

import 'storage_utility.dart';

class UserPreferences {
  // Secure storage for tokens
  static const _secureStorage = FlutterSecureStorage();

  // Local storage for non-sensitive data
  final AppLocalStorage _storage = AppLocalStorage.instance();

  // --------------------------
  // FIRST TIME APP OPEN (UI ONLY)
  // --------------------------

  Future<void> setIsFirstTime(bool value) async {
    await _storage.writeData('isFirstTime', value);
  }

  Future<void> setIsFirstTimeIfNull() async {
    await _storage.writeDataIfNull('isFirstTime', true);
  }

  Future<bool> getIsFirstTime() async {
    return _storage.readData<bool>('isFirstTime') ?? true;
  }

  // --------------------------
  // AUTH TOKENS (SECURE STORAGE)
  // --------------------------

  Future<void> saveTokens(TokenModel token) async {
    await _secureStorage.write(key: "accessToken", value: token.accessToken);
    //   await _secureStorage.write(key: "refreshToken", value: token.refreshToken);

    log("ðŸ” Access Token Saved --> ${token.accessToken}");
    //   log("ðŸ” Refresh Token Saved --> ${token.refreshToken}");
  }

  Future<String?> getAccessToken() async {
    try {
      return await _secureStorage.read(key: "accessToken");
    } on PlatformException catch (e) {
      log("Error reading access token: $e");
      await removeTokens();
      return null;
    } catch (e) {
      log("Unexpected error reading access token: $e");
      return null;
    }
  }

  Future<String?> getRefreshToken() async {
    try {
      return await _secureStorage.read(key: "refreshToken");
    } on PlatformException catch (e) {
      log("Error reading refresh token: $e");
      await removeTokens();
      return null;
    } catch (e) {
      log("Unexpected error reading refresh token: $e");
      return null;
    }
  }

  Future<void> removeTokens() async {
    await _secureStorage.delete(key: "accessToken");
    await _secureStorage.delete(key: "refreshToken");
  }

  // --------------------------
  // DEVICE TOKENS (NOT SENSITIVE)
  // --------------------------

  Future<void> setDeviceToken(List<String> tokens) async {
    await _storage.writeData('device_token', tokens);
    log("ðŸ“± Device Token Saved --> $tokens");
  }

  Future<List<String>?> getDeviceToken() async {
    return _storage.readData<List<dynamic>>('device_token')?.cast<String>();
  }

  Future<void> removeDeviceToken() async {
    await _storage.removeData('device_token');
  }

  // --------------------------
  // HEADERS FOR API
  // --------------------------

  Future<Map<String, String>> getHeader() async {
    final token = await getAccessToken();
    return {
      if (token != null) "Authorization": "Bearer $token",
      "Content-Type": "application/json",
      "Accept": "application/json",
    };
  }

  // --------------------------
  // LEGACY STORAGE: ROLE, SHELTER
  // --------------------------

  Future<void> saveRole(String role) async {
    await _storage.writeData('role', role);
    log("👤 User Role Saved --> $role");
  }

  Future<String?> getRole() async {
    return _storage.readData<String>('role');
  }

  String? getRoleSync() {
    return _storage.readData<String>('role');
  }

  Future<void> removeRole() async {
    await _storage.removeData('role');
  }

  Future<void> setUserId(String id) async {
    await _storage.writeData('user_id', id);
  }

  Future<String?> getUserId() async {
    return _storage.readData<String>('user_id');
  }

  Future<void> setUserName(String name) async {
    await _storage.writeData('user_name', name);
  }

  Future<String?> getUserName() async {
    return _storage.readData<String>('user_name');
  }

  // --------------------------
  // DRIVER & SINGLE DRIVER STORAGE
  // --------------------------

  Future<void> setDriverId(String id) async {
    await _storage.writeData('driver_id', id);
  }

  Future<String?> getDriverId() async {
    return _storage.readData<String>('driver_id');
  }

  Future<void> setDriverName(String name) async {
    await _storage.writeData('driver_name', name);
  }

  Future<String?> getDriverName() async {
    return _storage.readData<String>('driver_name');
  }

  Future<void> setDriverEmail(String email) async {
    await _storage.writeData('driver_email', email);
  }

  Future<String?> getDriverEmail() async {
    return _storage.readData<String>('driver_email');
  }

  Future<void> setDriverPhone(String phone) async {
    await _storage.writeData('driver_phone', phone);
  }

  Future<String?> getDriverPhone() async {
    return _storage.readData<String>('driver_phone');
  }

  Future<void> setDriverImage(String image) async {
    await _storage.writeData('driver_image', image);
  }

  Future<String?> getDriverImage() async {
    return _storage.readData<String>('driver_image');
  }

  Future<void> setDriverStatus(bool status) async {
    await _storage.writeData('driver_status', status);
  }

  Future<bool> getDriverStatus() async {
    return _storage.readData<bool>('driver_status') ?? false;
  }

  // --------------------------
  // USER ROLE (Customer, Company Driver, Single Driver)
  // --------------------------

  Future<void> setSelectedRole(String role) async {
    await _storage.writeData('selected_role', role);
    log("ðŸ‘¤ Selected Role Saved --> $role");
  }

  Future<String?> getSelectedRole() async {
    return _storage.readData<String>('selected_role');
  }

  Future<void> removeSelectedRole() async {
    await _storage.removeData('selected_role');
  }

  Future<void> clearSelectedUser() async {
    await _storage.removeData("user_name");
    await _storage.removeData("user_id");
  }

  // --------------------------
  // CLEAR ALL USER DATA
  // --------------------------

  Future<void> clearAll() async {
    final isFirst = await getIsFirstTime();
    await removeRole();
    await removeSelectedRole();
    await _storage.clearAll();
    await removeTokens();
    await removeDeviceToken();

    // Keep onboarding state
    await setIsFirstTime(isFirst);
  }

  //------------------------------------ Notification Management ------------------------------------//

  // -- Set user managed notifications flag
  Future<void> setUserManagedNotifications(bool value) async {
    await _storage.writeData('user_managed_notifications', value);
    log("User Managed Notifications: $value");
  }

  // -- Get user managed notifications flag
  Future<bool> getUserManagedNotifications() async {
    return _storage.readData<bool>('user_managed_notifications') ?? false;
  }

  // -- Remove user managed notifications flag
  Future<void> removeUserManagedNotifications() async {
    await _storage.removeData('user_managed_notifications');
    log("User Managed Notifications Removed");
  }

  // --------------------------
  // LANGUAGE SETTINGS
  Future<String> getLanguage() async {
    final box = GetStorage();
    return box.read('language') ?? 'en';
  }

  Future<void> setLanguage(String language) async {
    final box = GetStorage();
    await box.write('language', language);
  }

  //-------------Set trip id------------------
  Future<void> setTripId(String id) async {
    await _storage.writeData('trip_id', id);
    log("Trip ID Set: $id");
  }

  Future<String?> getTripId() async {
    return _storage.readData<String>('trip_id');
  }

  Future<void> removeTripId() async {
    await _storage.removeData('trip_id');
  }

  // --------------------------
  // BID SHOW SWITCH
  // --------------------------

  Future<void> setBidShowSwitch(bool value) async {
    await _storage.writeData('bidShowSwitch', value);
  }

  bool getBidShowSwitch() {
    return _storage.readData<bool>('bidShowSwitch') ?? false;
  }
}
