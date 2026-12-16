# Mirrored source ontologies

The ODK build of MOCHO reads these files instead of fetching the ontologies at build time (`src/ontology/mocho-odk.yaml`, `mirror_from: file:///work/mirror_from/…`).
Each file keeps its own licence, which is not MOCHO's.
Their content also reaches `src/ontology/mirror/`, the import modules in `src/ontology/imports/` and the release files `mocho-full` and `mocho`.
Licences were checked on 2026-12-13, in the file itself or, where the file has none, in the upstream repository.

| File | Ontology | Version | Source | Licence |
|---|---|---|---|---|
| `RiC-O_1-1.rdf` | Records in Contexts Ontology (RiC-O) | 1.1 | <https://www.ica.org/standards/RiC/ontology> | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (in the file) |
| `aco-1.2.3.owl` | Audio Commons Ontology (ACO) | 1.2.3 | <https://w3id.org/ac-ontology/aco> | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) ([upstream LICENSE](https://github.com/AudioCommons/ac-ontology)) |
| `ddbedm-v1.0.ttl` | DDB Europeana Data Model profile (DDB-EDM) | 1.0 | built from the DDB-EDM specification by `scripts/build_ddbedm.py` in [anntanp/mocho](https://github.com/anntanp/mocho) (`ontology/ddbedm-v1.0.ttl` at `d2037ec`); imported as vocabulary only, 9 terms (`src/ontology/imports/ddbedm_terms.txt`), no logical axioms | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (as the DDB-EDM specification; no statement in the file) |
| `ebucoreplus.owl` | EBUCore+ | 2.0.0 | <http://www.ebu.ch/metadata/ontologies/ebucoreplus> | **[CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/)** (in the file) |
| `musicontology.owl` | Music Ontology | 2.1.5 | <http://purl.org/ontology/mo/> ([motools/musicontology](https://github.com/motools/musicontology)) | no licence statement found (checked 2026-12-13); RDF/XML converted from the upstream N3, `owl:imports` removed |
| `openwemi-20240119.ttl` | OpenWEMI | 2024-01-19 | <https://www.dublincore.org/specifications/openwemi/> | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) ([upstream LICENSE](https://github.com/dcmi/openwemi)) |
| `rda-5.4.9/xml/` | RDA Vocabularies, element sets | 5.4.9 | <https://github.com/RDVocab/RDA-Vocabularies> | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (in the files) |
| `rda-5.4.9/rda_all.owl` | RDA element sets, merged into one file | 5.4.9 | merged from `rda-5.4.9/xml/` | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (from RDA) |
| `catalog-v001.xml`, `rda-5.4.9/catalog-v001.xml` | OASIS catalogs mapping ontology IRIs to these files | — | this repository | — |

Some mirrors are pre-processed before the ODK reads them (spurious declarations and axioms removed); `src/ontology/imports/stripped-terms.tsv` lists each removal with its reason.

Retired in v2.0, no longer mirrored: DoCO, FaBiO, FRBR Core (its classes stay referenced by IRI), LIO and VRA Core.
