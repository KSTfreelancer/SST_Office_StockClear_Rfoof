
--select * from SubFinishGoodsItem_tbl
--select * from SubFinishGoodInRawItemConsumption
--select * from FactoryStockPosition
--select * from SubFinishGoods_RawMaterialConsumptionMatch
select * from SubFinishGoodsInDetail order by FinishGoodsInInvoiceNo Desc
select * from SubFinishGoodsIn
select * from FactoryStock
select * from RawMaterial
--SubFinishGoodsInDetail
Insert Into SubFinishGoodsInDetail( FinishGoodsInInvoiceNo, ItemName, ItemCode, FromGodownId, ToGodownId, BranchId, Unit, UnitQty, Quantity, PurchaseRate, SalesRate, Total, SerialCheckNum, WarrantyDays)
select r.GroupName,r.GroupId,r.RawItemName,r.RawItemCode,r.Unit,r.UnitQty,0 as Quantity,s.Price
from RawMaterial r left join FactoryStock s on r.RawItemCode=s.RawItemCode where RawItemType='B' order by GroupName,RawItemName asc
--SubFinishGoodsIn
Insert Into SubFinishGoodsIn( FinishGoodsInInvoiceNo, Date, ChalanNo, Remarks, FromGodownId, FromGodown, ToGodownId, ToGodown, BranchId, TotalAmount, UserId, InsertDate, MA)
select r.GroupName,r.GroupId,r.RawItemName,r.RawItemCode,r.Unit,r.UnitQty,0 as Quantity,s.Price
from RawMaterial r left join FactoryStock s on r.RawItemCode=s.RawItemCode where RawItemType='B' order by GroupName,RawItemName asc

