import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UnSectionController extends GetxController {
  final leaders = <Map<String, dynamic>>[].obs;
  final currentSupportId = ''.obs;
  final isVoting = false.obs;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    _bindUserSupportStream();
    _bindLeaderStream();
    fetchUserSupport();
    super.onInit();
  }

  void _bindLeaderStream() {
    firestore.collection('leaders').snapshots().listen((leaderSnapshot) {
      for (final doc in leaderSnapshot.docs) {
        final data = doc.data();
        final id = doc.id;

        firestore
            .collection('leaders')
            .doc(id)
            .collection('votes')
            .orderBy('timestamp')
            .snapshots()
            .listen((voteSnapshot) {
              print("#################################");
              final List<int> votes =
                  voteSnapshot.docs
                      .map((v) => _parseToInt(v['value']))
                      .toList();

              final index = leaders.indexWhere((l) => l['id'] == id);
              final updatedLeader = {
                'id': id,
                'name': data['name'] ?? '',
                'imageUrl': data['image'] ?? '',
                'position': data['role'] ?? '',
                'country': data['country'] ?? '',
                'votes': votes,
              };

              if (index != -1) {
                leaders[index] = updatedLeader;
                leaders.refresh(); // trigger UI update
              } else {
                leaders.add(updatedLeader);
              }
            });
      }
    });
  }

  void fetchUserSupport() async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return;

      final doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (doc.exists) {
        currentSupportId.value = doc['mysupport'] ?? '';
      }
    } catch (e) {
      print('❌ Error fetching user support: $e');
    }
  }

  // Future<void> voteForLeader(String newLeaderId) async {
  //   final uid = FirebaseAuth.instance.currentUser?.uid;
  //   if (uid == null || newLeaderId.isEmpty) return;

  //   if (isVoting.value) return;
  //   isVoting.value = true;

  //   final userRef = firestore.collection('users').doc(uid);
  //   final userSnapshot = await userRef.get();
  //   final oldSupportId = userSnapshot.data()?['mysupport'];
  //   final now = DateTime.now();

  //   try {
  //     if (oldSupportId == null || oldSupportId == '') {
  //       // ✅ First time voting
  //       await firestore
  //           .collection('leaders')
  //           .doc(newLeaderId)
  //           .collection('votes')
  //           .add({'value': 1, 'timestamp': now});

  //       await userRef.update({
  //         'mysupport': newLeaderId,
  //         'votedAt': now.toIso8601String(),
  //       });

  //       currentSupportId.value = newLeaderId;
  //     } else if (oldSupportId != newLeaderId) {
  //       // ✅ Changing vote
  //       await firestore
  //           .collection('leaders')
  //           .doc(oldSupportId)
  //           .collection('votes')
  //           .add({'value': -1, 'timestamp': now});

  //       await firestore
  //           .collection('leaders')
  //           .doc(newLeaderId)
  //           .collection('votes')
  //           .add({'value': 1, 'timestamp': now});

  //       await userRef.update({
  //         'mysupport': newLeaderId,
  //         'votedAt': now.toIso8601String(),
  //       });

  //       currentSupportId.value = newLeaderId;
  //     } else {
  //       // Already voted this leader
  //       print("⚠️ User already voted for this leader");
  //     }
  //   } catch (e) {
  //     print('❌ Error during voting: $e');
  //   } finally {
  //     isVoting.value = false;
  //   }
  // }

  Future<void> voteForLeader(String newLeaderId) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || newLeaderId.isEmpty) return;

    if (isVoting.value) return;
    isVoting.value = true;

    final userRef = firestore.collection('users').doc(uid);
    final now = DateTime.now();
    final oldSupportId = currentSupportId.value;

    try {
      if (oldSupportId.isEmpty) {
        // ✅ First-time vote
        await firestore
            .collection('leaders')
            .doc(newLeaderId)
            .collection('votes')
            .add({'value': 1, 'timestamp': now});

        await userRef.update({
          'mysupport': newLeaderId,
          'votedAt': now.toIso8601String(),
        });
      } else if (oldSupportId != newLeaderId) {
        // ✅ Changing vote
        await firestore
            .collection('leaders')
            .doc(oldSupportId)
            .collection('votes')
            .add({'value': -1, 'timestamp': now});

        await firestore
            .collection('leaders')
            .doc(newLeaderId)
            .collection('votes')
            .add({'value': 1, 'timestamp': now});

        await userRef.update({
          'mysupport': newLeaderId,
          'votedAt': now.toIso8601String(),
        });
      } else {
        print("⚠️ User already voted for this leader");
      }
    } catch (e) {
      print('❌ Error during voting: $e');
    } finally {
      isVoting.value = false;
    }
  }

  void _bindUserSupportStream() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    firestore.collection('users').doc(uid).snapshots().listen((doc) {
      final supportId = doc.data()?['mysupport'] ?? '';
      currentSupportId.value = supportId;
    });
  }

  int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  Map<String, dynamic>? getLeaderById(String id) {
    return leaders.firstWhereOrNull((element) => element['id'] == id);
  }
}
