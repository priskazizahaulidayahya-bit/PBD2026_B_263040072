SELECT
 od.SalesOrderID,
 sop.CardType -- Asumsi kolom fiktif atau ambil data offer
FROM Sales.SalesOrderDetail AS od
JOIN Sales.SpecialOfferProduct AS sop
 ON od.ProductID = sop.ProductID
 AND od.SpecialOfferID = sop.SpecialOfferID;

