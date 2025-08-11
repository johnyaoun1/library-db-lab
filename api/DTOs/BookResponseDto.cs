namespace LibraryAPI.DTOs
{
    public class BookResponseDto
    {
        public int BookId { get; set; }
        public string Title { get; set; } = string.Empty;
        public string AuthorName { get; set; } = string.Empty;
        public string? Isbn { get; set; }
        public int? PublishedYear { get; set; }
        public string? Country { get; set; }
    }
}