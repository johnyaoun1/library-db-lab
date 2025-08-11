using LibraryAPI.Data;
using LibraryAPI.DTOs;
using Microsoft.EntityFrameworkCore;

namespace LibraryAPI.Services
{
    public class LibraryService
    {
        private readonly LibraryDbContext _context;

        public LibraryService(LibraryDbContext context)
        {
            _context = context;
        }

        public async Task<List<BookResponseDto>> GetBooksByYearAsync(int year, string order = "asc")
        {
            var query = _context.Books
                .Include(b => b.Author)
                .Where(b => b.PublishedYear == year)
                .Select(b => new BookResponseDto
                {
                    BookId = b.BookId,
                    Title = b.Title,
                    AuthorName = b.Author.Name,
                    Isbn = b.Isbn,
                    PublishedYear = b.PublishedYear,
                    Country = b.Author.Country
                });

            return order.ToLower() == "desc" 
                ? await query.OrderByDescending(b => b.PublishedYear).ToListAsync()
                : await query.OrderBy(b => b.PublishedYear).ToListAsync();
        }

        public async Task<int> GetTotalBooksCountAsync()
        {
            return await _context.Books.CountAsync();
        }

        public async Task<object> GetBooksPaginatedAsync(int pageNumber, int pageSize)
        {
            var totalBooks = await _context.Books.CountAsync();
            
            var books = await _context.Books
                .Include(b => b.Author)
                .Skip((pageNumber - 1) * pageSize)
                .Take(pageSize)
                .Select(b => new BookResponseDto
                {
                    BookId = b.BookId,
                    Title = b.Title,
                    AuthorName = b.Author.Name,
                    Isbn = b.Isbn,
                    PublishedYear = b.PublishedYear,
                    Country = b.Author.Country
                })
                .ToListAsync();

            return new
            {
                PageNumber = pageNumber,
                PageSize = pageSize,
                TotalBooks = totalBooks,
                TotalPages = (int)Math.Ceiling((double)totalBooks / pageSize),
                Books = books
            };
        }

        public async Task<List<AuthorGroupDto>> GetAuthorsGroupedByYearAsync()
        {
            return await _context.Authors
                .Where(a => a.BirthDate.HasValue)
                .GroupBy(a => a.BirthDate!.Value.Year)  
                .Select(g => new AuthorGroupDto
                {
                    Year = g.Key,
                    Authors = g.Select(a => new AuthorInfoDto
                    {
                        Name = a.Name,
                        Country = a.Country
                    }).ToList(),
                    Count = g.Count()
                })
                .OrderBy(g => g.Year)
                .ToListAsync();
        }

        public async Task<List<AuthorGroupDto>> GetAuthorsGroupedByYearAndCountryAsync()
        {
            return await _context.Authors
                .Where(a => a.BirthDate.HasValue && !string.IsNullOrEmpty(a.Country))
                .GroupBy(a => new { Year = a.BirthDate!.Value.Year, a.Country })  
                .Select(g => new AuthorGroupDto
                {
                    Year = g.Key.Year,
                    Country = g.Key.Country,
                    Authors = g.Select(a => new AuthorInfoDto
                    {
                        Name = a.Name,
                        Country = a.Country
                    }).ToList(),
                    Count = g.Count()
                })
                .OrderBy(g => g.Year)
                .ThenBy(g => g.Country)
                .ToListAsync();
        }
    }
}