{ config, pkgs, ... }:
{
  services.postgresql = {
    enable = true;
    # Fügt die PostGIS-Erweiterung zum PostgreSQL-Paket hinzu
    extraPlugins = ps: with ps; [ postgis ];

    # Legt automatisch die Datenbank für deinen Beleg an
    ensureDatabases = [ "geodb" "tanneberger" ];

    ensureUsers = [
      {
        name = "tanneberger";
        ensureDBOwnership = true;
      }
    ];
  };

  # Installiere die nötigen Kommandozeilen-Tools für den Datenimport
  environment.systemPackages = with pkgs; [
    gdal
    postgresqlPackages.postgis
  ];
}
