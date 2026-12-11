import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  // Singleton
  FirebaseService._();
  static final FirebaseService instance = FirebaseService._();

  final FirebaseDatabase db = FirebaseDatabase.instance;

  // READ (realtime): path ka data List<Map> ki shape mein stream karta hai
  Stream<List<Map<String, String>>> streamRecord(String path) {
    return db.ref(path).onValue.map((event) {
      final value = event.snapshot.value;
      final records = <Map<String, String>>[];

      if (value is Map) {
        value.forEach((key, data) {
          if (data is Map) {
            final record = <String, String>{};
            data.forEach(
              (key, value) => record[key.toString()] = value?.toString() ?? '',
            );
            record['id'] = key.toString();
            records.add(record);
          }
        });
      }
      print('RECORDS: $records');
      return records;
    });
  }

  // Update Record
  Future<void> updateRecord(String path, String id, Map<String, Object> data) {
    return db.ref('$path/$id').update(data);
  }

  // Remove Record
  Future<void> removeRecord(String path, String id) {
    return db.ref('$path/$id').remove();
  }
}
