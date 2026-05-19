import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/dio_client.dart';
import '../../shared/models/profile_model.dart';

final profileServiceProvider = Provider((ref) => ProfileService(
      ref.watch(dioProvider),
    ));

class ProfileService {
  final Dio _dio;

  ProfileService(this._dio);

  Future<ProfileModel?> getMyProfile() async {
    try {
      final response = await _dio.get('/profile');
      if (response.statusCode == 200 && response.data != null) {
        return ProfileModel.fromJson(response.data);
      }
    } catch (e) {
      print('Get profile error: $e');
    }
    return null;
  }

  Future<ProfileModel?> updateProfile({
    required String displayName,
    String? bio,
    String? location,
    String? lookingFor,
    String? role,
  }) async {
    try {
      final response = await _dio.post('/profile', data: {
        'displayName': displayName,
        'bio': bio,
        'location': location,
        'lookingFor': lookingFor,
        'role': role,
      });

      if (response.statusCode == 200) {
        return ProfileModel.fromJson(response.data);
      }
    } catch (e) {
      print('Update profile error: $e');
    }
    return null;
  }

  Future<List<ProfileModel>> getDiscoverProfiles() async {
    try {
      final response = await _dio.get('/profiles');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ProfileModel.fromJson(json)).toList();
      }
    } catch (e) {
      print('Get discover profiles error: $e');
    }
    return [];
  }
}
