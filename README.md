# wonderland &nbsp; [![bluebuild build badge](https://github.com/aclq/wonderland/actions/workflows/build.yml/badge.svg)](https://github.com/aclq/wonderland/actions/workflows/build.yml)

Personal bootc images built with [BlueBuild](https://blue-build.org). XFCE with a year 2000 look: Greybird theme, Bluecurve icons, one bottom panel with a Start menu, gradient wallpaper.

## Images

| Image | For |
| --- | --- |
| `ghcr.io/aclq/wonderland:latest` | Desktop or laptop with Intel or AMD graphics |
| `ghcr.io/aclq/wonderland-nvidia:latest` | Desktop with an NVIDIA card |
| `ghcr.io/aclq/wonderland-stable:latest` | Fallback when the preview base breaks |

The base is pinned by digest in the recipe. Replace the digest in `recipes/recipe.yml` and `recipes/recipe-nvidia.yml` to move to a newer base.

## Install

```
sudo bootc switch ghcr.io/aclq/wonderland:latest
sudo systemctl reboot
```

## Fingerprint

Enrolment cannot ship in the image. After the first boot, run `fprintd-enroll` and touch the reader. If it says `NoSuchDevice`, check `systemctl status python3-validity`.

## Build

```
bluebuild build recipes/recipe.yml
```

Shared modules are in `recipes/common.yml`, laptop modules in `recipes/laptop.yml`, extra files in `files/`.
