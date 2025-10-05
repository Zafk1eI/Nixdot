{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.sint = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ]; # Enable ‘sudo’ for the user.
  };
}
