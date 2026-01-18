// // import 'package:google_generative_ai/google_generative_ai.dart';
// //
// // class GeminiService {
// //   // ⚠️ REPLACE WITH YOUR ACTUAL KEY
// //   static const String _apiKey = 'AIzaSyBz5JAsQ8CUX29GmqH6wFlJolrIWo28XAY';
// //
// //   final GenerativeModel _model;
// //
// //   GeminiService()
// //       : _model = GenerativeModel(
// //     model:  'gemini-1.0-pro', // Fast and cheap model
// //     apiKey: _apiKey,
// //   );
// //
// //   Future<String> generateRecipe(String ingredients) async {
// //     final prompt = '''
// //       I have these ingredients: $ingredients.
// //       Suggest a delicious recipe I can cook.
// //
// //       Please format the response nicely with:
// //       1. A Fun Title (with an emoji)
// //       2. List of Ingredients (mark which ones I used)
// //       3. Step-by-step Instructions
// //       4. A section called "Missing Ingredients" listing items I might need to buy from the store.
// //
// //       Keep it concise and helpful.
// //     ''';
// //
// //     try {
// //       final content = [Content.text(prompt)];
// //       final response = await _model.generateContent(content);
// //       return response.text ?? "Sorry, I couldn't think of a recipe right now!";
// //     } catch (e) {
// //       return "Error: Unable to connect to the Smart Chef. ($e)";
// //     }
// //   }
// // }
// ///////////////////////////////////////////////////////////////////////////////////////////
//
//
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class OpenRouterService {
//   static const String _apiKey = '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'; // ← Paste your key here
//   static const String _appId = 'smart_chef_app'; // Any name for your app
//
//   Future<String> generateRecipe(String ingredients) async {
//     final prompt = '''
//       I have these ingredients: $ingredients.
//       Suggest a delicious recipe I can cook.
//
//       Please format the response nicely with:
//       1. A Fun Title (with an emoji)
//       2. List of Ingredients (mark which ones I used)
//       3. Step-by-step Instructions
//       4. A section called "Missing Ingredients" listing items I might need to buy from the store.
//
//       Keep it concise and helpful.
//     ''';
//
//     try {
//       final response = await http.post(
//         Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
//         headers: {
//           'Authorization': 'Bearer $_apiKey',
//           'HTTP-Referer': 'https://your-app.com', // Can be fake, e.g., 'https://smartchef.app'
//           'X-Title': _appId,
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode({
//           'model': 'mistralai/mistral-7b-instruct:free', // ✅ Free model!
//           'messages': [
//             {'role': 'user', 'content': prompt}
//           ],
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         return data['choices'][0]['message']['content'] ?? "No recipe generated.";
//       } else {
//         final error = jsonDecode(response.body);
//         return "Error: ${error['error']['message'] ?? 'Unknown error'}";
//       }
//     } catch (e) {
//       return "Network error: $e";
//     }
//   }
// }

////////////////////////////////////////////////////////////////////////////////////
import 'package:http/http.dart' as http;
import 'dart:convert';

class OpenRouterService {
  // ⚠️ Keep your API Key here
  static const String _apiKey = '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';
  static const String _appId = 'smart_chef_app';

  Future<Map<String, dynamic>> generateRecipe(String ingredients) async {
    // We strictly ask for JSON format so we can build a UI from it
    final prompt = '''
      You are a professional chef. I have these ingredients: $ingredients.
      Create a recipe using them.
      
      CRITICAL: You must output ONLY valid JSON. No chatting, no markdown, no intro text.
      
      Use this exact JSON structure:
      {
        "title": "Recipe Name",
        "prep_time": "e.g. 15 mins",
        "calories": "e.g. 450 kcal",
        "ingredients": [
          {"item": "Ingredient Name", "amount": "Quantity", "is_missing": false} 
        ],
        "instructions": ["Step 1", "Step 2", "Step 3"],
        "chef_tip": "A short pro tip."
      }
      
      If an ingredient is necessary but not in my list, set "is_missing" to true.
    ''';

    try {
      final response = await http.post(
        Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'HTTP-Referer': 'https://smartchef.app',
          'X-Title': _appId,
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'mistralai/mistral-7b-instruct:free',
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String content = data['choices'][0]['message']['content'];

        // Cleanup: Sometimes AI adds "Here is the JSON" text. We clean it.
        final startIndex = content.indexOf('{');
        final endIndex = content.lastIndexOf('}');
        if (startIndex != -1 && endIndex != -1) {
          content = content.substring(startIndex, endIndex + 1);
        }

        return jsonDecode(content); // Return structured Map
      } else {
        throw "Server Error: ${response.statusCode}";
      }
    } catch (e) {
      throw "Failed to generate recipe: $e";
    }
  }
}