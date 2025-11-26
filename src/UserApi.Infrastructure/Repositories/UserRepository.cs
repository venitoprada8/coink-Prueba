using System.Data;
using Dapper;
using Microsoft.Extensions.Options;
using Npgsql;
using UserApi.Domain.Entities;
using UserApi.Domain.Repositories;
using UserApi.Infrastructure.Configuration;

namespace UserApi.Infrastructure.Repositories;

public class UserRepository : IUserRepository
{
    private readonly DatabaseSettings _databaseSettings;

    public UserRepository(IOptions<DatabaseSettings> databaseSettings)
    {
        _databaseSettings = databaseSettings.Value;
    }

    private IDbConnection CreateConnection()
    {
        return new NpgsqlConnection(_databaseSettings.ConnectionString);
    }


    public async Task<IEnumerable<User>> GetAllAsync()
    {
        using var connection = CreateConnection();
        
        var result = await connection.QueryAsync<User>(
            "SELECT * FROM sp_get_all_users()",
            commandType: CommandType.Text,
            commandTimeout: _databaseSettings.CommandTimeout
        );

        return result;
    }

    public async Task<int> CreateAsync(User user)
    {
        using var connection = CreateConnection();
        
        var parameters = new DynamicParameters();
        parameters.Add("p_nombre", user.Nombre);
        parameters.Add("p_telefono", user.Telefono);
        parameters.Add("p_direccion", user.Direccion);
        parameters.Add("p_fecha_creacion", user.FechaCreacion);

        var id = await connection.QuerySingleAsync<int>(
            "SELECT * FROM sp_create_user(@p_nombre, @p_telefono, @p_direccion, @p_fecha_creacion)",
            parameters,
            commandType: CommandType.Text,
            commandTimeout: _databaseSettings.CommandTimeout
        );

        return id;
    }




}
