select (select 'POSPAID_'||singkatan_dist from olap.MASTER_DISTRIBUSI where kd_dist = x.kd_dist and rownum < 2) produk, tgltrans,lembar,rpbayar
from (
SELECT  kd_dist, tgltrans, COUNT (*) lembar,
         SUM (rptag + rpbk) rpbayar
    FROM h2h
   WHERE tgltrans BETWEEN :tg1 AND :tg2
   AND (suspect=0 or suspect=2 or suspect is null ) and kdgerak='22'
GROUP BY tgltrans,kd_dist
Order by tgltrans,kd_dist) x
