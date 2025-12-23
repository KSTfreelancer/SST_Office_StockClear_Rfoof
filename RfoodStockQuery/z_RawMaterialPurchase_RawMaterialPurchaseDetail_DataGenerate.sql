--RawItemStock - RawMaterialPurchase - RawMaterialPurchasedetail Generate
Use SmartSellDb_RazzaqueFood
Go

truncate table RawMaterialPurchase
truncate table RawMaterialPurchasedetail
truncate table RawMaterialPurchaseExpenseDetail

DECLARE  @Id Bigint, @RawItemCode VARCHAR(50), @Quantity float, @Price float, @GodownId int;

DECLARE cursor_name CURSOR	--//Declare Cursor Name
FOR SELECT  Id,RawItemCode,Quantity,Price,GodownId 
FROM  RawItemStock;	--//Get Data Table Name

OPEN cursor_name;

FETCH NEXT FROM cursor_name INTO 
    @Id, @RawItemCode, @Quantity, @Price, @GodownId;

WHILE @@FETCH_STATUS = 0
    BEGIN
       --//Cursor 1/1 Insert Datta
	   Insert Into RawMaterialPurchasedetail( RawPurchaseInvoiceNo, RawItemId, RawItemCode, RawItemName, Unit, UnitQty, Quantity, FreeQuantity, TotalQuantity, Price, ExpenceWithRate, ActualAmount, Total, GodownId,  WarrantyDays, PurchaseUnit, PurchaseUnitId, PurchaseQuantity, PurchaseRate, UnitPerRate, IsApproved, ApprovedByUserId, ApprovedDateTime)
	   
		select 'RPO-2025-000001',null,r.RawItemCode,r.RawItemName,r.Unit,r.UnitQty,s.Quantity, 0,s.Quantity,s.Price,0, (s.Quantity*s.Price),(s.Quantity*s.Price),2,1,r.Unit,u.Id,s.Quantity, s.Price,(s.Price/s.Quantity),'Y','2003','2025-05-01'
		from RawMaterial r 
		left join RawItemStock s on r.RawItemCode=s.RawItemCode and s.GodownId=2 
		left join ItemUnit u on r.Unit=u.UnitName where r.RawItemCode=@RawItemCode

		-- Cursor
		FETCH NEXT FROM cursor_name INTO 
           @Id, @RawItemCode, @Quantity, @Price, @GodownId;
    END;

CLOSE cursor_name;
DEALLOCATE cursor_name;

Insert Into RawMaterialPurchase( RawPurchaseInvoiceNo, SupplierId, SupplierName, ChalanNo, Remarks, Date, EntryDateTime, UserId, UserName, GodownId, TotalExpenseAmount, TotalAmount, ActualAmount, DistributeType, BranchId, IsApproved, ApprovedByUserId, ApprovedDateTime, MA)

Values ('RPO-2025-000001','000','Opening Stock','000','Opening Stock','2025-05-01','2025-05-01','2003', 'Factory User 1',2,0,(select sum(Total) from RawMaterialPurchasedetail),(select sum(Total) from RawMaterialPurchasedetail),'None',2,'Y','2003','2025-05-01',null)

