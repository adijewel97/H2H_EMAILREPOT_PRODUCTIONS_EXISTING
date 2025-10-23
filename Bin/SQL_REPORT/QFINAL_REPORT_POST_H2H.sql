SELECT   --channel, 
         'POSTPAID' jenis, kode_bank, nama_bank, tgltrans,
         SUM (lembar) lembar, SUM (rpbayar) rpbayar
    FROM (SELECT   DECODE (SUBSTR (a.kdpp, 13, 2),
                           'L3', 'JTL',
                           'F3', 'FM',
                           'A3', 'ARTAJASA',
                           'V3', 'VSI',
                           'D3', 'SYB',
                           'G3', 'GSP',
                           'J3', 'JBT',
                           'S3', 'ST',
                           'R3', 'NR',
                           'M3', 'MGK',
                           'K3', 'PLK'
                          ) channel,
                   'POSTPAID' jenis, SUBSTR (a.kdpp, 1,
                                                    7) AS kode_bank,
                   b.nama_bank, a.tgltrans, COUNT (1) lembar,
                   SUM (a.rptag + a.rpbk) rpbayar
              FROM olap.h2h a,
                   (SELECT   kode_erp, nama_bank, kdpp
                        FROM olap.master_kdpp
                    GROUP BY kode_erp, nama_bank, kdpp) b              
            WHERE a.kdpp = b.kdpp
               AND a.tgltrans BETWEEN :tg1 AND :tg2
               --AND a.tgltrans BETWEEN '20170502' AND '20170502'
               AND (a.suspect = 0 OR a.suspect IS NULL OR a.suspect = 2)
               AND a.kdgerak = '22'
          GROUP BY SUBSTR (a.kdpp, 13, 2),
                  -- KET,
                   a.tgltrans,
                   SUBSTR (a.kdpp, 1, 7),
                   b.nama_bank
                              -- order BY SUBSTR(a.kdpp,13,2), b.cdc_b_name
         )
GROUP BY kode_bank, nama_bank, tgltrans,jenis
ORDER BY 1, 2, 3