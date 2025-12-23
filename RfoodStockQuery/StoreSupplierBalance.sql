select b.BranchName,s.SupplierId,s.OrganizationName,s.ContactPerson,s.Address,d.DivisionName,ds.DistrictName,s.OpeningBalance from tblStoreSuppliers s
left join Branch_tbl b on b.BranchId=s.BranchOffice 
left join Division d on d.Id=s.DivisionId
left join District ds on ds.Id=s.DistrictId order by s.OrganizationName

--///////////////////////////////////////////

select * from tblStoreSuppliers order by OrganizationName


--truncate table tblStoreSuppliers