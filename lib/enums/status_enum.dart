
enum StatusEnum {
  active,
  inactive
}

StatusEnum getStatusEnum(String role) {
  switch (role) {
    case 'active':
      return StatusEnum.active;
    case 'inactive':
      return StatusEnum.inactive;
    default:
      return StatusEnum.active;
  }
}