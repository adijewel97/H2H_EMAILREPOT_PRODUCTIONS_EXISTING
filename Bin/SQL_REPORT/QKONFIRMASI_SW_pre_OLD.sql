SELECT *
  FROM (SELECT   channel, jenis, SUBSTR (kdpp, 1, 7) AS kode_bank, nama_bank,
                 tglbayar, tgl_rekon, SUM (lembar) lembar,
                 SUM (rpbayar) rpbayar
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
                                   'M3', 'MGK'
                                  ) channel,
                           'PREPAID_'||c.SINGKATAN_DIST jenis, a.kdpp, b.nama_bank,
                           a.tglbayar, a.tgl_rekon, COUNT (1) lembar,
                           SUM (a.rptag) rpbayar
                      FROM transaksi_prepaid a,
                           (SELECT   kode_erp, nama_bank
                                FROM master_kdpp
                            GROUP BY kode_erp, nama_bank) b, olap.master_distribusi c
                     WHERE SUBSTR (a.kdpp, 1, 7) = b.kode_erp
                       AND a.tglbayar BETWEEN :tg1 AND :tg2
                       AND a.refnum IS NOT NULL
                       AND a.unsold IS NULL
                       and c.kd_dist=a.kd_dist
                  GROUP BY SUBSTR (a.kdpp, 13, 2),
                           a.tglbayar,
                           a.kdpp,
                           b.nama_bank,
                           a.tgl_rekon,
                           'PREPAID_'||c.SINGKATAN_DIST)
        GROUP BY channel,
                 jenis,
                 SUBSTR (kdpp, 1, 7),
                 nama_bank,
                 tglbayar,
                 tgl_rekon
        ORDER BY 1, 3)
 WHERE channel = :channel