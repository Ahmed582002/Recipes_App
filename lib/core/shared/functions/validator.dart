String? validator(String value, String type) {
  value = value.trim();

  switch (type) {
    case "email":
      if (value.isEmpty) {
        return "Email is required";
      }

      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
        return "Enter a valid email";
      }

      break;

    case "password":
      if (value.isEmpty) {
        return "Password is required";
      }

      if (value.length < 6) {
        return "Password must be at least 6 characters";
      }

      break;

    case "name":
      if (value.isEmpty) {
        return "Name is required";
      }

      if (value.length < 3) {
        return "Name is too short";
      }

      break;

    case "phone":
      if (value.isEmpty) {
        return "Phone number is required";
      }

      if (!RegExp(r'^[0-9]{11}$').hasMatch(value)) {
        return "Enter a valid phone number";
      }

      break;
  }

  return null;
}
