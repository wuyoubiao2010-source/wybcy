# Plan: Geräteunterstützung für Cyanide Terminus generalisieren

Stand: 29. Dezember 2026. Grundlage: 168 Issues im Repo (116 offen mit Label `device-profile`), der Stand von `fixes/beta-6` und die Kernelcache-Sammlung unter `.work/ios27-offsets/kernelcache`.

## Kernbefund

Die fehlende Geräteunterstützung kommt nicht daher, dass uns Informationen fehlen. 108 von 116 offenen Geräte-Issues enthalten bereits den vollständigen Block aus "Share Device Info". Das Problem ist die Architektur: Cyanide schaltet jedes Modell/Build-Paar über statische Tabellen im App-Code frei. Upstream Terminus arbeitet dagegen ohne Geräteprofile und leitet alles zur Laufzeit aus dem exakten Kernelcache und der ANE-Hardware ab.

Deshalb kostet jedes neue iOS-Build und jede Modellvariante einen App-Release. iOS 27 erscheint inzwischen im Wochenrhythmus. Bei der aktuellen Datenlage kann ein großer Teil der offenen Requests ohne neue Offsets und ohne neues App-Build bedient werden.

## Was die Issues zeigen

| Kennzahl | Wert |
| --- | --- |
| Offene Geräte-Issues mit Modell und Build | 118 |
| Davon auf den Haupt-Builds (24A446, 24A437/24A435, 24B119, 24B156, 24A94425, 24B91034) | 83 |
| Davon auf Paaren, für die in `tools/terminus/device_profiles/` schon ein Profil liegt | 46 |
| Kernelcache vorhanden, Profil fehlt | 12 |
| Nur Beta-Builds ohne Firmware im lokalen Bestand | 60 |
| iPad-Issues | 18 |
| Kernelcaches im lokalen Bestand | 250 Dateien (66–81 MB), aber nur 103 verschiedene Kernel |
| Kernelcache-Gruppen mit mehreren Modellen | 71, größte Gruppe 8 Modelle |

Die größte Gruppe sind 46 Issues, die ein Paar melden, das bereits ein Profil hat. Die Nutzer haben vermutlich eine ältere Beta installiert, oder das Profil ist nicht in `TerminusCyanideOffsetsSupported()` freigeschaltet, oder es scheitert still. Beispiele sind iPhone12,5 und iPhone15,2 auf 24A446 mit je vier Issues.

Der zweite große Block sind 60 Issues auf Beta-Builds wie 24A5390f, 24B5089g oder 24A5380h. Diese Firmwares sind nach dem Release oft nicht mehr über die Apple-CDN erreichbar. Für sie muss jemand die Firmware mit Entwickleraccount oder aus dem OTA-Update beitragen.

Bei der Auswertung sind wir auf 103 verschiedene Kernel für 250 Kernelcaches gekommen. In vielen Fällen nutzen mehrere Modelle denselben Kernel. Auf 24A446 sind zum Beispiel iPhone13,1, 13,2 und 13,4 identisch, ebenso iPhone14,2, 14,4 und 14,5, und auf iPad13,4 bis iPad13,11 ist der Kernel sogar achtmal gleich. Diese Duplikate werden heute pro Modell gepflegt.

iOS 27.3 Beta 1 (`24C5037i`) schließt den ANE-Parser-Bug und die KASLR-Lücke. Dort ist nichts zu unterstützen. Die App sollte das klar anzeigen statt "Not Supported".

## Externe Datenquelle: ios-offsets-db (über lara-f2)

Der Lara-Port [Ping-2o/lara-f2](https://github.com/Ping-2o/lara-f2) enthält selbst keine Gerätedaten. Er lädt alles zur Laufzeit aus [Ping-2o/ios-offsets-db](https://github.com/Ping-2o/ios-offsets-db) (MIT-Lizenz). Dieses Repo ist eine CI-Pipeline, die genau das tut, was Workstream D unten vorsieht. Sie zieht Apple-Firmware über ipsw.me und AppleDB, extrahiert Offsets mit OffsetFinder2 und den Terminus-Tools und veröffentlicht signierte Profile über einen Cloudflare-Worker. Stand 28.12.2026:

| Punkt | Inhalt | Bezug zu Cyanide |
| --- | --- | --- |
| Umfang | 87 Geräte, 1557 Builds, 29 Build-IDs (35 iPhones, 52 iPads). Abgedeckt sind 27.0 Beta 1 bis 27.2.1 inklusive aller Betas (24A5355q, 24A5390f, 24B5089g, 24B5099f, 24B5110a …), die Aliase für vorinstallierte Builds (24A94425, 24A94232, 24B91034, 24B91020) und einige 27.3-Samples | Deckt 116 der 118 Paare aus den offenen Issues ab. Es fehlen nur iPhone12,1 / 24B120 und iPhone14,7 / 24D494E |
| Format | `profiles/terminus/device_profiles/<machine>-<build>.json` im Cyanide-Schema. Es enthält die gleichen `addresses`-Felder plus `host_vm_info64_size`, `scratch_size` und `text_exec_probe_size` | Kann direkt gegen unsere Profil-JSONs gelegt werden |
| Kernel-Abgleich | 216 Profile haben exakt die SHA-256 unserer lokalen Kernelcaches | Gleiche Apple-Quelle, keine fremden Builds |
| Templates | 5249 Template-Referenzen, alle byte-identisch zu `target.m`. Der Katalog hat 18 Familien. Cyanide fehlen `read_s5`, `zero_s5`, `read_s10` und `zero_s10` | Subtyp 5 (A15/A16) und 10 (A19) nutzen dort native Modelle, in Cyanide laufen sie über den generischen Zero |
| ANE-Plan pro Build | `geometry_class` (redirect, legacy, beta_hybrid, fixed_273), `plan_supported` und `unsupported_reasons`. 1266 Profile mit Plan, 291 ohne | Erklärt mehrere offene Cyanide-Bugs (siehe unten) |
| RemoteCall und Layout | `remote_call`, `vm_map_pmap`, `va_layout` (39/42 Bit), `slide_leak` je iOS-Version, `slide_pin` | Die per-Modell-Tabellen aus `offsets_24a94425.h` werden überflüssig |
| Reifegrad | Jedes Profil steht auf `candidate`, `runtime_validated: false`, aber mit `evidence` pro Feld | Gleicher Stand wie unsere Rows: abgeleitet, nicht validiert |

Drei Funde passen zu konkreten Cyanide-Issues. Sie sind Anhaltspunkte, keine bestätigten Fixes.

- **iPhone 11 auf 27.0/27.0.1 (#184, #169, #53):** Die DB markiert `iPhone12,x` auf 24A446 als `subtype3_nonlegacy`, also h12 mit redirect-Geometrie ohne bestätigten Plan. Cyanide schaltet das Build trotzdem frei.
- **iPhone 17 auf 24B156 (#126):** Die DB klassifiziert die Geometrie als `legacy` und listet `TransientZeroWrite` als fehlend. Cyanides `target.m` setzt für Subtyp 9 aber immer den Two-Map-Plan. Das passt zum Symptom "zero64 loaded=1".
- **RemoteCall-Panic auf 42 Bit (#140):** lara-f2 hat auf iPhone18,3 / 24B156 dasselbe "Kernel tag check fault" im RemoteCall-Init ([lara-f2 #226](https://github.com/Ping-2o/lara-f2/issues/226)). Der Fehler steckt im Terminus-42-Bit-Pfad und ist nicht Cyanide-spezifisch.

lara-f2 bestätigt auf Hardware bisher wenig: iPhone13,2 / 24A446 läuft, auf iPhone12,8 / 24B156 kommt Kernel-R/W hoch, und RemoteCall scheitert auf iPad14,8 und iPhone18,3. Für iPad16,4 / 24A5370h endet der Lauf mit `PROC_FAIL`.

Für die Nutzung folgt daraus: Wir übernehmen die Rohdaten der DB in unsere eigene Pipeline, prüfen sie dort gegen Kernel-SHA, `compare_kernelcaches.py` und Template-Hashes und signieren sie mit unserem eigenen Key. Fremd signierte Profile laden wir nicht direkt in die App. Cyanide schreibt damit in den Kernel, und die Vertrauenskette muss bei uns liegen. Die Pipeline im DB-Repo lässt sich als Vorlage übernehmen: `scripts/batch.py`, `extract_build.py`, `apply_aliases.py`, `export_profiles.py`.

## Stand der Pull Requests (29.12.2026)

Upstream Terminus ist aktuell. Cyanide baut auf `ab98ffe` und hat `413245e` (Terminus #60) übernommen. Danach kam nur #61, ein CI-Runner. Kern-R/W und RemoteCall-Layout sind dort seit 27./28.12. vollständig dynamisch, es gibt keine Profiltabelle mehr. Auf Hardware validiert sind iPhone 11, 11 Pro, 11 Pro Max und SE 2 (24B156 bzw. 24A446), iPad mini A17 Pro, iPhone 18 Pro (24A446) und iPhone Duo (24A94425). Der Demo-RemoteCall lief auf dem iPhone 18 Pro mit 42-Bit.

| PR | Inhalt | Status | Empfehlung |
| --- | --- | --- | --- |
| Terminus #62 | iPhone 11 auf 24B120 über den 24B119-Kernelcache. PartialZip akzeptiert jetzt eine HEAD-Antwort ohne `Accept-Ranges` und prüft stattdessen die erste Range-Antwort (206) | Offen, auf Gerät validiert | Übernehmen. Behebt "Server does not support range requests" (#142, #98, #140) und deckt #171 ab |
| Terminus #63 | iPhone18,3 auf 24A5370h: `pacibsp` als Funktionsstart, Hybrid-Geometrie, generischer Zero mit `acceptsCompletedLoad` | Offen, auf Gerät READY | Übernehmen, ergänzt die `beta_hybrid`-Geometrie |
| Cyanide #13 | `xpaci()` verändert MTE-getaggte Kernelzeiger nicht mehr. Bisher wurden Bits 59:56 zu `0xf`, was genau den "Kernel tag check fault" auslöst. Dazu iphone18,4-24A437 und `-TerminusNoBulk` | Konflikt, Tester prüft gerade | MTE-Teil sofort als generischen Fix übernehmen |
| Cyanide #197 | Shared-Cache-Slide auf dem Gerät finden (0x640). Dazu appledb-Crash, wenn `type` ein Array ist | Erster Teil als Testbuild beim Tester, iPhone16,2 bestätigt | appledb-Teil mit übernehmen |
| Cyanide #163 | allproc/kernproc iPhone16,1-24B156, Live-Slide für alle Nicht-A13-Ziele, APFS-Fallback | Kern als Testbuild beim Tester | Cleaner-Teil separat prüfen |
| Cyanide #156 | H17-RemoteCall iPhone17,3-24B156, Speicherdruck-Behandlung | Konflikt | Inhalt geht im Manifest-Import auf, Memory-Teil prüfen |
| Cyanide #103 | iPhone18,3-24B156-Offsets, `proc_name` 0x55c statt 0x56d, RemoteCall ohne PAC-Signierer (LiveContainer) | Konflikt, Tweak auf Gerät angewendet | `proc_name`-Hinweis und no-PAC-Zweig sind generisch wertvoll |
| Cyanide #70 | iPhone13,3-24A446 A14/H13 nativ | Konflikt, RemoteCall-Target in Beta 5 | Extraction-Script als Vorlage für die Pipeline |
| Cyanide #159 | allproc für iPhone14,2 bis 14,5 auf 24A446 | Mergebar, ohne Review | Kurz mergen oder über das Manifest lösen |
| Cyanide #38 | allproc/kernproc iPhone18,3-24B119, `vm_named_entry_size` 0x28 bei Wide-VA | Konflikt | Wide-VA-Größe ist ein generischer xnu-13432-Fix |
| Cyanide #18, #26 | iPhone13,2-24A446, appledb-Pins für iPhone 12 | Offen | #18 durch #70/Beta 5 erledigt. Pins werden mit dem Mirror-Mechanismus überflüssig |

Sechs der zehn Geräte-PRs kollidieren mit `main`, weil sie dieselben statischen Tabellen ergänzen. Das ist die Hauptkostenstelle: Ein PR pro Gerät, jeder mit Rebase. Mit dem Manifest-Import werden die gerätespezifischen Teile zu Daten, und nur die generischen Fixes müssen in den Code. Dazu gehören MTE-Erhalt in `xpaci()`, appledb-Arrays, PartialZip, `pacibsp`, Wide-VA-Größen und die Live-Slide-Auflösung.

## Ursachen

| Ursache | Beleg im Code oder in Issues | Wirkung |
| --- | --- | --- |
| Statische Paar-Tabellen | `kProfiles[]` in `target_profile.m`, Allowlist ab Zeile 181 in `terminus_backend.m` (ca. 1600 Zeilen), `KRWDuoRemoteCallCurrentTarget()` in `offsets_24a94425.h`, `build_alias.h` | Jedes neue Build oder Modell braucht einen App-Release |
| Kernel-Duplikate werden nicht genutzt | 147 von 250 Kernelcaches sind Duplikate. `build_alias.h` listet 24A435/24A437 nur von Hand auf | Doppelte Arbeit pro Modell und Build |
| Profile ohne Prüfung | Fork-portierte Rows ohne `kernel_sha256` und ANE-Geometrie (#126, #81) | `zero64` erreicht die post-store-Reject-Prüfung nicht, `ack_ready=0` (#88), Regression auf dem 12 Pro Max (#160) |
| Kernelcache-Bezug ist fragil | PartialZip scheitert an Proxys ("Server does not support range requests", #142, #98). Apple liefert ältere Builds nicht mehr aus (#88) | Auch unterstützte Geräte starten nicht |
| Kein Rückkanal für Testergebnisse | Tester posten Logs manuell in Issues | Validierung bleibt beim Entwickler hängen |
| Status ist in der App nicht sichtbar | "Not Supported" zeigt keinen Stand, keine Version | Nutzer melden bereits gepflegte Paare erneut |

## Zielbild

Drei Änderungen lösen den Großteil des Problems. Alle drei bauen auf dem auf, was Upstream Terminus schon tut.

**1. Profile hängen an der Kernel-Identität, nicht am Modell.** Der App berechnet nach dem Download die SHA-256 des Kernelcaches und schlägt sie in einem Manifest nach. Ein Kernel kann vielen Modellen dienen, daher deckt ein Eintrag automatisch die ganze Modellgruppe ab. Neue Builds mit identischem Kernel (wie heute 24A435/24A437) brauchen dann keinen Code, sondern nur einen Manifest-Eintrag.

**2. Das Manifest kommt aus dem Repo statt aus dem Binary.** `profiles.json` enthält pro Kernel-SHA das Profil, die RemoteCall-Offsets als Daten, den Status (`candidate`, `kernel-rw`, `tweaks`, `broken`) und bekannte Probleme. Die App lädt es über `raw.githubusercontent.com` wie den Tweak-Source, cached es und fällt auf die eingebettete Kopie zurück. Neue Builds und Offset-Korrekturen gehen damit ohne App-Release raus. Weil die Offsets zu Kernel-Schreibzugriffen führen, muss das Manifest mit einem festen Ed25519-Key im Binary signiert sein.

**3. Ein Selbsttest ersetzt die Allowlist.** Statt `TerminusCyanideOffsetsSupported()` läuft bei jedem neuen Kernel ein Probe-Modus mit rein lesenden Schritten. Er prüft den Kernel-Header, löst eigenes proc/task über den Live-Resolver auf und findet SpringBoard über `kernproc`. Danach vergibt die App den Stand `supported`, `kernel-rw` oder `tweaks`. Unbekannte Paare sind nicht gesperrt, sondern "experimental" und brauchen ein Opt-in mit Warnung.

Zusammen heißt das: Die 103 vorhandenen Kernel werden zu Manifest-Einträgen, jeder Eintrag deckt seine ganze Modellgruppe ab, und neue Builds kommen über die Pipeline dazu.

## Workstreams

### A. App: Kernel-Identität, Manifest und Probe-Modus

1. SHA-256 des geladenen Kernelcaches berechnen (CommonCrypto, unter einer Sekunde für 80 MB) und das Ergebnis zusammen mit Modell und Build in `TerminusProberGenerateDeviceInfo()` aufnehmen.
2. `KRWOffsetsBuild()` und die Allowlist in `terminus_backend.m` durch einen Manifest-Lookup ersetzen: exakte SHA, dann Modell/Build, sonst experimental. Die bestehende Tabelle bleibt als eingebetteter Fallback.
3. Die JSON-Felder eines Manifests in `KRWTargetProfile` übernehmen. Die Profil-JSONs aus `tools/terminus/device_profiles/` sind schon fast im richtigen Format.
4. Auf dem "Not Supported"-Screen den Stand anzeigen, zum Beispiel "iPhone 16 Pro, 27.2.1 (24B156): Kernel R/W bestätigt, Tweaks noch nicht getestet" oder "Experimental, auf eigenes Risiko". Mit Link auf das passende Issue.
5. Im Settings-Menü "Experimental profiles" als Opt-in. Der erste Lauf nach dem Probe-Modus startet mit SBCustomizer, wie in `CONTRIBUTING-offsets.md` beschrieben.
6. iOS 27.3 und neuer gesondert erkennen (`kern.version`, Build ab `24C5037i`) und melden, dass Apple den Fehler geschlossen hat.

### B. Geräteunabhängiger RemoteCall-Pfad

`rc_layout.m` (seit 28.12. portiert) löst proc, task, thread und ipc schon live auf. Auf 42-bit-Kerneln überschreibt `KRWDuoRemoteCallOffsetsEffective()` fast alle Felder aus der statischen Tabelle. Der statische Duo-Target (`KRWDuoRemoteCallCurrentTarget()`) ist aber weiter Pflicht, und der Duo-Pfad verlangt einen "authenticated worker I/O session".

1. 42-bit: Das Live-Layout wird die Hauptquelle, der statische Target nur noch als Fallback für VM/pmap, uthread/sigacts und CPU-Daten. Diese wenigen Felder werden dynamisch aufgelöst oder aus dem Manifest geladen. Dann funktioniert jeder A17-Pro- oder neuer Kernel ohne eigene Row.
2. 39-bit (A13 bis A16): Hier bleiben die Tabellenwerte maßgeblich. Sie werden nicht mehr von Hand gepflegt, sondern von `rcfinder.py` in der CI aus dem Kernelcache abgeleitet und als Daten ins Manifest geschrieben.
3. Carrier-Geometrie (HWX, `zero64`, `ack`-Cache): Jede Manifest-Row braucht `kernel_sha256` und eine Referenz auf die Prüfung mit `compare_kernelcaches.py`. Rows ohne SHA werden auf `candidate` zurückgesetzt. Das behebt die Klasse #126, #81 und #88.

### C. Kernelcache beschaffen

Der App-interne Download bleibt der erste Weg. Drei Fallbacks kommen dazu:

- **Mirror-Liste im Manifest.** Pro Kernel-SHA stehen mehrere URLs: Apple-CDN aus `appledb.dev`, das IPSW von `updates.cdn-apple.com` und ein GitHub-Release-Asset. Für die aktuellen Builds werden die wichtigsten Kernel-Gruppen (eine Datei pro Gruppe, nicht pro Modell) als Assets gehostet. 103 Kernel à ca. 75 MB sind zu viel fürs Repo, aber die aktuellen Gruppen pro Chip-Familie sind es nicht.
- **Import aus "Dateien".** Ein Knopf "Kernelcache importieren" für Nutzer, die ihn am Mac mit `ipsw download ipsw --kernel` geholt haben. Das löst auch das Proxy-Problem aus #142 und das Problem abgelaufener Builds aus #88.
- **PartialZip-Fehler erklären.** Bei "range requests" eine klare Meldung mit Hinweis auf Import statt drei identischer Retries.

### D. CI-Pipeline: Offsets automatisch ableiten

Eine GitHub-Actions-Pipeline macht aus einem Request ein Profil, ohne dass jemand einen Mac anwirft:

0. **Import:** die 1557 Terminus-Profile aus `ios-offsets-db` einmalig einlesen, gegen unsere Kernel-SHA und Templates prüfen und als eigene Manifest-Einträge mit `status: candidate` übernehmen. Das deckt die 116 offenen Paare ab, ohne neue Ableitung.
1. **Sweep:** nächtlich `ipsw.me`-API abfragen. Für jede aktuell signierte Build und jedes iOS-27-Gerät (iPhone12,x bis 19,x, iPads) das Build einsammeln. Vor der eigenen Ableitung im DB-Repo nachsehen, ob ein Eintrag mit gleicher SHA existiert.
2. **Firmware holen:** pro Kernel-Gruppe einmal. `ipsw download ipsw --device … --build … --kernel` oder `remotezip`, danach SHA-256. Gibt es die SHA schon, ist nichts zu tun (Duplikat).
3. **Ableiten:** `tools/Terminus/tools/target_profile.py` für die Basisadressen, `rcfinder.py` mit der Referenz desselben Chips, `compare_kernelcaches.py` gegen die Referenz. Für 42-bit-Kernel nur, wenn ein statisches Feld fehlt.
4. **Prüfen:** `tests/terminus-profiles` und ein neuer Schema-Check fürs Manifest.
5. **Ausliefern:** PR mit `status: candidate` und `evidence`. Ein Maintainer prüft die Evidenz und signiert die neue Manifest-Version. Ein PR-Bot kommentiert das zugehörige Issue mit dem Stand.

Betas (24A5390f, 24B5089g und ähnliche) kommen nicht über die freie API. Für sie braucht es eine Firmware aus einem Dev-Account. Ein Issue-Template "Firmware für Beta-Build beisteuern" mit Anleitung `ipsw download ipsw --device X --build Y --kernel` reicht dafür.

### E. Informationssammlung: Script oder IPA?

Ein eigenes Script für Endnutzer ist nicht nötig. Die Modell- und Build-Daten sind bereits zu 93 % da. Was fehlt, kann die bestehende App liefern:

- **Kernel-Hash** in "Share Device Info" (Schritt A1). Ein Request ist damit sofort einem Profil oder einer Kernel-Gruppe zuzuordnen.
- **Probe-Report** (existiert als "Offset Probe report", siehe #126). Ihn in "Share Device Info" verlinken.
- **Kernelcache exportieren.** Nur nötig, wenn der Build nicht mehr signiert ist und weder Mirror noch Apple-CDN liefern. Optional als "Zur Unterstützung beitragen".

Ein Desktop-Script bleibt sinnvoll, aber für Maintainer und Contributor: genau die Pipeline aus Workstream D, die lokal mit `gh` und `ipsw` läuft.

### F. Issue-Triage

Ein Skript auf Basis von `gh`, das jedes offene `device-profile`-Issue gegen das Manifest prüft:

| Lage | Antwort und Label |
| --- | --- |
| Kernel im Manifest mit Status `tweaks` oder `kernel-rw` | "Unterstützt ab Cyanide X. Bitte aktualisieren." Label `supported-in-release`, Issue schließen |
| Kernel im Manifest als `candidate` | "Offsets sind drin, Beta X testet sie. Opt-in unter Experimental." Label `testing` |
| Kernelcache da, Profil fehlt | Pipeline auslösen, dann `in-derivation` |
| Beta-Build ohne Firmware | Nach Firmware fragen, `needs-firmware` |
| iPad | Sammel-Issue "iPad support", Einzel-Issues dorthin verweisen |

Dazu kommt eine generierte Support-Matrix aus dem Manifest für README, Release Notes und den "Not Supported"-Screen. Dann ist die Liste nicht mehr doppelt gepflegt.

### G. iPad

Upstream Terminus hat iPad mini (A17 Pro) auf 24B156 validiert, der 42-bit-Pfad läuft dort. Cyanide hat die VM-Map, RemoteCall und den Process Viewer für iPads nicht portiert, und ein Lauf auf dem iPad Air 5 (M1) ist abgestürzt. Der Crash stammt aus der M1-Pointer-Behandlung (`RCKernelUsesMTE()`, M1 nutzt PAC statt MTE). 48 Paare hängen daran, für alle liegt der Kernelcache vor. Das ist ein eigener Workstream nach B: erst Air 5 (M1) stabil bekommen, dann über den 42-bit-Pfad die übrigen M-Chips, zuletzt A14/A15-iPads.

## Reihenfolge

| Phase | Inhalt | Ergebnis |
| --- | --- | --- |
| 0, wenige Tage | Triage-Skript ausführen, die 46 Paare mit vorhandenem Profil beantworten. Die 12 Paare mit Kernelcache per rcfinder ableiten. ios-offsets-db gegen unsere Kernel-SHA prüfen und importieren. Support-Matrix generieren | Ca. ein Drittel der offenen Issues beantwortet, ohne Codeänderung. Nach dem Import sind Profile für 116 der 118 Paare vorhanden |
| 1, 1–2 Wochen | Kernel-Hash in Device Info, Manifest mit SHA-Lookup, Experimental-Opt-in, Probe-Modus statt Allowlist, Kernelcache-Import, `build_alias.h` über SHA | Neue Builds mit gleichem Kernel ohne Release, unbekannte Geräte startbar |
| 2, 2–4 Wochen | RemoteCall-Offsets als Daten, 42-bit-Live-Resolver als Hauptpfad, CI-Pipeline mit nächtlichem Sweep, Triage-Bot, signiertes Manifest | Neue iOS-Versionen sind am nächsten Tag abgedeckt, Maintainer prüft nur noch |
| 3, offen | iPad (erst Air 5 M1), M1-Pointer-Fix | 48 iPad-Paare |

Phase 1 hat den größten Hebel für die Issue-Flut. Phase 2 verhindert, dass die Flut mit jedem iOS-Update wiederkommt.

## Risiken

- **Remote-Offsets sind gefährlich.** Falsche Werte führen zu Kernel-Panics. Signatur, Schema-Prüfung, CI-Tests und der Probe-Modus vor jedem Schreibzugriff sind Pflicht. Experimental bleibt Opt-in.
- **Experimental erzeugt neue Panic-Issues.** Das Issue-Template sollte Panic-Logs automatisch anfordern. Panics selbst sind unkritisch, Datenverlust ist es nicht.
- **Größe.** Kernelcache-Mirrors nur pro Kernel-Gruppe der aktuellen Builds hosten, nicht pro Modell.
- **Upstream-Sync.** `rc_layout.m` stammt aus dem Terminus-Demo. Änderungen dort sollten regelmäßig übernommen werden, damit die dynamische Auflösung mit dem Upstream mithält.

## Anhang

`device-gaps.csv` (liegt in `.work/devices/`) listet alle 118 offenen Geräte-Issues mit Modell, Build, Lage und Issue-Nummer. Die Datei ist die Eingabe für das Triage-Skript aus Phase 0. `ios-offsets-db-coverage.csv` ergänzt jedes Paar um den DB-Status, die Geometrie-Klasse, `plan_supported`, die Ausschlussgründe und die Kernel-SHA.
