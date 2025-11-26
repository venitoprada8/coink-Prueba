using UserApi.Application.DTOs;
using UserApi.Domain.Entities;
using UserApi.Domain.Repositories;

namespace UserApi.Application.Services;

public interface IUserService
{
    Task<IEnumerable<UserDto>> GetAllAsync();
    Task<UserDto> CreateAsync(CreateUserDto createUserDto);
}

public class UserService : IUserService
{
    private readonly IUserRepository _userRepository;

    public UserService(IUserRepository userRepository)
    {
        _userRepository = userRepository;
    }



    public async Task<IEnumerable<UserDto>> GetAllAsync()
    {
        var users = await _userRepository.GetAllAsync();
        return users.Select(MapToDto);
    }

    public async Task<UserDto> CreateAsync(CreateUserDto createUserDto)
    {
        var user = new User
        {
            Nombre = createUserDto.Nombre,
            Telefono = createUserDto.Telefono,
            Direccion = createUserDto.Direccion,
            FechaCreacion = DateTime.UtcNow
        };

        var id = await _userRepository.CreateAsync(user);
        user.Id = id;

        return MapToDto(user);
    }

   

    private static UserDto MapToDto(User user)
    {
        return new UserDto(
            user.Id,
            user.Nombre,
            user.Telefono,
            user.Direccion
        );
    }
}
