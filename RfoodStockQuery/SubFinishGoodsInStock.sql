Use SmartSellDb_RazzaqueFood
Go

select * from SubFinishGoodsInDetail
select * from SubFinishGoodsIn
select * from RawMaterial where RawItemType='B' order by RawItemName asc
select * from FactoryStock

--truncate Table FactoryStock
--124
select s.Id,s.RawItemCode,s.Quantity,s.Price,s.GodownId
from RawMaterial r left join FactoryStock s on r.RawItemCode=s.RawItemCode where RawItemType='B' order by GroupName,RawItemName asc

select r.GroupName,r.GroupId,r.RawItemName,r.RawItemCode,r.Unit,r.UnitQty,0 as Quantity,s.Price
from RawMaterial r left join FactoryStock s on r.RawItemCode=s.RawItemCode where RawItemType='B' order by GroupName,RawItemName asc
