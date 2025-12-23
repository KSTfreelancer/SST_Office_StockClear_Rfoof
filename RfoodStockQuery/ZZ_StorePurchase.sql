--select * from StorePurchaseItemSerial
--select * from StorePurchaseItemSerialTemp
--select * from StorePurchaseExpenceDetail
--select * from StorePurchaseExpence
--select * from StorePurchaseTemp
--select * from StorePurchaseDetailesTemp
--select * from ItemSerialStock
--select * from ItemSerialStockUnapproved
--select * from DailyStoreStockUpdateRequirements
select * from StorePurchaseDetailes
select * from StorePurchase
select * from StoreStock
select * from StoreItem_tbl
select * from tblStoreSuppliers

select i.ItemGroupName,i.ItemGroup,i.VarItemName,i.VarItemCode,i.Unit,0 as FltItemQty,s.FltItemUnitPrice,0 as PurchasePrice 
from StoreItem_tbl i left join StoreStock s on i.VarItemCode=s.VarItemCode  order by ItemGroupName,VarItemName,Unit



