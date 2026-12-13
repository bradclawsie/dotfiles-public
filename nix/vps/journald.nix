{ ... }:

{
  services.journald.settings.Journal = {
    Storage = "persistent";
    SystemMaxUse = "200M";
  };
}