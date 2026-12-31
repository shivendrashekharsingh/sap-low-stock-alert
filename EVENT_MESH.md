# Low stock event design

## Proposed flow

1. Evaluate on-hand quantity against the reorder point using the RAP action.
2. When status changes from normal to low, publish a LowStockDetected business event through an event binding.
3. Route the event through SAP Event Mesh to the purchasing notification consumer.
4. Use an Application Job for periodic reconciliation of stock and missed notifications.

## Example event payload

```json
{"material":"MAT-1001","onHand":4,"reorderPoint":5,"status":"L"}
```

Avoid repeated alerts while the material remains below the threshold. Reset the alert state when stock returns to normal. Event binding, consumer and scheduled job are design work and are not deployed by this repository.
