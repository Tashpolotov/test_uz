import 'dart:math';

/// Mock API service that simulates image generation
class MockApiService {
  final Random _random = Random();
  
  /// List of placeholder image filenames (without path)
  /// NOTE: Add your images to assets/images/ folder
  /// For example: image1.jpg, image2.png, etc.
  final List<String> _placeholderImages = [
    'candles-9874140_1280.jpg',
    'duck-9868154_1280.jpg',
    'grill-8434113_1280.jpg',
    'inside-dandlion-9865287_1280.jpg',
    'snail-9868046_1280.jpg',
  ];

  /// Simulates image generation with a delay and 50% error rate
  /// 
  /// Returns an image filename if successful
  /// Throws an exception if generation fails (~50% chance)
  Future<String> generate(String prompt) async {
    // Simulate network delay (2-3 seconds)
    final delaySeconds = 2 + _random.nextDouble();
    await Future.delayed(Duration(milliseconds: (delaySeconds * 1000).toInt()));
    
    // ~50% chance of error
    if (_random.nextBool()) {
      throw Exception('Generation failed. Please try again.');
    }
    
    // Return a random placeholder image filename
    return _placeholderImages[_random.nextInt(_placeholderImages.length)];
  }
}

