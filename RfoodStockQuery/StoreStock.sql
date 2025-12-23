Use SmartSellDb_RazzaqueFood
Go
select * from StoreGodown
select * from RawMaterialGroup order by Id
Select * from StoreItem_tbl
select * from StoreStock
-- Truncate table StoreStock

select  s.VarItemCode, s.FinalItemCode, s.FInalProductCode, s.ColourName, s.SizeName, s.Description, s.UnitName, s.FltItemQty, s.FltItemUnitPrice, s.BranchId, s.Location, s.DiscountStatus, s.DiscountAmount, s.SalesPrice, s.PurchasePrice, s.GodownId 
from StoreItem_tbl i left join StoreStock s on i.VarItemCode=s.VarItemCode  order by ItemGroupName,VarItemName,Unit

select i.ItemGroupName,i.ItemGroup,i.VarItemName,i.VarItemCode,i.Unit,0 as FltItemQty,s.FltItemUnitPrice,0 as PurchasePrice 
from StoreItem_tbl i left join StoreStock s on i.VarItemCode=s.VarItemCode  order by ItemGroupName,VarItemName,Unit
--======================================================================

select * from tblStoreSuppliers order By OrganizationName ASC
--truncate Table tblStoreSuppliers
select * from Branch_tbl
select * from Division
select * from District

Select b.BranchName,s.SupplierId,s.OrganizationName,s.ContactPerson,s.Address,dv.DivisionName,ds.DistrictName,0 as OpeningBalance
from tblStoreSuppliers s left join Branch_tbl b on s.BranchOffice=b.BranchId
left join Division dv on s.DivisionId=dv.Id
left join District ds on s.DistrictId=ds.Id
order By s.OrganizationName ASC

