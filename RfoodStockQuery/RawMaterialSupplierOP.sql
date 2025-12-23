
select b.BranchName,s.SupplierId,s.OrganizationName,s.ContactPerson,s.Address,d.DivisionName,ds.DistrictName,s.OpeningBalance from tblSuppliers s
left join Branch_tbl b on b.BranchId=s.BranchOffice
left join Division d on d.Id=s.DivisionId
left join District ds on ds.Id=s.DistrictId
where BranchOffice=2  order by OrganizationName


--DELETE from tblSuppliers where BranchOffice=2 AND SupplierId IN('20099','20523','20522','20136','20083','20135','20134','20094','20124','20139','20140','20524','20084','20078','20145','20146','20513') 
-- Truncate Table tblSuppliers

select * from tblSuppliers s
where BranchOffice!=2  order by OrganizationName
