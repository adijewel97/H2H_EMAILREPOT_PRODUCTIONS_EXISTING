select (select 'NONTAGLIS_'||singkatan_dist from olap.MASTER_DISTRIBUSI where kd_dist = x.kd_dist and rownum < 2) produk, 
tgltrans,lembar,rpbayar
from (
 SELECT   kd_dist, tgltrans, COUNT (*) lembar, SUM (rptag) rpbayar
    FROM transaksi_nontaglis
   WHERE tgltrans BETWEEN :tg1 AND :tg2
     AND (suspect = 0 OR suspect = 2 OR suspect IS NULL)
GROUP BY tgltrans, kd_dist
ORDER BY 1, 3) x