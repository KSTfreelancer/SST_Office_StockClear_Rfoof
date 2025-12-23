--select * from FinishGoodsInItemSerial
--select * from LocalStorageControl
--select * from RawMaterialConsumptionMatch
--select * from FactoryStock
--select * from SubFinishGoods_RawMaterialConsumptionMatch
--select * from FinishGoodInRawItemConsumption
--select * from FactoryStockPosition
--select * from PackageMaterialConsumption
--select * from RawItemStock
--select * from OtherCostForFinishGoodsIn
--select * from OtherCost
--select * from Purchase
--select * from PurchaseDetailes_Lc
select * from FinishGoodsInDetail
select * from FinishGoodsIn

select * from ItemStock


select VarItemName,VarItemCode,FltAmount,Unit,UnitQty,UnitQtyCount,0 as Quantity,s.Price as Price,s.SalesPrice as SalesPrice 
from Item_tbl i left join ItemStock s on i.VarItemCode=s.ItemCode and GodownId=2 order by VarItemName ASC













