class userModel{
  String id, name, email;
  DateTime createdAt;

  userModel(this.id, this.name,this.email,this.createdAt);

  Map<String, dynamic> toMap() => {
    'id':id,
    'name':name,
    'email':email,
    'created_at':createdAt.toString()
  };
}