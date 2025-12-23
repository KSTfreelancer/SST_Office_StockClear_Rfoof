--ItemStock - FinishGoodsIn - FinishGoodsInDetail Generate
Use SmartSellDb_RazzaqueFood
Go

truncate table FinishGoodsIn
truncate table FinishGoodsInDetail

DECLARE  @Id Bigint, @RawItemCode VARCHAR(50), @Quantity float, @Price float, @SalesPrice float, @GodownId int;

DECLARE cursor_name CURSOR	--//Declare Cursor Name
FOR SELECT  Id,ItemCode,Quantity,Price,SalesPrice,GodownId 
FROM  ItemStock;	--//Get Data Table Name

OPEN cursor_name;

FETCH NEXT FROM cursor_name INTO 
    @Id, @RawItemCode, @Quantity, @Price,@SalesPrice, @GodownId;

WHILE @@FETCH_STATUS = 0
    BEGIN
       --//Cursor 1/1 Insert Datta
	  Insert Into FinishGoodsInDetail(FinishGoodsInInvoiceNo, ItemName, ItemCode, FromGodownId, ToGodownId, BranchId, Unit, UnitQty, Quantity, PurchaseRate, SalesRate, Total, SerialCheckNum, WarrantyDays)
	   
		select 'FGO-2025-000001',r.VarItemName,r.VarItemCode,2,2,2,r.Unit,r.UnitQty,s.Quantity,s.Price,s.SalesPrice,(s.Quantity*s.Price),2,1
		from Item_tbl r 
		left join ItemStock s on r.VarItemCode=s.ItemCode 
		where  r.VarItemCode=@RawItemCode
		-- Cursor
		FETCH NEXT FROM cursor_name INTO 
           @Id, @RawItemCode, @Quantity, @Price,@SalesPrice, @GodownId;
    END;

CLOSE cursor_name;
DEALLOCATE cursor_name;

Insert Into FinishGoodsIn(FinishGoodsInInvoiceNo, Date, ChalanNo, Remarks, FromGodownId, FromGodown, ToGodownId, ToGodown, BranchId, TotalAmount, UserId, InsertDate, MA)
Values ('FGO-2025-000001','2025-05-01','Opening Stock','Opening Stock',2,'Factory',2,'Factory',2,(Select isnull(SUM(Total),0) from FinishGoodsInDetail),2003,'2025-05-01',null)

