# Cyanide 2.0 — private continuation snapshot

This repository is a snapshot of the Cyanide 2.0 / iOS 27 Terminus work at
commit `986a53c` (base: public Cyanide `e057944`).

The `.github/workflows` directory is omitted from this snapshot because the
GitHub OAuth token used to create the private repository lacked the `workflow`
scope. The complete git history, **including** the original CI workflow, is in
`cyanide-history.bundle` at the root of this repository.

## Recover the full history

```sh
git clone https://github.com/kolbicz/Cyanide-terminus.git Cyanide
cd Cyanide
git fetch cyanide-history.bundle 'refs/heads/main:refs/heads/full-main'
git switch full-main
```

Or clone the bundle directly:

```sh
git clone cyanide-history.bundle Cyanide-full
```

The public repository is https://github.com/kolbicz/Cyanide. The local `main`
branch in the working checkout on the original machine still has the full
history and the commit; it can be pushed to this private repository after
running:

```sh
gh auth refresh -h github.com -s workflow
git push private main
```

## Current status / where to continue

See `tools/terminus/VALIDATION.md` for the detailed validation record. In
short:

- Terminus KRW, the kernel-header read, the bulk read session, and the fast
  SpringBoard lookup are validated on the iPhone 11 Pro (iPhone12,3, iOS
  27.2.1, 24B156).
- The RemoteCall init is being brought up on the A13/H12 path. The H12
  max/exact carrier writes, the task-exc-guard carrier, the helper
  options/mutex, and the TRO-slot writes are ported. The latest build also has
  verbose init logging and a 30 s Terminus init watchdog.
- The next step is a clean on-device run of the hidden self-test:
  `-TerminusSelfTest YES -TerminusRemoteCallSelfTest YES`, then SBCustomizer
  with Home columns = 5.
- The iPhone 17 Pro Max (iPhone18,2, 27.0.1, 24A446) profile is a candidate
  and has not been run on hardware.

The `tools/terminus` evidence files are force-added here even though the
public repo's `.gitignore` ignores `tools/`.
