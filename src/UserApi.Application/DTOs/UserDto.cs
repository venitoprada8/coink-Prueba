namespace UserApi.Application.DTOs;

public record UserDto(
    int Id,
    string Nombre,
    string Telefono,
    string Direccion
);

public record CreateUserDto(
    string Nombre,
    string Telefono,
    string Direccion
);
