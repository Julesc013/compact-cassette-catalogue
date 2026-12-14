# Contributing to C3

Read the [release board](TODO.md) and [branch policy](docs/governance/1x-current.md).
Keep changes to one reproduced defect at a time. Include an example that fails
before the change, the expected on-disk and in-memory result, and a regression
check on both 1.2 and 1.3. Use synthetic catalogues. Never commit personal data.

Build the main VB.NET project from the original solution using Release x86 or
x64. The [May validation record](RELEASE_VALIDATION_1.2.0.md) describes the
historical SDK and compiler. For a local baseline check on a configured Windows
machine with .NET Framework 4.0 targeting support, use Windows PowerShell.

```powershell
.\build\validate-docs.ps1
.\build\validate-baseline-genome.ps1
.\build\validate-compatibility-corpus.ps1
.\build\test.ps1 -Configuration Release
```

Hosted diagnostics do not qualify release packages or minimum OS support.
Report Windows version, runtime, architecture, test result and remaining gaps.
Update documentation and the relevant evidence alongside the change. See
[security reporting](SECURITY.md) for sensitive issues.
