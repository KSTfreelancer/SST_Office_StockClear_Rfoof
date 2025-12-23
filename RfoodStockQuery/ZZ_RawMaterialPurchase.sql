select * from RawItemStock
select * from RawMaterial
select * from tblSuppliers where BranchOffice=2 order by OrganizationName
select * from RawMaterialPurchase
select * from RawMaterialPurchasedetail
select * from ItemUnit
--RawMaterialPurchaseExpenseDetail
select * from RawMaterialPurchaseExpenseDetail order by RawPurchaseInvoiceNo DESC

--truncate table RawItemStock


--RawMaterialPurchase
select RawMaterialPurchaseId, RawPurchaseInvoiceNo, SupplierId, SupplierName, ChalanNo, Remarks, Date, EntryDateTime, UserId, UserName, GodownId, TotalExpenseAmount, TotalAmount, ActualAmount, DistributeType,
                          BranchId, IsApproved, ApprovedByUserId, ApprovedDateTime, MA from RawMaterialPurchase order by RawPurchaseInvoiceNo DESC
--RawMaterialPurchasedetail
SELECT    RawMaterialPurchaseDetailId, RawPurchaseInvoiceNo, RawItemId, RawItemCode, RawItemName, Unit, UnitQty, Quantity, FreeQuantity, TotalQuantity, Price, ExpenceWithRate, ActualAmount, Total, GodownId,  WarrantyDays, PurchaseUnit, PurchaseUnitId, PurchaseQuantity, PurchaseRate, UnitPerRate, IsApproved, ApprovedByUserId, ApprovedDateTime
FROM            RawMaterialPurchasedetail order by RawPurchaseInvoiceNo DESC