enum UserRoleEnum {
  admin,
  employee,
  agent,
  guest
}


UserRoleEnum getUserRoleEnum(String role) {
  switch (role) {
    case 'admin':
      return UserRoleEnum.admin;
    case 'employee':
      return UserRoleEnum.employee;
    case 'agent':
      return UserRoleEnum.agent;
    case 'guest':
    default:
      return UserRoleEnum.guest;
  }
}