SELECT  channel, PRODUK, kode_bank, nama_bank,KODE_GATEWAY, tglbayar,
         SUM (lembar) lembar, SUM (rpbayar) rpbayar
    FROM (SELECT   (select distinct nama_bank from olap.master_kdpp 
                     where substr(kdpp,1,7) = substr(a.kdpp,1,7) and rownum < 2) channel,
                   'PREPAID' PRODUK, SUBSTR (a.kdpp, 1,7) AS kode_bank,a.USERID KODE_GATEWAY,
                    a.kdpp, b.nama_bank, a.tglbayar,
                   a.tgl_rekon, COUNT (1) lembar, SUM (a.rptag) rpbayar
              FROM transaksi_prepaid a,
                   (SELECT   kode_erp, nama_bank
                        FROM master_kdpp
                    GROUP BY kode_erp, nama_bank) b
             WHERE SUBSTR (a.kdpp, 1, 7) = b.kode_erp
               AND a.tglbayar BETWEEN :tg1 AND :tg2
               AND a.refnum IS NOT NULL
               AND a.unsold IS NULL
               AND kd_dist = :kd_dist
          GROUP BY SUBSTR (a.kdpp, 13, 2),
                   a.tglbayar,
                   a.kdpp,
                   b.nama_bank,
                   a.tgl_rekon,a.USERID)
GROUP BY channel, PRODUK, kode_bank, nama_bank,KODE_GATEWAY, tglbayar
ORDER BY 1, 3