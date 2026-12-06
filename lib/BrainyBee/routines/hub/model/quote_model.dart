/// The quote of the day shown on the hub (it comes from the ZenQuotes API).
class Quote {
  const Quote({required this.text, required this.author, required this.date});

  factory Quote.fromMap(Map<String, dynamic> map) {
    return Quote(
      text: map['text'] as String,
      author: map['author'] as String? ?? '',
      date: map['date'] as String? ?? '',
    );
  }

  final String text;
  final String author;

  /// The day it was fetched, as 'yyyy-MM-dd'. Used for the offline cache.
  final String date;

  Map<String, dynamic> toMap() => {'text': text, 'author': author, 'date': date};
}