SELECT   'POSPAID' PRODUK,tgltrans, COUNT (*) lembar,
         SUM (rptag + rpbk) rpbayar
    FROM h2h
   WHERE tgltrans BETWEEN :tg1 AND :tg2 AND (suspect=0 or suspect=2 or suspect is null ) and kdgerak='25'
GROUP BY tgltrans