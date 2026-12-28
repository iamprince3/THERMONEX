# THERMONEX — Intelligent Data Centre Cooling Optimization

**Prince Kumar · B.Tech Electrical Engineering · Sandip University, Nashik**

Native CODESYS staged thermal-zone cooling and comparative virtual dispatch. This is an isolated research demonstrator using native CODESYS and IEC 61131-3, not a commissioned industrial plant.

![Actual native acceptance readback chart](media/native_acceptance_readback.png)

## Engineering objective and design

Four lumped thermal zones, three virtual 30 kW cooling stages; reactive and demand-forecast dispatch operate under matched thermal inputs.

Temperature state advances by net thermal energy / modeled heat capacity. Forecast: maximum temperature + average IT load × 30/300. Five-second model step in a 100 ms native task.

| Verification item | Recorded result (28 Dec 2026) |
|---|---|
| Native compiler | CODESYS V3.5 SP22 Patch 5; virtual device 3.5.22.50 |
| Native build | 0 errors / 0 warnings; additional checks 0 errors |
| Native acceptance | **11/11 PASS**, zero failed; simulation stopped/logged out |
| Program structure | 5 POUs; 5 graphical Ladder coils in native roundtrip |
| HMI build | 1 native views, 56 elements, 52 bindings; 0 errors/0 warnings |
| HMI runtime | Not observed; no live GUI screenshot claim |



## Architecture

```mermaid
flowchart LR
  UI[Native HMI binding design] --> CTRL[IEC Ladder control]
  CTRL --> PLANT[Bounded ST process model]
  PLANT --> FB[Invariants and diagnostic counters]
  FB --> CTRL
  BENCH[Independent native acceptance harness] --> PLANT
```

Native cyclic task 100 ms, order: PRG_Thermo. Source implementation bodies are derived from the actual native round-trip export; all declarations and types remain in the exact XML.

## Reproduce in an isolated native CODESYS environment

1. Install or open a matching licensed CODESYS Development System; create a new independent Control Win-compatible virtual project; **built-in Simulation only**.
2. Import `source/native_import_candidate.plcopen.xml`, set matching task order, and compare with `source/native_roundtrip.plcopen.xml`; compile and inspect any version-specific import differences. No restored native project or HMI archive is bundled.
3. Use Simulation mode, login and run. Reset tests then request Run tests in Simulation; observe PRG_Thermo.tests.xDone, iPassed and xAllPass.
4. Stop/logout after checks. The typed HMI layout/binding files describe the separately compiled visualization. The graphical visual export, proprietary runtime/software and private native project archive are intentionally not redistributed.

## Technical documentation

- [THERMONEX_Engineering_Presentation.pptx](docs/THERMONEX_Engineering_Presentation.pptx)
- [THERMONEX_Engineering_Report.docx](docs/THERMONEX_Engineering_Report.docx)
- [THERMONEX_Engineering_Report.pdf](docs/THERMONEX_Engineering_Report.pdf)

- [Actual recorded test summary](verification/native_runtime_summary.json)
- [Native compiler excerpt](verification/native_compile_public_excerpt.log)
- [Native runtime excerpt](verification/native_runtime_public_excerpt.log)
- [Native HMI build status](hmi/native_build_status.json)
- [HMI typed layout and binding readback](hmi/)
- [Source and Ladder graph](source/)

The report and presentation are historical professional documents; any older HMI pending status is superseded only by the later compiled HMI result documented here. Runtime UI behavior remains unverified unless explicitly stated. Offline reference / fixture specification files are separately labeled; no offline assertion is counted as native.

## Engineering limitations

Lumped synthetic thermal model, not CFD, rack hotspot validation, physical HVAC or measured energy saving. GUI operation and Trace not verified. No certified safety or field commissioning claims. No physical hardware or fieldbus connection is authorized by this project.

CODESYS product and trademarks belong to their respective owners. No vendor libraries, runtime binaries, private backups, credentials or machine-specific paths included. Original source, diagrams and documents are presented for review; no new open-source license is asserted in this proposal.
