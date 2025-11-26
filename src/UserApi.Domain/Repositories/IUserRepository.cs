using UserApi.Domain.Entities;

namespace UserApi.Domain.Repositories;

public interface IUserRepository
{
   
    Task<IEnumerable<User>> GetAllAsync();
    Task<int> CreateAsync(User user);

}
