## Customize Makefile settings for mocho
## 
## If you need to customize your Makefile, make
## changes here rather than in the main Makefile

## -----------------------------------------------------------------------
## MO and AcO import modules without FRBR Core (cls-D65 MO and AcO re-aligned
## with OpenWEMI; cls-D04 FRBR Core retired amendment; strip manifest
## imports/stripped-terms.tsv rows 13-14; mocho issue draft 24 C1c).
##
## Same recipe as the generic slme rule "Default module type (slme)" of the
## ODK Makefile, plus one step: robot remove drops every axiom whose
## signature has a FRBR Core IRI (class parents, property parents, domains,
## ranges, declarations). --trim true is needed: with --trim false ROBOT
## removes only axioms whose objects are all selected. These explicit rules
## take precedence over the generic pattern rule. After every update_repo,
## compare these recipes with the generic one and carry over ODK changes.
## The mo rule has one more step: it drops dcterms:source, which MO types
## as an ObjectProperty (parent of mo:derived_from); MOCHO keeps it an
## annotation property (cls-D26 decision 2; stripped-terms.tsv row 2;
## MD-07 Strip rules outside ODK). No script runs after a rebuild.
## -----------------------------------------------------------------------
ifeq ($(IMP),true)
$(IMPORTDIR)/aco_import.owl: $(IMPORTDIR)/%_import.owl: \
			   $(MIRRORDIR)/%.owl $(IMPORTDIR)/%_terms.txt \
			   $(IMPORTSEED) | all_robot_plugins
	$(ROBOT) annotate --input $< --remove-annotations \
		 odk:normalize --add-source true \
		 extract --term-file $(IMPORTDIR)/$*_terms.txt $(T_IMPORTSEED) \
		         --force true --copy-ontology-annotations true \
		         --individuals include \
		         --method BOT \
		 remove $(foreach p, $(ANNOTATION_PROPERTIES), --term $(p)) \
		        --term-file $(IMPORTDIR)/$*_terms.txt $(T_IMPORTSEED) \
		        --select complement --select annotation-properties \
		 remove --select "<http://purl.org/vocab/frbr/core#*>" \
		        --signature true --trim true --preserve-structure false \
		 odk:normalize --base-iri $(URIBASE) \
		               --subset-decls true --synonym-decls true \
		 repair --merge-axiom-annotations true \
		 $(ANNOTATE_CONVERT_FILE)

$(IMPORTDIR)/mo_import.owl: $(IMPORTDIR)/%_import.owl: \
			   $(MIRRORDIR)/%.owl $(IMPORTDIR)/%_terms.txt \
			   $(IMPORTSEED) | all_robot_plugins
	$(ROBOT) annotate --input $< --remove-annotations \
		 odk:normalize --add-source true \
		 extract --term-file $(IMPORTDIR)/$*_terms.txt $(T_IMPORTSEED) \
		         --force true --copy-ontology-annotations true \
		         --individuals include \
		         --method BOT \
		 remove $(foreach p, $(ANNOTATION_PROPERTIES), --term $(p)) \
		        --term-file $(IMPORTDIR)/$*_terms.txt $(T_IMPORTSEED) \
		        --select complement --select annotation-properties \
		 remove --select "<http://purl.org/vocab/frbr/core#*>" \
		        --signature true --trim true --preserve-structure false \
		 remove --term http://purl.org/dc/terms/source \
		        --signature true --trim true --preserve-structure false \
		 odk:normalize --base-iri $(URIBASE) \
		               --subset-decls true --synonym-decls true \
		 repair --merge-axiom-annotations true \
		 $(ANNOTATE_CONVERT_FILE)
endif

## -----------------------------------------------------------------------
## OpenWEMI module (yaml module_type: custom; MD-07 Strip rules outside ODK;
## stripped-terms.tsv row 15). Same recipe as the generated "Module for
## ontology: openwemi (mirror)" rule of ODK v1.6, plus one step: robot remove
## drops the AnnotationProperty declarations of dct:creator, dct:date and
## dct:title that the OpenWEMI ontology header leaves behind after
## --remove-annotations. Full IRIs and "Declaration" as for ddbedm: ROBOT
## does not read the input file's prefixes. After every update_repo,
## compare this recipe with the generic mirror recipe.
## -----------------------------------------------------------------------
ifeq ($(IMP),true)
$(IMPORTDIR)/openwemi_import.owl: $(MIRRORDIR)/openwemi.owl | all_robot_plugins
	$(ROBOT) annotate --input $< --remove-annotations \
		 odk:normalize --base-iri https://w3id.org \
		               --subset-decls true --synonym-decls true \
		               --add-source true \
		 repair --merge-axiom-annotations true \
		 remove --term http://purl.org/dc/terms/creator \
		        --term http://purl.org/dc/terms/date \
		        --term http://purl.org/dc/terms/title \
		        --axioms Declaration \
		 $(ANNOTATE_CONVERT_FILE)
endif

## -----------------------------------------------------------------------
## Release IRIs without a doubled mocho/mocho/ (cls-D27 seventh amendment,
## Ann 2026-12-15; mocho issue draft 24 C2). The yaml sets uribase
## https://w3id.org and uribase_suffix mocho, so ODK itself writes
## ONTBASE = https://w3id.org/mocho, the import IRIs
## https://w3id.org/mocho/imports/... in mocho-edit.owl and the catalog.
## URIBASE (= https://w3id.org from the yaml) is set back here, else the
## mocho.owl rule ($(URIBASE)/$@) gives https://w3id.org/mocho.owl.
## CURRENT_RELEASE (ODK: $(ONTBASE).owl) needs its own line for the same
## reason. The yaml uribase stays literal in the generated odk:normalize
## --base-iri lines; that option only adds subset and synonym-type
## declarations, which mocho does not use.
## -----------------------------------------------------------------------
URIBASE = https://w3id.org/mocho
CURRENT_RELEASE = $(URIBASE)/mocho.owl

## -----------------------------------------------------------------------
## DDB-EDM v1.0 as vocabulary only (cls-D60, cls-D61; mocho issue draft 27 M3).
## Declarations and the ANNOTATION_PROPERTIES assertions of the listed terms,
## no logical axiom, no import seed (it would pull in dcterms:relation,
## hasFormat, isFormatOf, which MOCHO types itself). With IMP=false the
## committed module is used, so a fresh clone needs no mirror/ddbedm.owl.
## -----------------------------------------------------------------------
ifeq ($(IMP),true)
$(IMPORTDIR)/ddbedm_import.owl: $(MIRRORDIR)/ddbedm.owl $(IMPORTDIR)/ddbedm_terms.txt | all_robot_plugins
	$(ROBOT) annotate --input $< --remove-annotations \
		extract --term-file $(IMPORTDIR)/ddbedm_terms.txt --force true \
		        --copy-ontology-annotations false --individuals exclude --method BOT \
		remove --axioms logical \
		remove --axioms "SubAnnotationPropertyOf AnnotationPropertyDomain AnnotationPropertyRangeOf" \
		remove $(foreach p,$(ANNOTATION_PROPERTIES),--term $(p)) \
		       --term-file $(IMPORTDIR)/ddbedm_terms.txt \
		       --select complement --select "classes object-properties data-properties annotation-properties" \
		$(ANNOTATE_CONVERT_FILE)
endif
