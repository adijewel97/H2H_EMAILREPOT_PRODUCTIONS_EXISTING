SELECT   channel, PRODUK, kode_bank, nama_bank,KODE_GATEWAY, tglbayar,
         SUM (lembar) lembar, SUM (rpbayar) rpbayar
    FROM (SELECT   (select distinct nama_bank from olap.master_kdpp 
                     where substr(kdpp,1,7) = substr(a.kdpp,1,7) and rownum < 2) channel,
                   'NONTAGLIS' PRODUK, SUBSTR (a.kdpp, 1,7) AS kode_bank,a.USERID KODE_GATEWAY,
                   a.suspect, b.nama_bank, a.tgltrans tglbayar,
                   COUNT (1) lembar, SUM (a.rptag) rpbayar
              FROM transaksi_nontaglis a,
                   (SELECT   kode_erp, nama_bank
                        FROM master_kdpp
                    GROUP BY kode_erp, nama_bank) b
             WHERE SUBSTR (a.kdpp, 1, 7) = b.kode_erp
               AND a.tgltrans BETWEEN :tg1 AND :tg2
               AND (a.suspect = 0 OR a.suspect = 2 OR a.suspect IS NULL)
          GROUP BY SUBSTR (a.kdpp, 13, 2),
                   'NONTAGLIS',
                   a.tgltrans,
                   a.kdpp,
                   b.nama_bank,
                   a.suspect, a.userid)
GROUP BY channel, PRODUK, kode_bank, nama_bank,KODE_GATEWAY, tglbayar
ORDER BY 1, 2, 3