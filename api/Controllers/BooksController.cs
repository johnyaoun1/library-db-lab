using Microsoft.AspNetCore.Mvc;
using LibraryAPI.Services;

namespace LibraryAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class BooksController : ControllerBase
    {
        private readonly LibraryService _libraryService;

        public BooksController(LibraryService libraryService)
        {
            _libraryService = libraryService;
        }

      
        [HttpGet("year/{year}")]
        public async Task<IActionResult> GetBooksByYear(int year, [FromQuery] string order = "asc")
        {
            var books = await _libraryService.GetBooksByYearAsync(year, order);
            return Ok(books);
        }

       
        [HttpGet("count")]
        public async Task<IActionResult> GetTotalBooksCount()
        {
            var count = await _libraryService.GetTotalBooksCountAsync();
            return Ok(new { TotalBooks = count });
        }

        
        [HttpGet("paginated")]
        public async Task<IActionResult> GetBooksPaginated([FromQuery] int pageNumber = 1, [FromQuery] int pageSize = 5)
        {
            if (pageNumber < 1 || pageSize < 1)
            {
                return BadRequest("PageNumber and PageSize must be greater than 0");
            }

            var result = await _libraryService.GetBooksPaginatedAsync(pageNumber, pageSize);
            return Ok(result);
        }
    }
}