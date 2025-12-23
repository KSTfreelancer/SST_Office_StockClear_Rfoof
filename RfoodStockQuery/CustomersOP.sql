select c.SalesPersonName,c.OrganizationName,c.DivisionName,c.DistrictName,c.ThanaName,c.AreaName,c.OpeningBalance from Customer c
order by c.SalesPersonName,c.OrganizationName



--left join Division d on d.Id=c.DivisionId
--left join District ds on ds.Id=c.DistrictId
--left join Upozila u on u.Id=c.UpozialId
--left join Thana t on t.Id=c.ThanaId
--left join AreaBazar a on a.Id=c.AreaName
-- Truncate table Customer

select * from Customer
order by SalesPersonName,OrganizationName
