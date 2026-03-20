# OMOP LinkML Term Validator Example

A test project demonstrating that [linkml-term-validator](https://github.com/monarch-initiative/linkml-term-validator) can validate OMOP concept IDs against the OMOP vocabulary.

## What This Shows

OMOP concept IDs are represented as CURIEs (e.g., `OMOP:201826` for Type 2 diabetes mellitus) in a LinkML schema. The `linkml-term-validator` uses [OAK (Ontology Access Kit)](https://incatools.github.io/ontology-access-kit/) to look up each concept and verify that:

1. The concept ID resolves to a real vocabulary term
2. The label in the schema matches the canonical label in the vocabulary

The OMOP vocabulary is provided as a local OBO file (`vocab/omop_concepts.obo`) and accessed via OAK's `simpleobo:` adapter. In a production setting, this could be replaced with a full OMOP vocabulary export from [Athena](https://athena.ohdsi.org/).

### Intentional Errors

The schema includes two intentional problems to demonstrate validation:

- **OMOP:316866** — labeled "Hypertension" in the schema but the real OMOP concept name is "Hypertensive disorder" (label mismatch)
- **OMOP:9999999** — does not exist in the vocabulary (term not found)

## Prerequisites

- [uv](https://docs.astral.sh/uv/) (provides `uvx` for running tools without installing them)
- [just](https://just.systems/) (command runner)

## Usage

```bash
# Validate the schema
just validate

# Validate in strict mode
just validate-strict
```

## Expected Output

`just validate` will report two errors:

- A **label mismatch** for `OMOP:316866` — schema says "Hypertension" but the vocabulary says "Hypertensive disorder"
- A **term not found** for `OMOP:9999999` — this concept ID does not exist

The three valid entries (`OMOP:201826`, `OMOP:317009`, `OMOP:4329847`) pass validation without issues.

## Project Structure

```
├── data/
│   └── conditions.tsv          # Sample OMOP-style condition data
├── schema/
│   └── omop_conditions.yaml    # LinkML schema with OMOP concept enum meanings
├── vocab/
│   └── omop_concepts.obo       # OMOP concepts in OBO format for OAK
├── oak_config.yaml             # Maps OMOP prefix to OAK simpleobo adapter
├── justfile                    # Task runner recipes
└── README.md
```

## Links

- [linkml-term-validator](https://github.com/monarch-initiative/linkml-term-validator)
- [LinkML](https://linkml.io/)
- [OAK (Ontology Access Kit)](https://incatools.github.io/ontology-access-kit/)
- [OMOP CDM](https://ohdsi.github.io/CommonDataModel/)
- [Athena OHDSI Vocabulary](https://athena.ohdsi.org/)
