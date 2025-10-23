SELECT   channel, 'POSTPAID' PRODUK, kode_bank, nama_bank, tgltrans,
         SUM (lembar) lembar, SUM (rpbayar) rpbayar,KODE_GATEWAY
    FROM (SELECT   (select distinct nama_bank from olap.master_kdpp where substr(kdpp,1,7) = substr(a.kdpp,1,7) and rownum < 2) channel,
                   'POSTPAID' PRODUK, SUBSTR (a.kdpp, 1,7) AS kode_bank,
                   b.nama_bank, a.tgltrans, COUNT (1) lembar,
                   SUM (a.rptag + a.rpbk) rpbayar,a.USERID KODE_GATEWAY
              FROM OLAP.h2h a,
                   (SELECT   kode_erp, nama_bank, kdpp
                        FROM OLAP.master_kdpp
                    GROUP BY kode_erp, nama_bank, kdpp) b              
            WHERE a.kdpp = b.kdpp
               AND a.tgltrans BETWEEN :tg1 AND :tg2
               AND (a.suspect = 0 OR a.suspect IS NULL OR a.suspect = 2)
               AND a.kdgerak = '22'
          GROUP BY SUBSTR (a.kdpp, 13, 2),
                   --KET,
                   a.tgltrans,
                   SUBSTR (a.kdpp, 1, 7),
                   b.nama_bank,a.USERID
                              -- order BY SUBSTR(a.kdpp,13,2), b.cdc_b_name
         )
GROUP BY channel, kode_bank, nama_bank, tgltrans,PRODUK,KODE_GATEWAY
ORDER BY 1, 2, 3
