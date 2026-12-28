# THERMONEX — Intelligent Data Centre Cooling Optimization

**Prince Kumar · B.Tech Electrical Engineering · Sandip University, Nashik**

Native CODESYS staged thermal-zone cooling and comparative virtual dispatch. This is an isolated research demonstrator using native CODESYS and IEC 61131-3, not a commissioned industrial plant.

## Actual native V2 runtime screenshots (28 Dec 2026)

[![Seven genuine THERMONEX native CODESYS V2 simulation frames, sampling the original 210-second GUI recording](media/actual_native_v2_runtime_contact_sheet.jpg)](media/actual_native_v2_runtime_contact_sheet.jpg)

**Evidence scope:** seven timestamped samples at 0, 40, 80, 120, 160, 195 and 209 seconds, taken from a genuine 1920×1080, 15 fps, 210-second native CODESYS V2 GUI recording in built-in isolated simulation. Observed reset/start, IT zone 1 input from 10 to 18 kW, ambient input from 24 to 30 °C, changing virtual thermal/energy/PUE/capacity readback, and Stop with all six modeled chillers off and 0 kW cooling. This is a contact sheet of actual screenshots, not a continuous video attached to this repository or a physical installation.

**Partial GUI acceptance:** Chiller 1 fault and Reset tests / Run tests toggles were attempted but did not visibly latch; GUI test counters stayed at zero. The V2 GUI session does not establish full HMI acceptance or fault behavior. The separately executed V3 native core acceptance passed 11/11; V3 GUI operation has not been verified. The original source-stage table and limitations below are retained as historical evidence; the new GUI observations supersede the earlier no-capture statement only within this V2 scope.

Contact sheet SHA-256: `3282f01715ae3e62055825fb4765a54831a07bbbded596f88ccad2fb66bbdd98`. No physical controller, HVAC plant, calibrated field measurements, live grid or safety certification is claimed.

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
