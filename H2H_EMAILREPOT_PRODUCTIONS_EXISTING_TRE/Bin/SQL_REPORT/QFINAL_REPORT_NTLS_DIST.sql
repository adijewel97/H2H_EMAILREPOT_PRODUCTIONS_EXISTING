SELECT   kd_dist jenis, tgltrans, COUNT (*) lembar, SUM (rptag) rpbayar
    FROM transaksi_nontaglis
   WHERE tgltrans BETWEEN :tg1 AND :tg2
     AND (suspect = 0 OR suspect = 2 OR suspect IS NULL)
GROUP BY tgltrans, kd_dist
ORDER BY 1, 3