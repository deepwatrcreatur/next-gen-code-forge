# Coder backend contract test

The scripts behind [Field Note 08](https://deepwatrcreatur.github.io/next-gen-code-forge/blog/testing-coder-against-the-contract.html). They check open-source Coder v2.40.4 against the four-point sandbox contract in Deep Dive 03.

**This is a lab, not a deployment template.** It uses a temporary database without a password, plain HTTP on `127.0.0.1`, and a guest user with passwordless `sudo`.

## Requirements

- x86-64 Linux with access to `/dev/kvm`, about 6 GB of free memory and 5 GB of disk
- `terraform`, `qemu-system-x86_64`, `qemu-img`, `genisoimage`, `nc`, PostgreSQL server tools, Node.js 22 or later, `python3`, `curl`
- Free local ports 37080 and 55432, and internet access to download the Terraform providers
- An [Ubuntu 24.04 amd64 cloud image](https://cloud-images.ubuntu.com/noble/current/); check it against the published `SHA256SUMS`

Build Coder without its separately licensed enterprise code:

```sh
git clone --depth 1 --branch v2.40.4 https://github.com/coder/coder.git
cd coder
CGO_ENABLED=0 go build -ldflags "-X github.com/coder/coder/v2/buildinfo.tag=2.40.4 -X github.com/coder/coder/v2/buildinfo.agpl=true" -o ../coder-agpl ./cmd/coder
```

## Run

```sh
LAB=/path/to/empty/dir CODER_BIN=/path/to/coder-agpl UBUNTU_IMG=/path/to/noble-server-cloudimg-amd64.img ./run.sh
```

The script creates throwaway users with a random password, runs the checks, and stops everything on exit. Delete the lab directory afterwards: it holds test tokens and disk images.

## Reading the output

| Output | Meaning | Result on 2026-12-29 |
|---|---|---|
| `net_internet_after_root`, `net_hostloop_after_root` | Can the guest get out after root removes its own limits? | `000`, `blocked` |
| `gitsshkey_http` | Can the workspace token fetch the owner's private Git key? | `200` by default, `403` with `no_user_data` |
| `COMMIT_AUTHOR` under *shared reviewer* | Who does Git credit for Bob's commit? | `alice` |
| `token after stop` | Does the old token still work? | `401` |
| *restarted by* and `git_author` | Does Git's identity follow the person who started the run? | Started by `admin`, still `alice` |
| `tree` in the forks | Does the fork match the original? | Identical |
| *open-network-control* | Does the network check notice an open network? | `301`, `open` |

`000` means no HTTP response.

## Not covered

Coder's own AI agent, linked GitHub or GitLab accounts, Premium features, and attempts to escape the virtual machine.
