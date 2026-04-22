import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/carbon_intensity_model.dart';

abstract class CarbonIntensityDataSource {
  Future<CarbonIntensityModel> getCurrentIntensity();
  Future<List<CarbonIntensityModel>> getTodayIntensity();
}

class CarbonIntensityDataSourceImpl implements CarbonIntensityDataSource {
  static const _baseUrl = 'https://api.carbonintensity.org.uk';

  final http.Client client;

  const CarbonIntensityDataSourceImpl({required this.client});

  @override
  Future<CarbonIntensityModel> getCurrentIntensity() async {
    final data = await _httpGet('intensity');
    return CarbonIntensityModel.fromJson(data.first as Map<String, dynamic>);
  }

  @override
  Future<List<CarbonIntensityModel>> getTodayIntensity() async {
    final data = await _httpGet('intensity/date');
    return data
        .map((item) =>
            CarbonIntensityModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List> _httpGet(String path) async {
    final response = await client.get(
      Uri.parse('$_baseUrl/$path'),
      headers: {'Accept': 'application/json'},
    );
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return json['data'] as List;
  }
}
