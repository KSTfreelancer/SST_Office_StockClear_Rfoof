--StoreStock - StorePurchase - StorePurchaseDetailes Generate
Use SmartSellDb_RazzaqueFood
Go

truncate table StorePurchase
truncate table StorePurchaseDetailes

DECLARE  @Id Bigint, @RawItemCode VARCHAR(50), @Quantity float, @Price float, @SalesPrice float, @GodownId int;

DECLARE cursor_name CURSOR	--//Declare Cursor Name
FOR SELECT  Id,VarItemCode,FltItemQty,PurchasePrice 
FROM  StoreStock;	--//Get Data Table Name

OPEN cursor_name;

FETCH NEXT FROM cursor_name INTO 
    @Id, @RawItemCode, @Quantity, @Price;

WHILE @@FETCH_STATUS = 0
    BEGIN
       --//Cursor 1/1 Insert Datta
	  Insert Into StorePurchaseDetailes( VarPurchaseInvoiceNo, VarProductId, FinalItemCode, FInalProductCode, Description, Colour, Size, FltUnit, FltUnitPrice, ExpenceWithRate, ActualAmount, FltAmount, UnitQty, FltQty, FreeQty, NetQty, GodownId, fltsalesprice, SlTrk, IdType, IsApprove, ApproveBy, ApproveDate, WarrantyDays, WarrantyEnds, WarrantyDaysForSales, IsApproved, ApprovedByUserId, ApprovedDateTime)
	   
		select 'SPO-2025-000001',null,r.VarItemCode,null,null,null,null,r.Unit,s.FltItemUnitPrice, s.FltItemUnitPrice,(s.FltItemQty*s.FltItemUnitPrice),(s.FltItemQty*s.FltItemUnitPrice), s.FltItemQty,s.FltItemQty,0,s.FltItemQty,1,s.SalesPrice,2,null,'Y',2003,'2025-05-01',1,'2025-05-01', 1,'Y',2003,'2025-05-01'
		from StoreItem_tbl r 
		left join StoreStock s on r.VarItemCode=s.VarItemCode 
		where  r.VarItemCode=@RawItemCode
		-- Cursor
		FETCH NEXT FROM cursor_name INTO 
           @Id, @RawItemCode, @Quantity, @Price;
    END;

CLOSE cursor_name;
DEALLOCATE cursor_name;

Insert Into StorePurchase(VarPurchaseInvoiceNo, VarSupplierId, SupplierName, DatPurchaseDate, DatPurchaseTime, VarCalhanNo, VarRemarks, FltDisPrc, FltDisAmt, FltPaidAmount, FltRestAmount, FltTotalAmount, TotalAmount, TotalQty, TotalExpenseAmount, NetTotalAmount, ActualAmount, VarPurchaseBy, VarPurchaseApp, VarPurchaseAppBy, DatAppdate, DatAppTime, VarGodownId, Location, GodownId, GodownName, BranchId, DistributeType, DA, UserId, MRRNO, IsApproved, ApprovedByUserId, ApprovedDateTime, MA)

Values ('SPO-2025-000001','000','Opening Stock','2025-05-01','2025-05-01','','Opening Stock',0,0,0,0,0, (select isnull(sum(ActualAmount),0) from StorePurchaseDetailes),(select isnull(sum(FltQty),0) from StorePurchaseDetailes),0,(select isnull(sum(ActualAmount),0) from StorePurchaseDetailes),null,'Factory User 1','Y','Factory User 1','2025-05-01','2025-05-01',null,null,1,'Head Office',2,'None',0,2003,null,'Y', 2003,'2025-05-01',1 )

