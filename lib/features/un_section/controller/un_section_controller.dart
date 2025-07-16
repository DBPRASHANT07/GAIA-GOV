import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UnSectionController extends GetxController {
  final leaders = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    fetchLeaders();
    super.onInit();
  }

  void fetchLeaders() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('leaders').get();

      leaders.assignAll(
        snapshot.docs.map((doc) {
          final data = doc.data();

          final name = data['name'] ?? '';
          final imageUrl = data['image'] ?? '';
          final position = data['role'] ?? '';
          final country = data['country'] ?? '';

          final int posVotes = _parseToInt(data['totalPositiveVote']);
          final int negVotes = _parseToInt(data['totalNegetiveVote']);

          final votes = [
            ...List.filled(posVotes, 1),
            ...List.filled(negVotes, -1),
          ];

          print("🟢 $name => +$posVotes 🔴 -$negVotes => votes=$votes");

          return {
            'name': name,
            'imageUrl': imageUrl,
            'position': position,
            'country': country,
            'votes': votes,
          };
        }).toList(),
      );
    } catch (e) {
      print('❌ Error fetching leaders: $e');
    }
  }

  int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}
