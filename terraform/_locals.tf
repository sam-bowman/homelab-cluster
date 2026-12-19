locals {
  default_domain = "bowmans.site"
  records = {
    "k3scluster01" = {
      hostname          = "K3SCLUSTER01"
      ip                = "10.10.20.60"
      cf_enabled        = false
    }
    "k3scluster02" = {
      hostname          = "K3SCLUSTER02"
      ip                = "10.10.20.61"
      cf_enabled        = false
    }
    "k3scluster03" = {
      hostname          = "K3SCLUSTER03"
      ip                = "10.10.20.62"
      cf_enabled        = false
    }
    "k3scluster04" = {
      hostname          = "K3SCLUSTER04"
      ip                = "10.10.20.63"
      cf_enabled        = false
    }
    "truenas" = {
      hostname          = "TRUENAS"
      ip                = "10.10.20.50"
      cf_enabled        = false
    }
    "adguarddns" = {
      hostname          = "ADGUARDDNS"
      ip                = "10.10.20.205"
      cf_enabled        = false
    }
    "smam_desktop_2" = {
      hostname          = "SMAM-DESKTOP-2"
      ip                = "10.10.10.52"
      cf_enabled        = false
    }
    "pve1" = {
      hostname          = "PVE1"
      ip                = "10.10.20.70"
      cf_enabled        = false
    }
    "ubuntu_vps" = {
      hostname          = "UBUNTU-VPS"
      ip                = oci_core_instance.ubuntu_vps.private_ip
      cf_enabled        = true
      cf_record_type    = "A"
      cf_content        = oci_core_instance.ubuntu_vps.public_ip
      cf_proxy_enabled  = true
    }
    "ubuntu_vps_secondary" = {
      hostname          = "UBUNTU-VPS-SECONDARY"
      ip                = oci_core_instance.ubuntu_vps_secondary.private_ip
      cf_enabled        = true
      cf_record_type    = "A"
      cf_content        = oci_core_instance.ubuntu_vps_secondary.public_ip
      cf_proxy_enabled  = true
    }
    "vm_pterodactyl" = {
      hostname          = "PTERODACTYL"
      ip                = "10.10.20.80"
      cf_enabled        = true
      cf_record_type    = "A"
      cf_content        = oci_core_instance.ubuntu_vps.public_ip
      cf_proxy_enabled  = true
    }
    "vm_haos" = {
      hostname          = "HAOS"
      ip                = "10.10.20.82"
      cf_enabled        = false
      cf_record_type    = "CNAME"
      cf_content        = "traefik.bowmans.site"
      cf_proxy_enabled  = true
    }
    "traefik" = {
      hostname          = "TRAEFIK"
      ip                = "10.10.20.101"
      cf_enabled        = true
      cf_record_type    = "A"
      cf_content        = oci_core_instance.ubuntu_vps.public_ip
      cf_proxy_enabled  = true
    }
  }
  aliases         = {
    "foundry" = {
      hostname          = "foundry"
      cf_enabled        = true
      cf_content        = "home.bowmans.site"
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "factorio" = {
      hostname          = "factorio"
      cf_enabled        = true
      cf_content        = "home.bowmans.site"
      cf_proxy_enabled  = false
      alias_of          = "vm_pterodactyl"
    }
    "minecraft" = {
      hostname          = "minecraft"
      cf_enabled        = true
      cf_content        = "home.bowmans.site"
      cf_proxy_enabled  = false
      alias_of          = "vm_pterodactyl"
    }
    # "wildcard_minecraft" = {
    #   hostname          = "*.minecraft"
    #   cf_enabled        = true
    #   cf_content        = "home.bowmans.site"
    #   cf_proxy_enabled  = false
    #   alias_of          = "vm_pterodactyl"
    # }
    "satisfactory" = {
      hostname          = "satisfactory"
      cf_enabled        = true
      cf_content        = "home.bowmans.site"
      cf_proxy_enabled  = false
      alias_of          = "vm_pterodactyl"
    }
    "adguard" = {
      hostname          = "adguard"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "argocd" = {
      hostname          = "argocd"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "bazarr" = {
      hostname          = "bazarr"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "consul" = {
      hostname          = "consul"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "homepage" = {
      hostname          = "homepage"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "audiobookrequest" = {
      # Public so the family can request books: CNAME to the DDNS home name, like audiobookshelf.
      hostname          = "audiobookrequest"
      cf_enabled        = true
      cf_proxy_enabled  = true
      cf_content        = "home.bowmans.site"
      alias_of          = "traefik"
    }
    "audiobookshelf" = {
      # Public, like chat: CNAME to the DDNS name OPNsense keeps pointed at the home IP.
      hostname          = "audiobookshelf"
      cf_enabled        = true
      cf_proxy_enabled  = true
      cf_content        = "home.bowmans.site"
      alias_of          = "traefik"
    }
    "chaptarr" = {
      # Local only, like prowlarr.
      hostname          = "chaptarr"
      cf_enabled        = false
      alias_of          = "traefik"
    }
    "longhorn" = {
      hostname          = "longhorn"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "maintainerr" = {
      hostname          = "maintainerr"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "overseerr" = {
      hostname          = "overseerr"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "plex" = {
      hostname          = "plex"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "prowlarr" = {
      # Local only: it holds the indexer API keys, so no Cloudflare record.
      hostname          = "prowlarr"
      cf_enabled        = false
      alias_of          = "traefik"
    }
    "qbittorrent" = {
      # Local only.
      hostname          = "qbittorrent"
      cf_enabled        = false
      alias_of          = "traefik"
    }
    "radarr" = {
      hostname          = "radarr"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "requestrr" = {
      hostname          = "requestrr"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "romarr" = {
      # Local only, like qbittorrent: it controls downloads.
      hostname          = "romarr"
      cf_enabled        = false
      alias_of          = "traefik"
    }
    "romm" = {
      # Local only for now. Copy audiobookshelf's cf_content line and cf_enabled = true to make it public.
      hostname          = "romm"
      cf_enabled        = false
      alias_of          = "traefik"
    }
    "sabnzbd" = {
      hostname          = "sabnzbd"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "sonarr" = {
      hostname          = "sonarr"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "tautulli" = {
      hostname          = "tautulli"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "tdarr" = {
      hostname          = "tdarr"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "titlecardmaker" = {
      hostname          = "titlecardmaker"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "unifi" = {
      hostname          = "unifi"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
    "vault" = {
      hostname          = "vault"
      cf_enabled        = true
      cf_proxy_enabled  = true
      alias_of          = "traefik"
    }
  }
}