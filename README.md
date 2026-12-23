# Bermuda Weather

> **Bermuda Weather is not open source. All rights reserved.** You need the owner's written permission before you use, share or sell it. To ask, [open an issue](https://github.com/unknownleaves/Bermuda-Weather/issues). See [LICENSE](LICENSE).

A Windows desktop app for Bermuda's weather: current readings, warnings, charts, a radar and satellite loop, hourly gusts, seas inside and outside the reef, and tides.

![Bermuda Weather icon](icon/icon-256.png)

## Install

Paste this into PowerShell and press Enter. No administrator rights needed.

```powershell
irm https://raw.githubusercontent.com/unknownleaves/bermuda-weather/main/install.ps1 | iex
```

It needs Microsoft Edge or Google Chrome. After that, use the **Check for updates** button in the app.

## Android

On your phone, download [BermudaWeather.apk](https://github.com/unknownleaves/bermuda-weather/releases/latest/download/BermudaWeather.apk) and open it. Android will ask you to allow installs from your browser the first time. The app's **Check for updates** button downloads new versions.

Releases are signed with a key kept in the repository's Actions secrets (`ANDROID_KEYSTORE`, `ANDROID_KEYSTORE_PASSWORD`). Without them, the build uses a throwaway key and makes no release.

## Where the numbers come from

- Readings, warnings, forecasts, tides, sun times, radar and satellite images: [Bermuda Weather Service](https://www.weather.bm)
- Hourly temperature, rain and wind: ECMWF, GFS and ICON models from [Open-Meteo](https://open-meteo.com) (CC BY 4.0, free for non-commercial use)

This is not an official Bermuda Weather Service app. For safety decisions, go by weather.bm.

## Build

`python build.py` joins the files in `src` and `icon` into `install.ps1`.

To release an update, raise the number in `VERSION`, run `python build.py`, push to a branch to test it on Windows, then push to `main`. Installed apps offer it on their Update button.

## Licence

Copyright © 2026 unknownleaves. All rights reserved. Bermuda Weather is proprietary software. Using, copying, changing, sharing or selling it needs the owner's written permission, and unauthorised use may lead to legal action: see [LICENSE](LICENSE). Third-party components keep their own licences.
