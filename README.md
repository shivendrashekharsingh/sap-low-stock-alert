# Low Stock Alert

[Open interactive browser demo](https://shivendrashekharsingh.github.io/sap-low-stock-alert/) · [Source repository](https://github.com/shivendrashekharsingh/sap-low-stock-alert)


An SAP portfolio reference for the following business rule. A stock alert is due when on-hand quantity is strictly below the reorder point.

## Scope

The Python business-rule demo and tests run locally. The ABAP files are ADT source templates. SAP activation and BTP deployment have not been verified in a tenant. Review and adapt them to your ABAP release before activation.

## Contents

- ABAP source files contain the table, CDS root view, behavior definition, handler and service templates.
- `domain.py` contains a dependency-free local rule simulation.
- `test_domain.py` covers representative outcomes.
- `EVENT_MESH.md` describes the integration or UI design.

## Run locally

Use Python 3.10 or newer from the repository root.

```text
python -m unittest -v test_domain
```

## SAP implementation path

1. Create the table and root CDS view in Eclipse ADT in a suitable development system.
2. Create the behavior definition and behavior pool. Place the local definitions and implementations in the corresponding class includes.
3. Review the behavior definition and field mappings for the target release.
4. Create the service definition and an appropriate service binding. Check the generated metadata in the test system.
5. Follow the design notes and validate the end-to-end flow with synthetic data.

## Interview walkthrough

A stock alert is due when on-hand quantity is strictly below the reorder point. Explain the CDS model, the action that changes status, and the local test cases. Then describe the remaining tenant-specific work honestly.

See [EVENT_MESH.md](EVENT_MESH.md) for the proposed flow.
