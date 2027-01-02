# Changelog

## [v2.1] — unreleased

### Corrections to the v2.0 entry

- The v2.0 entry says each renamed pair sits under its OpenWEMI relation. Only the WEMI pairs do (`expresses`, `embodies`, `exemplifies`, `represents` and their inverses); `adapts` / `adaptedBy` sit under `dcterms:relation` (`cls-D18`), `hasContributor` and `hasCreator` under DCMI properties and MOCHO's agent hubs, and `hasPublisher` under `mocho:hasContributor`.

### Changed

- The MO and AcO import modules are rebuilt from their seed; the v2.0 modules were stale and lacked ACO's `mo:available_as` ⊑ `aco:availableAs`, `mo:published_as` ⊑ `aco:publishedAs` and MO's `dc:title` annotations on 13 release types.
- `dc:title` and `dcterms:alternative` are annotation properties (`cls-D78`): DCMI gives `dc:title` no range, and an alternative title is a kind of title; the sub-property axioms `rico:title` ⊑ `dc:title` and `dcterms:alternative` ⊑ `dc:title` are withdrawn, and `rico:title` maps to `dc:title` by `skos:broadMatch` in the member SSSOM set.
- The six FRBR Core class tops (`frbr:ResponsibleEntity`, `Person`, `CorporateBody`, `Place`, `Event`, `Concept`) are removed, so MOCHO declares no FRBR Core class; `mocho:Place` sits below `dcterms:Location`; `mocho:Event` has no generic top (`cls-D80`).
- `mocho:Concept` is retired; `rico:Concept`, `crm:E55_Type` and `mo:ReleaseType` map to `skos:Concept` by `skos:closeMatch` in the member SSSOM set instead of sitting below `mocho:Concept` (`cls-D80`).
- 29 MOCHO terms that had no definition (the agent, place, time-span and event classes, the WEMI link properties, and `depicts`, `depictedBy`, `isContributorOf`, `isDedicateeOf`, `isReproductionOf`, `hierarchyType`, `hasIdentifier`, `mimeType`) now carry a `skos:definition` and, except `mimeType`, its `dcterms:source`; the `rdfs:comment` of `mocho:mimeType` and the FRBR Core comments of `mocho:adapts` and `mocho:adaptedBy` are replaced by the definitions. `edm:begin` and `edm:end` carry EDM's definition and comment as `rdfs:comment` (`cls-D67`).
- The definitions of `mocho:hasPlace` and its inverse `mocho:isPlaceOf` name events, as those of `mocho:hasTimeSpan` and `mocho:isTimeSpanOf` do. `crm:P11_had_participant`, `crm:P62_depicts` and `crm:P94_has_created` carry their CIDOC CRM label; these three and the two new members also carry a display label. `edm:hasType` has no label in DDB-EDM or EDM, so its label is MOCHO's (`cls-D83`).
- The member SSSOM set `mappings/mocho-members.sssom.tsv` has 141 rows (v2.0: 127): 11 `skos:closeMatch` rows for the FRBR Core and FaBiO link properties that v2.0 announced but lacked (`frbr:embodiment`, `embodimentOf`, `exemplar`, `exemplarOf`, `realization`, `realizationOf`, `relatedEndeavour`; `fabio:hasManifestation`, `isManifestationOf`, `hasRepresentation`, `isRepresentationOf`; `cls-D04`, `cls-D79`), the `rico:title` row (`cls-D78`), three `skos:Concept` rows in place of the four `mocho:Concept` member rows (`cls-D80`), and the member rows `crm:P7_took_place_at` ⊑ `mocho:hasPlace`, `crm:P4_has_time-span` ⊑ `mocho:hasTimeSpan` and `crm:E65_Creation` ⊑ `mocho:Event` (`cls-D83`). Its description explains a warning of sssom-py 0.4.16 on the two extension columns, which the file declares as the SSSOM schema requires.
- The definitions of `mocho:hasCreator` and of the nine role hubs `mocho:hasArchitect`, `hasArtist`, `hasAuthor`, `hasCommissioner`, `hasDedicator`, `hasDesigner`, `hasIssuer`, `hasPhotographer` and `hasSculptor`, and of their inverses, name items, so a record without a work carries its creator or other work-level agent on the item (`cls-D88`); the hubs keep no domain.

### Added

- `crm:P7_took_place_at` and `crm:P4_has_time-span`, with their CIDOC CRM 7.1.3 label and definition, as members of `mocho:hasPlace` and `mocho:hasTimeSpan`, for the place and time span of sector 6 (Museum) event nodes; the event type is `edm:hasType` from DDB-EDM v1.0, without a MOCHO hub (`cls-D83`).
- `crm:P12i_was_present_at`, with its CIDOC CRM 7.1.3 label and definition and a display label, links a record to each of its sector 6 (Museum) event nodes, whatever the event type; no MOCHO hub, as for `edm:hasType` (`cls-D83` second amendment).
- `crm:E65_Creation`, with its CIDOC CRM 7.1.3 label and definition and a display label, as a member of `mocho:Event` beside `crm:E5_Event` and `crm:E12_Production`, for sector 6 (Museum) Creation event nodes (`cls-D83` third amendment).
- RDA's datatype variant of `rdam:P30106` "has series statement" (`http://rdaregistry.info/Elements/m/datatype/P30106`), as a datatype property with its RDA 5.4.9 label and no hub, for series statements taken from a text `dcterms:isPartOf`, beside the datatype variant of `rdam:P30020` "is part of manifestation" (`cls-D84` second amendment).
- RDA's datatype variants of four Item elements, `rdai:P40028` "has note on item", `rdai:P40078` "has related timespan of item", `rdai:P40082` "has title of item" and `rdai:P40086` "has variant title of item" (`http://rdaregistry.info/Elements/i/datatype/…`), as datatype properties with their RDA 5.4.9 labels and no hub, for Item records, beside the datatype variant of `rdai:P40162` "has location of item" (`cls-D86` decision 8).
- `mappings/v2.0-to-v2.1.sssom.tsv` maps the v2.0 terms that v2.1 retires: `mocho:Concept` `skos:closeMatch` `skos:Concept` (`cls-D80`); `mappings/v1-to-v2.sssom.tsv` stays at v2.0.

## [v2.0] — 2026-12-17

v2.0 is not backward compatible with v1.x: the namespace, several property names and the set of source ontologies change. `mappings/v1-to-v2.sssom.tsv` maps each v1.x term to its v2.0 term; the v1.x IRIs are not kept in v2.0.

### Why

v1.0 defined each WEMI hub by a covering axiom (`mocho:Work` ⊑ `mo:MusicalWork` ⊔ `frbr:Work` ⊔ `crm:E89_Propositional_Object` ⊔ …). A covering axiom constrains the hub, not its members: no member instance is inferred to be at the hub, and records typed only with the hub are not flagged. v1.1 development reversed the direction (source class ⊑ hub, `2a19102`), which exposed two faults (`cls-D01 level-specific WEMI axioms`):

1. **Level axioms on general classes.** With `E89` ⊑ Work, `E73` ⊑ Expression and ⊑ Manifestation (`eee0cd4`), `E24` ⊑ Item, and CIDOC CRM's own `E73` ⊑ `E89`, a reasoner typed every information object, LRMoo's `F2` and `F3` included, as a Work, an Expression and a Manifestation at once.
2. **Disjoint levels.** FRBR Core could not serve as the top of the hubs: its four levels are pairwise disjoint, and RiC-O's `rico:RecordResource` (Work and Expression) and `rico:Instantiation` (Manifestation and Item) cannot sit under disjoint levels.

Before the v1.1 tag, `8856b44` and `f443fc4` stated level axioms only for classes their own source defines at a level, connected CIDOC CRM through LRMoo F1/F2/F3/F5, put the hubs under OpenWEMI and replaced the covering axioms by a SHACL warning; the v1.1 entry below does not list these. v2.0 retires the ontologies that no longer fit and makes every MOCHO term a hub between a generic top and the source terms (`cls-D03 hub rule`).

### Removed

- **VRA Core** (`d17fec0`, `cls-D02 VRA retired`): the museum object side had moved to CIDOC CRM (`s6-D02 CRM object side`), and the four VRA level axioms (`vra:Collection`, `vra:Image`, `vra:Work` ⊑ `mocho:Work`; `vra:Inscription` ⊑ `mocho:Expression`) broke the v1.1 level rule. Depiction moves to the hub `mocho:depicts`, with `crm:P62_depicts` below it.
- **FaBiO** (`d17fec0`, `cls-D04 FRBR Core retired` decision 2): builds on FRBR Core; `fabio:Item` ⊑ `mocho:Item` and the four `fabio:` link-property axioms removed; FaBiO properties map to MOCHO in SSSOM only.
- **FRBR Core** (`78c9f30`, `cls-D04`): import and every `frbr:` axiom removed; FRBR Core links stripped from the MO and AcO modules (`cls-D65 MO/AcO re-aligned with OpenWEMI`). Six classes (`frbr:ResponsibleEntity`, `Person`, `CorporateBody`, `Place`, `Concept`, `Event`) are declared by IRI, with their FRBR Core labels and definitions, as tops of MOCHO's context classes.
- **DoCO** (`78c9f30`, `cls-D05 DoCO retired`): library parts stay `rdac:C10007` "Manifestation", linked by the RDA whole-part properties; the kind of part is the DDB hierarchy-type concept.
- **LIO** (`78c9f30`, `tgdk-D18 LIO import dropped`): no longer maintained, and its levels of representation cannot express a chain of reproduction and derivation.
- **Four classes** (`55f355a`, `cls-D75 v1 → v2 SSSOM rows and successors`): `mocho:ImageManifestation` (`cls-D28`), `mocho:ImageObject`, `mocho:ImageWork` (`cls-D49`) and `mocho:ImmovableWork` (`cls-D22`). `mappings/v1-to-v2.sssom.tsv` maps each to its broader successor by `skos:broadMatch`: the first two to `mocho:Manifestation`, the last two to `mocho:Work`. A Media Library image record is now a `mocho:Item` with its own `mocho:Work`; built heritage is also `mocho:ImmovableHeritage` (`cls-D21`).
- **Music Ontology performance terms** (`d9af400`, `cls-D70 playbill performances`): `mo:performance_of`, `mo:performed_in`, `mo:usedInPerformance` and `mo:usesWork` leave the MO module. A playbill documents a performance by `crm:P70_documents`; `lrmoo:R80_performed` links the `lrmoo:F31_Performance` to the Work.

### Changed

- **Namespace** (`4df23d0`, `cls-D27 namespace move`): `https://ise-fizkarlsruhe.github.io/ddbkg/mocho#` → `https://w3id.org/mocho#`; ontology IRI `https://w3id.org/mocho/mocho.owl`; import IRIs `https://w3id.org/mocho/imports/<name>_import.owl`; `owl:priorVersion` points to v1.1.
- **Licence** (`4df23d0`): CC BY 4.0 for MOCHO's own terms and axioms.
- **Work–Manifestation link** (`64c88bc`, `cls-D06 property naming rule` decision 2): `mocho:isManifestationOf` → `mocho:manifests`, `mocho:hasManifestation` → `mocho:manifestedBy`, below `openwemi:manifests` / `openwemi:manifestedBy`; domain and range replaced by `schema:domainIncludes` / `schema:rangeIncludes` hints.
- **The other WEMI and descriptive link properties** (`55f355a`, `cls-D06 property naming rule` decisions 2, 4 and 6): `isRealizationOf` / `hasRealization` → `mocho:expresses` / `mocho:expressedBy`; `isEmbodimentOf` / `hasEmbodiment` → `mocho:embodies` / `mocho:embodiedBy`; `isExemplarOf` / `hasExemplar` → `mocho:exemplifies` / `mocho:exemplifiedBy`; `isRepresentationOf` / `hasRepresentation` → `mocho:represents` / `mocho:representedBy`; `isAdaptationOf` / `hasAdaptation` → `mocho:adapts` / `mocho:adaptedBy`; `contributor` → `mocho:hasContributor`; v1.0's `creator` and `publisher` → `mocho:hasCreator` and `mocho:hasPublisher`. Each pair sits under its OpenWEMI relation; none has a domain or range.
- **Edit file rebuilt from the frozen class design** (`55f355a`, with `a01b7b5` time span and `f812115` part hubs): `mocho-edit.owl` carries the class decisions up to `cls-D73`: hubs for agents, places, identifiers, time spans, parts and heritage, RDA object and datatype variants as hub members, and the vocnet concepts as individuals.
- **DDB-EDM** (`aa47560`, `cls-D60 EDM and DDB-EDM as vocabulary only`): imported as vocabulary only, without its logical axioms; `dcterms:PeriodOfTime` is declared a class (`fc3765a`, `cls-D62`).
- **Hierarchy type** (`24caf5e`, `cls-D23 mocho:hierarchyType`): `mocho:hierarchyType`, an object property to the vocnet hierarchy-type concept, replaces `ddb:hierarchyType`; `mocho:sector` and `mocho:mediaType` lose their domain.
- **Titles, identifiers and DC agent elements** (`cc5587b`, `cls-D76 dc titles and identifiers`): `dc:title`, `dc:identifier`, `dcterms:alternative`, `dc:creator`, `dc:contributor` and `dc:publisher` are declared data properties; `dcterms:alternative` and `rico:title` ⊑ `dc:title`, `rico:identifier` ⊑ `dc:identifier`. DDB-EDM v1.0 follows MOCHO's kinds (`60b8dea`): `dc:title` and `dc:identifier` become data properties, `dcterms:relation` and `dcterms:subject` object properties, `dcterms:title` an annotation property.
- **Time-span bounds** (`e2805d4`, `cls-D70 playbill performances`): `edm:begin` and `edm:end` are declared data properties, as in DDB-EDM v1.0, so the playbill performance's time span (`edm:occurredAt` to an `edm:TimeSpan`) uses only declared terms.
- **ROBOT report profile** (`3e83746`, `cls-D72 labels and repeats`): `src/ontology/profile.txt` reports a second `rdfs:label` (the display label) as WARN, not ERROR.
- **Imports** (`c634454`, `2b026a4`): RiC-O and OpenWEMI refreshed; every axiom stripped from an import is listed with its reason in `src/ontology/imports/stripped-terms.tsv`.
- **Documentation** (`widoco-sections/`): rewritten for v2.0 (WEMI levels, hubs, class structure, property hubs, changes from v1.x); the v1.x figures replaced by SVG figures.

### Added

- **SSSOM sets** (`dd9723c`, `cls-D75`): `mappings/v1-to-v2.sssom.tsv` (one row per v1.x term, 36 rows) and `mappings/mocho-members.sssom.tsv` (hub members and SKOS matches, 127 rows), both at `https://w3id.org/mocho/mappings/`.
- **Heritage level shape** (`9f678a5`, `cls-D47 heritage level by SHACL`): `src/shapes/mocho-heritage-wemi.shacl.ttl` requires tangible heritage to be also `mocho:Item` and intangible heritage `mocho:Work`, as validation, not inference.

### Known issues

- **IRI identifiers in DDB-EDM data**: GeMeA's `graph/ddbedm` writes some `dc:identifier` values as IRIs; with `dc:identifier` a data property in v2.0, that graph is outside OWL 2 DL when checked together with v2.0. `graph/mocho` writes them as `"<IRI>"^^xsd:anyURI` (`cls-D76`).
- **DDB-EDM v1.0 on its own is not OWL 2 DL**: DCMI's `dcterms:issued` dates on its terms, undeclared `dcam:` and `ore:` terms, and declarations of `rdf:type` and `rdf:value`. Loading it with v2.0 adds no further violation.

## [v1.1] — 2026-04-28

### Added

**Prefixes and declarations (Changes 1–2)**
- Prefixes `vocnet-sparte:` (`http://ddb.vocnet.org/sparte/`) and `vocnet-mt:` (`http://ddb.vocnet.org/medientyp/`)
- 15 declarations: 2 ObjectProperties (`mocho:sector`, `mocho:mediaType`) + 7 sparte + 6 mediatype named individuals

**New data property (Change 10)**
- `mocho:mimeType` — MIME type of the digital binary associated with a WebResource; domain `edm:WebResource`, range `xsd:string`; sourced from `binaries.binary[].mimetype` in the DDB JSON API (non-EDM field); distinct from `mocho:mediaType` (vocnet concept IRI / semantic category)

**New object properties (Change 3)**
- `mocho:sector` — links ProvidedCHO to DDB sparte concept; domain `edm:ProvidedCHO`, range `skos:Concept`; emitted by transform from provider-info.domains (not present as a direct triple in raw EDM)
- `mocho:mediaType` — links ProvidedCHO to DDB medientyp concept; domain `edm:ProvidedCHO`, range `skos:Concept`; emitted by transform from `edm.RDF.Concept[].about` (not present as a direct triple in raw EDM)

**Named individual labels (Change 4)**
- 13 English `rdfs:label` annotations: sparte001–007 (Archive, Library, Monument Preservation, Research, Media Library, Museum, Others) and mt001/002/003/005/007/010 (Audio, Photo, Text, Video, No digital representation, 3D Model)

**RDA/MO/RiC-O subproperty alignments — Pattern 2 (Change 6)**
- `rdaw:P10078` ⊑ `mocho:hasRealization`; `mo:performed_in` ⊑ `mocho:hasRealization`
- `rdae:P20231` ⊑ `mocho:isRealizationOf`
- `rdae:P20059` ⊑ `mocho:hasEmbodiment`; `rico:hasOrHadInstantiation` ⊑ `mocho:hasEmbodiment`
- `rdam:P30139` ⊑ `mocho:isEmbodimentOf`
- `rdam:P30103` ⊑ `mocho:hasExemplar`
- `rdai:P40049` ⊑ `mocho:isExemplarOf`
- `rdaw:P10072` ⊑ `mocho:hasManifestation`
- `rdam:P30135` ⊑ `mocho:isManifestationOf`
- `rdae:P20300` and `rdai:P40070` omitted — declared as `AnnotationProperty` in RDA imports; OWL 2 DL punning violation. See ADR §10.

**Upward SubClassOf axioms — Pattern 1 (Change 7)**
- mocho:Work (10): `mo:MusicalWork`, `frbr:Work`, `vra:Collection`, `vra:Image`, `vra:Work`, `crm:E89_Propositional_Object`, `ec:EditorialWork`, `rico:Record`, `rico:RecordResource`, `rico:RecordSet`
- mocho:Expression (9): `mo:MusicalExpression`, `frbr:Expression`, `vra:Inscription`, `rdac:C10006`, `crm:E73_Information_Object`, `aco:AudioExpression`, `rico:Record`, `rico:RecordResource`, `rico:RecordSet`
- mocho:Manifestation (7): `mo:MusicalManifestation`, `mo:Record`, `frbr:Manifestation`, `rdac:C10007`, `ec:MediaResource`, `aco:AudioManifestation`, `rico:Instantiation`
- mocho:Item (6): `mo:MusicalItem`, `fabio:Item`, `rdac:C10003`, `crm:E24_Physical_Human-Made_Thing`, `aco:AudioItem`, `rico:Instantiation`

### Fixed

**Subproperty direction — Pattern 2 (Change 5)**
- Inverted 10 wrong-direction SubObjectPropertyOf axioms: `hasEmbodiment`, `hasExemplar`, `hasManifestation`, `hasRealization`, `hasRepresentation`, `isEmbodimentOf`, `isExemplarOf`, `isManifestationOf`, `isRealizationOf`, `isRepresentationOf` were incorrectly declared as subproperties of FRBR/FaBiO; corrected so that FRBR/FaBiO properties are subproperties of mocho
- Not changed: `hasAdaptation`, `isAdaptationOf`, `relatedEndeavor` (direction is correct — mocho is correctly more specific than `frbr:relatedEndeavour`)

### Changed

**Reasoner (Change 8)**
- Reasoner remains HermiT — ODK 1.6 / ROBOT v1.9.8 supports only ELK, HermiT, and JFact via `robot reason --reasoner`; Openllet/Konclude not available. No change from v1.0.

**New native mocho classes (Change 9)**
- `mocho:ImmovableWork` (`rdfs:subClassOf mocho:Work`) — built heritage ProvidedCHOs (Baudenkmal, Wohnhaus, Denkmal); analogous to CIDOC-CRM E25 Human-Made Feature. Source: `goethe-faust/notes/image-type-class-mapping.md` §1.4 Group D.
- `mocho:ImageWork` and `mocho:ImageObject` class blocks already present in initial v1.1 commit.

**RDA bridge axioms on RDA's object variants (2026-11-28, `tgdk-D19 RDA object variant`)**
- The 8 RDA sub-property axioms of Pattern 2 now name RDA's object variant instead of the canonical element: `rdae:P20059` "has manifestation of expression", `rdam:P30103` "has exemplar of manifestation", `rdaw:P10072` "has manifestation of work", `rdaw:P10078` "has expression of work", `rdam:P30139` "has expression manifested", `rdai:P40049` "has manifestation exemplified", `rdam:P30135` "has work manifested", `rdae:P20231` "has work expressed" (e.g. `<http://rdaregistry.info/Elements/w/object/P10072>` ⊑ `mocho:hasManifestation`)
- The 8 object variants are declared object properties in mocho-edit.owl, with `rdfs:label` and `rdfs:comment`; RDA types them only as `rdf:Property`, and the build does not mirror RDA's object files
- Reason: RDA's canonical elements are imported as annotation properties, so a sub-property axiom under a mocho object property breaks OWL 2 DL once the element is in an import (the earlier case of `rdae:P20300` "has related item of expression" and `rdai:P40070` "has related expression of item"); OWL 2 DL profile check passes after the change

---

## [v1.0] — 2026-04-22

Initial release. WEMI alignment for DDB-EDM ProvidedCHO across RDA, FaBiO, FRBR, Music Ontology, ACO, CIDOC-CRM, VRA Core, LIO, DoCO, RiC-O.
