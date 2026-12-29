# MOCHO: Middle Ontology for Cultural Heritage Objects

MOCHO /ˈmo.tʃo/ is a middle ontology for the metadata of the [Deutsche Digitale Bibliothek](https://www.deutsche-digitale-bibliothek.de/) (DDB).
It links DDB records, which the DDB delivers in the Europeana Data Model (EDM), to the domain ontologies of the DDB sectors: RDA, Records in Contexts (RiC-O), CIDOC CRM with LRMoo, the Music Ontology, the Audio Commons Ontology (ACO) and EBUCore Plus.
MOCHO is a hub layer: each source class or property sits below a MOCHO hub, and each hub sits below a generic top where one exists (Dublin Core, OpenWEMI).
At the WEMI levels (Work, Expression, Manifestation, Item) the hubs sit below OpenWEMI, and a level axiom is stated only for classes that their own source defines at that level.
The [GEMEA](https://github.com/ISE-FIZKarlsruhe/gemea) /ɡəˈmeɪ.jə/ knowledge graph uses MOCHO for 27.5 million DDB objects.

Documentation: <https://w3id.org/mocho>

## 1. IRIs

| What | IRI |
|---|---|
| Term namespace | `https://w3id.org/mocho#` (e.g. `https://w3id.org/mocho#Work`) |
| Ontology (main release file) | `https://w3id.org/mocho/mocho.owl` (also `.ttl`, `.json`) |
| Other release files | `https://w3id.org/mocho/mocho-full.owl`, `https://w3id.org/mocho/mocho-base.owl` (also `.ttl`, `.json`) |
| Version 2.0 | `https://w3id.org/mocho/releases/2.0/<file>` |
| Import modules | `https://w3id.org/mocho/imports/<name>_import.owl` |
| Mapping v1.x → v2.0 | `https://w3id.org/mocho/mappings/v1-to-v2.sssom.tsv` |
| Mapping v2.0 → v2.1 | `https://w3id.org/mocho/mappings/v2.0-to-v2.1.sssom.tsv` |

The IRIs follow the [Ontology Development Kit](https://github.com/INCATools/ontology-development-kit) (ODK) with base `https://w3id.org/mocho`.
`https://w3id.org/mocho` and every term IRI resolve to the documentation in a browser and to the ontology for RDF clients (content negotiation: Turtle, RDF/XML, JSON-LD).
While the w3id.org entry is under review, these IRIs resolve only once w3id.org merges it; until then, use the [documentation](https://ise-fizkarlsruhe.github.io/mocho/) and the [release files](https://github.com/ISE-FIZKarlsruhe/mocho/releases) directly.

## 2. Release files

Each [release](https://github.com/ISE-FIZKarlsruhe/mocho/releases) carries nine files, also at the repository root:

| File | Content |
|---|---|
| `mocho-base.{owl,ttl,json}` | MOCHO's own terms and axioms, without the imported ontologies |
| `mocho-full.{owl,ttl,json}` | MOCHO with all import modules merged and reasoned (HermiT) |
| `mocho.{owl,ttl,json}` | the main release file, the same content as `mocho-full` |

## 3. Versions

| Version | Term namespace | Where |
|---|---|---|
| 2.0 | `https://w3id.org/mocho#` | this repository |
| 1.0, 1.1 | `https://ise-fizkarlsruhe.github.io/ddbkg/mocho#` | <https://ise-fizkarlsruhe.github.io/ddbkg/mocho/releases/1.0/>, <https://ise-fizkarlsruhe.github.io/ddbkg/mocho/releases/1.1/> (archived) |

v1.x term IRIs stay valid; [`mappings/v1-to-v2.sssom.tsv`](mappings/v1-to-v2.sssom.tsv) maps each v1.x term to its v2.0 term.
[`mappings/v2.0-to-v2.1.sssom.tsv`](mappings/v2.0-to-v2.1.sssom.tsv) maps the one v2.0 term that v2.1 retires, `mocho:Concept`, to `skos:Concept`.
Changes per version are in [CHANGELOG.md](CHANGELOG.md).

## 4. Repository layout

| Path | Contents |
|---|---|
| `src/ontology/mocho-edit.owl` | the edit file (OWL functional syntax) |
| `src/ontology/imports/` | ODK import modules, one per imported ontology |
| `src/ontology/mirror/` | mirrored copies the ODK build reads |
| `mirror_from/` | the source files of the imported ontologies ([README](mirror_from/README.md): source, version, licence) |
| `widoco-sections/` | text and configuration of the Widoco documentation |
| `mappings/` | the SSSOM sets: v1.x → v2.0, v2.0 → v2.1, and the hub members (`mocho-members.sssom.tsv`; sssom-py 0.4.16 warns on its two extension columns, see its description) |

## 5. Build

The ontology is built with the ODK in Docker; from `src/ontology/`:

```bash
# Quality checks, as in the CI (no import, pattern or mirror refresh)
sh run.sh make test IMP=false PAT=false MIR=false
# Release files for a version
sh run.sh make prepare_release VERSION=2.0
```

The import modules and mirrors are tracked, so the build and the quality checks need no import refresh.
A few axioms are removed from some mirrors and import modules after extraction; `src/ontology/imports/stripped-terms.tsv` lists each one with its reason.
As of v2.0 an import refresh is not yet reproducible from this repository; the removal rules move into `src/ontology/mocho.Makefile` in a release after v2.0.

## 6. Contributing

Changes go in through pull requests from a branch of this repository.
Please open an issue first for changes to classes, properties or axioms.

## 7. Licence

MOCHO's own terms and axioms (`mocho-base`, `src/ontology/mocho-edit.owl`) are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) ([LICENSE](LICENSE)).
`mirror_from/`, `src/ontology/mirror/`, `src/ontology/imports/`, and the release files `mocho-full` and `mocho` contain content of third-party ontologies under their own licences, among them CC BY-SA 3.0 (EBUCore Plus); see [mirror_from/README.md](mirror_from/README.md).
The documentation text and figures in `widoco-sections/` are licensed under CC BY 4.0, except the photograph of the figure vessel *Hand/Faust* in `widoco-sections/images/mocho-class-structure.svg`, which is from the [DDB record](https://www.deutsche-digitale-bibliothek.de/item/7NBEMRVLI5TBCFODES5X22QRYHRTO6AI) under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/).

## 8. Citation

See [CITATION.cff](CITATION.cff).

## 9. Contact

Mary Ann Tan, [FIZ Karlsruhe](https://www.fiz-karlsruhe.de/), Information Service Engineering (GitHub: [anntanp](https://github.com/anntanp)).
