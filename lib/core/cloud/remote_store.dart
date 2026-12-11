/// WHAT the app needs from a cloud database. The repositories only know this
/// class, never Firebase or Supabase.
///
/// Implementations:
///   FirestoreRemoteStore  - Firebase (the one we use)
///   (a SupabaseRemoteStore would implement the same three methods)
///
/// Data is kept per signed-in user, as  {collection} / {id} -> map.
/// If nobody is signed in or the network fails, an implementation must do
/// nothing and never throw.
abstract class RemoteStore {
  Future<void> push(String collection, String id, Map<String, dynamic> data);

  Future<void> remove(String collection, String id);

  /// Every document of the collection for the signed-in user.
  Future<List<Map<String, dynamic>>> pullAll(String collection);
}

/// A repository that can merge its local data with the cloud copy.
abstract class CloudSyncable {
  Future<void> pullFromCloud();
}

/// Runs the merge for every repository. Call [syncAll] after sign-in.
class SyncService {
  SyncService(this._repositories);

  final List<CloudSyncable> _repositories;

  Future<void> syncAll() async {
    await Future.wait([
      for (final repository in _repositories) repository.pullFromCloud(),
    ]);
  }
}