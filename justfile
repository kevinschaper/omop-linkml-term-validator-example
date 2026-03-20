# OMOP LinkML Term Validator Example

# Validate schema (mismatches are warnings)
validate:
    uvx linkml-term-validator validate-schema --config oak_config.yaml schema/omop_conditions.yaml

# Validate schema in strict mode (warnings become errors)
validate-strict:
    uvx linkml-term-validator validate-schema --config oak_config.yaml --strict schema/omop_conditions.yaml
