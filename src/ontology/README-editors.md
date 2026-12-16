These notes are for the EDITORS of mocho

This project was created using the [ontology development kit](https://github.com/INCATools/ontology-development-kit). See the site for details.

For more details on ontology management, please see the 
[OBO Academy Tutorials](https://oboacademy.github.io/obook/), the
[OBO tutorial](https://github.com/jamesaoverton/obo-tutorial) or the [Gene Ontology Editors Tutorial](https://go-protege-tutorial.readthedocs.io/en/latest/)

This documentation has been superceded by the ODK automatic documentation, which you can
activate by adding:

```
documentation:
  documentation_system: mkdocs
```

to your Makefile and running:

```
sh run.sh make update_repo
```
(Unix)

```
run.bat make update_repo
```
(Windows)

## ROBOT report profile

`profile.txt` is the ODK v1.6 default profile with only `multiple_labels` at WARN instead of ERROR (cls-D72 edit-file rebuild: labels and repeats, decision 1, 2026-12-16): the display labels give imported classes a second `rdfs:label` @en beside the source label. Every other rule keeps its default level.
