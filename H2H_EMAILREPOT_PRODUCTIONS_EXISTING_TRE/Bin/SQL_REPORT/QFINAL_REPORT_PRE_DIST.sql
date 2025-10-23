SELECT   kd_dist jenis, tglbayar, COUNT (*) lembar, SUM (rptag) rpbayar
    FROM transaksi_prepaid a,
                   (SELECT   kode_erp, nama_bank
                        FROM master_kdpp
                    GROUP BY kode_erp, nama_bank) b
   WHERE a.tglbayar BETWEEN :tg1 AND :tg2 
   AND a.refnum IS NOT NULL
         AND a.unsold IS NULL
         AND SUBSTR (a.kdpp, 1, 7) = b.kode_erp
GROUP BY tglbayar, kd_dist
order by kd_dist, tglbayar  asc