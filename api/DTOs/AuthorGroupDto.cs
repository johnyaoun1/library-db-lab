namespace LibraryAPI.DTOs
{
    public class AuthorGroupDto
    {
        public int Year { get; set; }
        public string? Country { get; set; }
        public List<AuthorInfoDto> Authors { get; set; } = new();
        public int Count { get; set; }
    }

    public class AuthorInfoDto
    {
        public string Name { get; set; } = string.Empty;
        public string? Country { get; set; }
    }
}