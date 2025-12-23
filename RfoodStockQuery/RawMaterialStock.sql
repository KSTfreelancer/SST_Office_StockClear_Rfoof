Use SmartSellDb_RazzaqueFood
Go

select * From RawMaterial Where RawItemType='R' 
select * from RawItemStock

--Truncate Table RawItemStock
--select s.Id,s.RawItemCode,s.Quantity,s.Price ,s.GodownId,s.Unit,s.SubUnit1,s.SubUnit2
--from RawMaterial r left join RawItemStock s on r.RawItemCode=s.RawItemCode and s.GodownId=2 order by r.GroupName,r.RawItemName ASC

select r.GroupName,r.GroupId,r.RawItemName,r.RawItemCode,r.Unit,r.UnitQty,0 as Quantity,s.Price 
from RawMaterial r left join RawItemStock s on r.RawItemCode=s.RawItemCode and s.GodownId=2 order by r.GroupName,r.RawItemName ASC

--========================================================================
select * from tblSuppliers
--Update tblSuppliers set OpeningBalance=0
select * from CompanyWiseOptions

--113__477=344 isincriment off

--Delete s from tblSuppliers s left join Branch_tbl b on s.BranchOffice=b.BranchId
--left join Division dv on s.DivisionId=dv.Id
--left join District ds on s.DistrictId=ds.Id where (BranchOffice = 2 or (select TOP 1 PartyNameWiseAccHead from  CompanyWiseOptions where CommonSupplier is null or CommonSupplier = 1) is not null) and IsActive=1 

--Select s.Id, s.SupplierId, s.NumHeadID, s.OrganizationName, s.ContactPerson, s.Address, s.ContactNo, s.MobileNo, s.Email, s.OpeningBalance, s.OpeningDate, s.SupplierPic, s.Department, s.CompanyName, s.BranchOffice, s.DivisionId, s.DistrictId, s.UpdateDateTime, s.DistrictName, s.IsActive from tblSuppliers s left join Branch_tbl b on s.BranchOffice=b.BranchId left join Division dv on s.DivisionId=dv.Id left join District ds on s.DistrictId=ds.Id where (BranchOffice = 2 or (select TOP 1 PartyNameWiseAccHead from  CompanyWiseOptions where CommonSupplier is null or CommonSupplier = 1) is not null) and IsActive=1 order by OrganizationName


Select  b.BranchName,s.SupplierId,s.OrganizationName,s.ContactPerson,s.Address,dv.DivisionName,ds.DistrictName,0 as OpeningBalance from tblSuppliers s left join Branch_tbl b on s.BranchOffice=b.BranchId
left join Division dv on s.DivisionId=dv.Id
left join District ds on s.DistrictId=ds.Id where (BranchOffice = 2 or (select TOP 1 PartyNameWiseAccHead from  CompanyWiseOptions where CommonSupplier is null or CommonSupplier = 1) is not null) and IsActive=1 order by OrganizationName

