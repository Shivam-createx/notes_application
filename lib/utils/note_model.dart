class NoteModel {
  String id, userid, title, desc;
  DateTime createdAt;

  NoteModel(this.id, this.userid, this.desc, this.title, this.createdAt);

  Map<String, dynamic> toMap() => {
    'id': id,
    'user_id': userid,
    'title': title,
    'desc': desc,
    'created_at': createdAt.toString(),
  };

  factory NoteModel.fromMap(Map<String, dynamic> map) => NoteModel(
    map['id'],
    map['user_id'],
    map['desc'],
    map['title'],
    DateTime.parse(map['created_at']),
  );
}
