SELECT   'A', ':judul' jenis, tglbayar, COUNT (*) lembar,
         SUM (rptag) rpbayar
    FROM transaksi_prepaid
   WHERE tglbayar BETWEEN :tg1 AND :tg2
     AND refnum IS NOT NULL
     AND unsold IS NULL
     AND kd_dist = :kd_dist
GROUP BY tglbayar,'PREPAID NTB'
order by 1,3