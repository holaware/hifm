# Build Dependencies

`make build` provisions the JieLi toolchain and AC79 SDK in Docker. The release workflow uses the same provisioning scripts. On x86-64 Linux, you can run those scripts directly and build with `sh build.sh`. See the [README build instructions](../README.md#build-firmware).

## JieLi Toolchain

`sh tools/get_toolchain.sh` installs Linux x86-64 release `20260730.1` under `~/.jieli/` and creates the `~/.jieli/toolchain` link. It checks the archive SHA-256 before extracting. You can download the archive on another machine and pass it as the second argument. [JieLi vendor archive](https://jl-update.oss-cn-shenzhen.aliyuncs.com/jieli-linux-toolchains-20260730.1.tar.xz)

```sh
sh tools/get_toolchain.sh "$HOME/.jieli" /path/to/jieli-linux-toolchains-20260730.1.tar.xz
```

The archive SHA-256 is `a1545cddbc451a06bac43eb5cd96d831470c42a97c5c0b1f98879a20fc7647bd`. If the runner already has the toolchain extracted, set `JIELI_TOOLCHAIN` to the directory with `pi32v2/` and `common/`. The build checks the four tool binaries it uses against the pinned release.

## AC79 SDK

`sh tools/get_ac79_sdk.sh` fetches tag `AC79NN_SDK_V1.2.1_2023-12-13`, checks that it resolves to commit `d179b4484759423312073f5fbb232501aa491047`, and installs it under `~/fw-AC79_AIoT_SDK`. [JieLi AC79 SDK](https://gitee.com/Jieli-Tech/fw-AC79_AIoT_SDK/tree/d179b4484759423312073f5fbb232501aa491047)

An offline runner can use the pinned checkout or a directory containing just these three files at their original paths:

- `cpu/wl82/tools/uboot.boot`
- `cpu/wl82/tools/cfg_tool.bin`
- `cpu/wl82/tools/cfg/eq_cfg_hw.bin`

Set `AC79_SDK` to the root of that directory. The build verifies all three files against the [expected SHA-256 checksums](../tools/build.py).

## Headless FM-1 Emulator

For headless tests on Linux x86-64, use the `fm1-emu` executable from `fm1-emu-0.6.0-linux-x86_64.tar.gz`, release `v0.6.0` at commit `6aa022580b3f264b58ff60a73896436c0775c5e8`. Download the archive or copy it from another machine. In a directory containing the archive, verify it before extracting. [fm1-emu v0.6.0 release](https://github.com/joakimeriksson/fm1-emu/releases/tag/v0.6.0)

```sh
printf '%s  %s\n' \
  68ab90db2ed4aac39de8f97c48c934350a5c489c5ab50669d56b2aef26a2d5d0 \
  fm1-emu-0.6.0-linux-x86_64.tar.gz | sha256sum -c - &&
  tar -xzf fm1-emu-0.6.0-linux-x86_64.tar.gz
```

## Reproduce the FM-1 Package

Run `make build` in two clean checkouts of the same revision, using the default FM-1 configuration. Compare the SHA-256 of the two packages. Both checksums should match.

```sh
sha256sum /path/to/first/build/hifm.fwsc /path/to/second/build/hifm.fwsc
```
