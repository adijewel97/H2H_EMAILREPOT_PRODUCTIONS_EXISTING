 
SELECT 
'NONTAGLIS_BATAM' JENIS,a.tgltrans,COUNT(*) lembar,  SUM(a.rptag) rpbayar  FROM  transaksi_nontaglis a ,
                             (SELECT   kode_erp, nama_bank
                                  FROM master_kdpp
                              GROUP BY kode_erp, nama_bank) b
   WHERE  substr(a.kdpp,1,7) = b.kode_erp
   and a.TGLTRANS BETWEEN   :tg1 and :tg2
   AND (A.suspect =0 or A.suspect =2 or a.suspect is null)
   AND kd_dist = :kd_dist
   GROUP BY a.tgltrans
  -- order BY SUBSTR(a.kdpp,13,2), b.cdc_b_name
  


   
order by 1,3