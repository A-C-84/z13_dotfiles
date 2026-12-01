{
  config,
  pkgs,
  platform,
  ...
}:

{
  imports = [
    ./${platform.parsed.kernel.name}.nix
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.symbols-only
  ];

  # Rimozione di services.git-sync (sincronizzazione automatica di
  # ~/Projects/notes verso git@github.com:khuedoan/notes.git ogni 300s).
  # Con questa modifica non resta alcuna configurazione Home Manager
  # per l'utente, quindi anche il blocco home-manager.users.* è stato
  # tolto; se in futuro aggiungi altri servizi utente, riaggiungi
  # home-manager.users.${config.primaryUser.username} a questo punto.
}
