import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;

class CloudinaryService {
  static const String cloudName = "dlsozvcjf";  // استبدلها باسم السحابة الخاصة بك
  static const String uploadPreset = "product";  // استبدلها بـ upload preset الخاص بك

  static Future<String?> uploadImage(File imageFile) async {
    try {
      final url = Uri.parse('https://api.cloudinary.com/v1_1/<cloud_name>/upload');

      final request = http.MultipartRequest('POST', url)
        ..fields['upload_preset'] = uploadPreset
        ..files.add(await http.MultipartFile.fromPath('file', imageFile.path));
        
      final response = await request.send();

      if (response.statusCode == 200) {
        // String imageUrl = response.data['secure_url'];
        final responseData = await response.stream.toBytes();
        final responseString = String.fromCharCodes(responseData);
        final jsonMap = jsonDecode(responseString);

        log('::::::::: Json Data: $jsonMap');
        final imageUrl = jsonMap['secure_url'];
        log("✅ Uploaded Image URL: $imageUrl");
        return imageUrl;
      } else {
        log("❌ Upload failed: ${response.reasonPhrase}");
        return null;
      }
    } catch (e) {
      log("⚠️ Error uploading image: $e");
      return null;
    }
  }
}
