struct APOD : Codable {
    var title : String
    var explanation : String
    var copyright : String?
    var thumbnailUrl : String?
    var mediaType : String
    var hdurl : String?
    var url : String?
    var date : String
    enum CodingKeys : String, CodingKey {
        case title,explanation,copyright,hdurl,url,date
        case thumbnailUrl = "thumbnail_url"
        case mediaType = "media_type"
    }
}
