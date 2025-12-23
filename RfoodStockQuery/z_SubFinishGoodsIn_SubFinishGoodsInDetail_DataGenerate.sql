--RawItemStock - RawMaterialPurchase - RawMaterialPurchasedetail Generate
Use SmartSellDb_RazzaqueFood
Go

truncate table SubFinishGoodsIn
truncate table SubFinishGoodsInDetail

DECLARE  @Id Bigint, @RawItemCode VARCHAR(50), @Quantity float, @Price float, @GodownId int;

DECLARE cursor_name CURSOR	--//Declare Cursor Name
FOR SELECT  Id,RawItemCode,Quantity,Price,GodownId 
FROM  FactoryStock;	--//Get Data Table Name

OPEN cursor_name;

FETCH NEXT FROM cursor_name INTO 
    @Id, @RawItemCode, @Quantity, @Price, @GodownId;

WHILE @@FETCH_STATUS = 0
    BEGIN
       --//Cursor 1/1 Insert Datta
	  Insert Into SubFinishGoodsInDetail( FinishGoodsInInvoiceNo, ItemName, ItemCode, FromGodownId, ToGodownId, BranchId, Unit, UnitQty, Quantity, PurchaseRate, SalesRate, Total, SerialCheckNum, WarrantyDays)
	   
		select 'FGO-2025-000001',r.RawItemName,r.RawItemCode,2,2,2,r.Unit,s.Quantity,s.Quantity,s.Price,0,(r.UnitQty*s.Price),2,1
		from RawMaterial r 
		left join FactoryStock s on r.RawItemCode=s.RawItemCode 
		where r.RawItemType='B' and r.RawItemCode=@RawItemCode
		-- Cursor
		FETCH NEXT FROM cursor_name INTO 
           @Id, @RawItemCode, @Quantity, @Price, @GodownId;
    END;

CLOSE cursor_name;
DEALLOCATE cursor_name;

Insert Into SubFinishGoodsIn( FinishGoodsInInvoiceNo, Date, ChalanNo, Remarks, FromGodownId, FromGodown, ToGodownId, ToGodown, BranchId, TotalAmount, UserId, InsertDate, MA)
Values ('FGO-2025-000001','2025-05-01','Opening Stock','Opening Stock',2,'Factory',2,'Factory',2,(Select isnull(SUM(Total),0) from SubFinishGoodsInDetail),2003,'2025-05-01',null)

