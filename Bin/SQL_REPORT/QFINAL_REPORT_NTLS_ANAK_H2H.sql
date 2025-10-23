SELECT   channel, jenis, kode_bank, nama_bank, tglbayar,
         SUM (lembar) AS lembar, SUM (rpbayar) rpbayar
    FROM (SELECT   channel, 'NONTAGLIS' jenis, kode_bank, nama_bank, tglbayar,
                   SUM (lembar) AS lembar, SUM (rpbayar) rpbayar
              FROM (SELECT   'BATAM' jenis,
                             DECODE (SUBSTR (a.kdpp, 13, 2),
                                     'L3', 'JTL',
                                     'F3', 'FM',
                                     'A3', 'ARTAJASA',
                                     'V3', 'VSI',
                                     'D3', 'SYB',
                                     'G3', 'GSP',
                                     'J3', 'JBT',
                                     'M3', 'MGK',
                                     'R3', 'NR',
									 'S3', 'ST',
									 'K3', 'PLK'
                                    ) channel,
                             a.suspect, b.nama_bank, a.tgltrans tglbayar,
                             COUNT (1) lembar,
                             SUBSTR (a.kdpp, 1, 7) AS kode_bank,
                             SUM (a.rptag) rpbayar
                        FROM transaksi_nontaglis a,
                             (SELECT   kode_erp, nama_bank, kdpp
                                  FROM master_kdpp
                              GROUP BY kode_erp, nama_bank, kdpp) b
                       WHERE a.kdpp = b.kdpp
                         AND a.tgltrans BETWEEN :tg1 AND :tg2
                         AND (   a.suspect = 0
                              OR a.suspect = 2
                              OR a.suspect IS NULL
                             )
                         AND kd_dist = :kd_dist
                    GROUP BY SUBSTR (a.kdpp, 13, 2),
                             'NONTAGLIS',
                             a.tgltrans,
                             a.kdpp,
                             b.nama_bank,
                             a.suspect)
          GROUP BY channel, jenis, nama_bank, kode_bank, tglbayar)
GROUP BY channel, jenis, kode_bank, nama_bank, tglbayar
ORDER BY 1, 2, 3