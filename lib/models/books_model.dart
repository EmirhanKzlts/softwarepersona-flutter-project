class BookModel {
  int? count;
  String? next;
  String? previous;
  List<Results>? results;

  BookModel({this.count, this.next, this.previous, this.results});

  BookModel.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    next = json['next'];
    previous = json['previous'];
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(new Results.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['next'] = this.next;
    data['previous'] = this.previous;
    if (this.results != null) {
      data['results'] = this.results!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Results {
  int? id;
  String? title;
  List<Authors>? authors;
  List<String>? summaries;
  List<Authors>? editors;
  List<Authors>? translators;
  List<String>? subjects;
  List<String>? bookshelves;
  List<String>? languages;
  bool? copyright;
  String? mediaType;
  Formats? formats;
  int? downloadCount;

  Results({
    this.id,
    this.title,
    this.authors,
    this.summaries,
    this.editors,
    this.translators,
    this.subjects,
    this.bookshelves,
    this.languages,
    this.copyright,
    this.mediaType,
    this.formats,
    this.downloadCount,
  });

  Results.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    if (json['authors'] != null) {
      authors = <Authors>[];
      json['authors'].forEach((v) {
        authors!.add(new Authors.fromJson(v));
      });
    }
    summaries = json['summaries'].cast<String>();
    if (json['editors'] != null) {
      editors = <Authors>[];
      json['editors'].forEach((v) {
        editors!.add(new Authors.fromJson(v));
      });
    }
    if (json['translators'] != null) {
      translators = <Authors>[];
      json['translators'].forEach((v) {
        translators!.add(new Authors.fromJson(v));
      });
    }
    subjects = json['subjects'].cast<String>();
    bookshelves = json['bookshelves'].cast<String>();
    languages = json['languages'].cast<String>();
    copyright = json['copyright'];
    mediaType = json['media_type'];
    formats = json['formats'] != null
        ? new Formats.fromJson(json['formats'])
        : null;
    downloadCount = json['download_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    if (this.authors != null) {
      data['authors'] = this.authors!.map((v) => v.toJson()).toList();
    }
    data['summaries'] = this.summaries;
    if (this.editors != null) {
      data['editors'] = this.editors!.map((v) => v.toJson()).toList();
    }
    if (this.translators != null) {
      data['translators'] = this.translators!.map((v) => v.toJson()).toList();
    }
    data['subjects'] = this.subjects;
    data['bookshelves'] = this.bookshelves;
    data['languages'] = this.languages;
    data['copyright'] = this.copyright;
    data['media_type'] = this.mediaType;
    if (this.formats != null) {
      data['formats'] = this.formats!.toJson();
    }
    data['download_count'] = this.downloadCount;
    return data;
  }
}

class Authors {
  String? name;
  int? birthYear;
  int? deathYear;

  Authors({this.name, this.birthYear, this.deathYear});

  Authors.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    birthYear = json['birth_year'];
    deathYear = json['death_year'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['birth_year'] = this.birthYear;
    data['death_year'] = this.deathYear;
    return data;
  }
}

class Formats {
  String? textHtml;
  String? applicationEpubZip;
  String? applicationXMobipocketEbook;
  String? applicationRdfXml;
  String? imageJpeg;
  String? applicationOctetStream;
  String? textPlainCharsetUtf8;
  String? textPlainCharsetUsAscii;

  Formats({
    this.textHtml,
    this.applicationEpubZip,
    this.applicationXMobipocketEbook,
    this.applicationRdfXml,
    this.imageJpeg,
    this.applicationOctetStream,
    this.textPlainCharsetUtf8,
    this.textPlainCharsetUsAscii,
  });

  Formats.fromJson(Map<String, dynamic> json) {
    textHtml = json['text/html'];
    applicationEpubZip = json['application/epub+zip'];
    applicationXMobipocketEbook = json['application/x-mobipocket-ebook'];
    applicationRdfXml = json['application/rdf+xml'];
    imageJpeg = json['image/jpeg'];
    applicationOctetStream = json['application/octet-stream'];
    textPlainCharsetUtf8 = json['text/plain; charset=utf-8'];
    textPlainCharsetUsAscii = json['text/plain; charset=us-ascii'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['text/html'] = this.textHtml;
    data['application/epub+zip'] = this.applicationEpubZip;
    data['application/x-mobipocket-ebook'] = this.applicationXMobipocketEbook;
    data['application/rdf+xml'] = this.applicationRdfXml;
    data['image/jpeg'] = this.imageJpeg;
    data['application/octet-stream'] = this.applicationOctetStream;
    data['text/plain; charset=utf-8'] = this.textPlainCharsetUtf8;
    data['text/plain; charset=us-ascii'] = this.textPlainCharsetUsAscii;
    return data;
  }
}
