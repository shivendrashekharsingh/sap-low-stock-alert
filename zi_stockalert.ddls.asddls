@EndUserText.label: 'Low Stock Alert'
define root view entity ZI_StockAlert
  as select from zstock_hdr
{
  key id as StockId,
      material as Material,
      on_hand as OnHand,
      reorder_point as ReorderPoint,
      status as Status,
      @Semantics.systemDateTime.lastChangedAt: true
      changed_at as ChangedAt
}
