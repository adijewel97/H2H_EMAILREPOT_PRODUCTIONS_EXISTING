SELECT *
  FROM (SELECT   DECODE (SUBSTR (a.kdpp, 13, 2),
                         'L3', 'JTL',
                         'F3', 'FM',
                         'A3', 'ARTAJASA',
                         'V3', 'VSI',
                         'D3', 'SYB',
                         'G3', 'GSP',
                         'J3', 'JBT',
                         'M3', 'MGK',
                         'R3', 'NR',
                         'S3', 'ST'
                        ) channel,'NONTAGLIS_'||c.SINGKATAN_DIST jenis,
                 a.kdpp AS kdpp, a.nama_transaksi, a.suspect, b.nama_bank,
                 a.tgltrans tglbayar, COUNT (1) lembar, SUM (a.rptag) rpbayar
            FROM transaksi_nontaglis a,
                 (SELECT   kode_erp, nama_bank
                      FROM master_kdpp
                  GROUP BY kode_erp, nama_bank) b, olap.master_distribusi c
           WHERE SUBSTR (a.kdpp, 1, 7) = b.kode_erp
             AND a.tgltrans BETWEEN :tg1 AND :tg2
             AND (a.suspect = 0 OR a.suspect = 2 OR a.suspect IS NULL)
             and c.kd_dist=a.kd_dist
        GROUP BY SUBSTR (a.kdpp, 13, 2),
                 'NONTAGLIS_'||c.SINGKATAN_DIST,
                 a.tgltrans,
                 a.kdpp,
                 b.nama_bank,
                 a.suspect,
                 a.nama_transaksi)
 WHERE channel = :channel