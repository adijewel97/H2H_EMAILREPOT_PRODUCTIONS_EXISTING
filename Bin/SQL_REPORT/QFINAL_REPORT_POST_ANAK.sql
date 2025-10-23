SELECT   channel, PRODUK, kode_bank, nama_bank,KODE_GATEWAY, tgltrans,
         SUM (lembar) lembar, SUM (rpbayar) rpbayar
    FROM (SELECT   (select distinct nama_bank from olap.master_kdpp 
                     where substr(kdpp,1,7) = substr(a.kdpp,1,7) and rownum < 2) channel,
                   'POSPAID' PRODUK, SUBSTR (a.kdpp, 1,7) AS kode_bank,b.nama_bank,a.USERID KODE_GATEWAY,
                   a.tgltrans, COUNT (1) lembar,
                   SUM (a.rptag + a.rpbk) rpbayar
              FROM h2h a,
                   (SELECT   kode_erp, nama_bank
                        FROM master_kdpp
                    GROUP BY kode_erp, nama_bank) b
             WHERE SUBSTR (a.kdpp, 1, 7) = b.kode_erp
               AND a.tgltrans BETWEEN  :tg1 AND :tg2
               AND (a.suspect = 0 OR a.suspect IS NULL OR a.suspect = 2)
               AND a.kdgerak = '22'
               AND kd_dist = :kd_dist
          GROUP BY SUBSTR (a.kdpp, 13, 2),
                   'POSTPAID',
                   a.tgltrans,
                   SUBSTR (a.kdpp, 1, 7),
                   b.nama_bank,a.USERID
         )
group by channel, PRODUK, kode_bank, nama_bank,KODE_GATEWAY, tgltrans
ORDER BY 1, 2, 3,4