using FluentValidation;
using UserApi.Application.DTOs;
using System.Text.RegularExpressions;

namespace UserApi.Application.Validators;

public class CreateUserDtoValidator : AbstractValidator<CreateUserDto>
{
    public CreateUserDtoValidator()
    {
        RuleFor(x => x.Nombre)
            .NotEmpty().WithMessage("El nombre es requerido")
            .MinimumLength(2).WithMessage("El nombre debe tener al menos 2 caracteres")
            .MaximumLength(100).WithMessage("El nombre no puede exceder 100 caracteres")
            .Matches(@"^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$").WithMessage("El nombre solo puede contener letras y espacios");

        RuleFor(x => x.Telefono)
            .NotEmpty().WithMessage("El teléfono es requerido")
            .Matches(@"^\+?[1-9]\d{6,14}$").WithMessage("El teléfono debe ser válido (formato internacional o local)")
            .MaximumLength(15).WithMessage("El teléfono no puede exceder 15 caracteres");

        RuleFor(x => x.Direccion)
            .NotEmpty().WithMessage("La dirección es requerida")
            .MinimumLength(5).WithMessage("La dirección debe tener al menos 5 caracteres")
            .MaximumLength(200).WithMessage("La dirección no puede exceder 200 caracteres");
    }
}


