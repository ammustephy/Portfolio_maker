import 'package:airotrack/core/network/api_client.dart';

abstract class PortfolioRemoteDataSource {
  Future<Map<String, dynamic>> enqueueAiGenerationJob(Map<String, dynamic> promptData);
  Future<Map<String, dynamic>> pollAiJobStatus(String jobId);
  Future<Map<String, dynamic>> verifyPaymentWebhook(Map<String, dynamic> paymentPayload);
  Future<Map<String, dynamic>> exportPortfolioZip(String portfolioId);
  Future<Map<String, dynamic>> exportResumePdf(String portfolioId);
}

class PortfolioRemoteDataSourceImpl implements PortfolioRemoteDataSource {
  final ApiClient apiClient;

  PortfolioRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<Map<String, dynamic>> enqueueAiGenerationJob(Map<String, dynamic> promptData) async {
    return await apiClient.post('/ai/generate-job', promptData);
  }

  @override
  Future<Map<String, dynamic>> pollAiJobStatus(String jobId) async {
    return await apiClient.get('/ai/jobs/$jobId');
  }

  @override
  Future<Map<String, dynamic>> verifyPaymentWebhook(Map<String, dynamic> paymentPayload) async {
    return await apiClient.post('/payments/verify', paymentPayload);
  }

  @override
  Future<Map<String, dynamic>> exportPortfolioZip(String portfolioId) async {
    return await apiClient.post('/portfolios/$portfolioId/export/html', {});
  }

  @override
  Future<Map<String, dynamic>> exportResumePdf(String portfolioId) async {
    return await apiClient.post('/portfolios/$portfolioId/export/pdf', {});
  }
}
