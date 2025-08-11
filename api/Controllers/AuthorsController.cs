using Microsoft.AspNetCore.Mvc;
using LibraryAPI.Services;

namespace LibraryAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AuthorsController : ControllerBase
    {
        private readonly LibraryService _libraryService;

        public AuthorsController(LibraryService libraryService)
        {
            _libraryService = libraryService;
        }

        /// <summary>
        /// Get authors grouped by birth year
        /// </summary>
        [HttpGet("grouped-by-year")]
        public async Task<IActionResult> GetAuthorsGroupedByYear()
        {
            var groups = await _libraryService.GetAuthorsGroupedByYearAsync();
            return Ok(groups);
        }

        /// <summary>
        /// Get authors grouped by birth year and country
        /// </summary>
        [HttpGet("grouped-by-year-and-country")]
        public async Task<IActionResult> GetAuthorsGroupedByYearAndCountry()
        {
            var groups = await _libraryService.GetAuthorsGroupedByYearAndCountryAsync();
            return Ok(groups);
        }
    }
}