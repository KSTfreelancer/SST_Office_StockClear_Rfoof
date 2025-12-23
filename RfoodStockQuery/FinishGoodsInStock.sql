Use SmartSellDb_RazzaqueFood
Go


select * from Item_tbl where VarItemCode='10000125'
select * from ItemStock
--truncate table ItemStock
--select  s.Id, s.ItemCode, s.Quantity, s.Price, s.SalesPrice, s.GodownId
--from Item_tbl i left join ItemStock s on i.VarItemCode=s.ItemCode and GodownId=2 order by VarItemName ASC

select VarItemName,VarItemCode,FltAmount,Unit,UnitQty,UnitQtyCount,0 as Quantity,s.Price as Price,s.SalesPrice as SalesPrice 
from Item_tbl i left join ItemStock s on i.VarItemCode=s.ItemCode and GodownId=2 order by VarItemName ASC



select VarItemCode,0 as Quantity,isnull(s.Price,0) as Price,isnull(s.SalesPrice,0) as SalesPrice ,2 as Godown
from Item_tbl i left join ItemStock s on i.VarItemCode=s.ItemCode and GodownId=2 order by VarItemName ASC