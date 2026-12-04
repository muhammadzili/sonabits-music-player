class Playlist {
  final String id;
  final String name;
  final List<String> songIds;
  final String ownerId;
  final String ownerUsername;
  final bool isPublic;
  final String? coverUrl;
  final int songCount;

  const Playlist({
    required this.id,
    required this.name,
    required this.songIds,
    required this.ownerId,
    required this.ownerUsername,
    this.isPublic = false,
    this.coverUrl,
    this.songCount = 0,
  });

  factory Playlist.fromMap(Map<String, dynamic> map) {
    final ids = (map['song_ids'] is List)
        ? (map['song_ids'] as List).map((e) => '$e').toList()
        : <String>[];
    return Playlist(
      id: '${map['id']}',
      name: (map['name'] as String?) ?? 'Playlist',
      songIds: ids,
      ownerId: '${map['owner_id'] ?? ''}',
      ownerUsername: (map['owner_username'] as String?) ?? 'User',
      isPublic: map['is_public'] == true,
      coverUrl: map['cover_url'] as String?,
      songCount: (map['song_count'] as num?)?.toInt() ?? ids.length,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'song_ids': songIds,
      'owner_id': ownerId,
      'owner_username': ownerUsername,
      'is_public': isPublic,
      'cover_url': coverUrl,
      'song_count': songCount,
    };
  }

  Playlist copyWith({String? name, List<String>? songIds, bool? isPublic}) {
    return Playlist(
      id: id,
      name: name ?? this.name,
      songIds: songIds ?? this.songIds,
      ownerId: ownerId,
      ownerUsername: ownerUsername,
      isPublic: isPublic ?? this.isPublic,
      coverUrl: coverUrl,
      songCount: songIds?.length ?? songCount,
    );
  }
}
