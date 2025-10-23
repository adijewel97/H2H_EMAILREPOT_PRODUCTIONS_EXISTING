SELECT *
  FROM (SELECT   channel, jenis, kode_bank, nama_bank, tgltrans, suspect,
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
                                   'M3', 'MGK'
                                  ) channel,
                           KET jenis,
                           SUBSTR (a.kdpp, 1, 7) AS kode_bank, a.suspect,
                           b.nama_bank, a.tgltrans, COUNT (1) lembar,
                           SUM (a.rptag + a.rpbk) rpbayar
                      FROM h2h a,
                           (SELECT   kode_erp, nama_bank
                                FROM master_kdpp
                            GROUP BY kode_erp, nama_bank) b
                     WHERE SUBSTR (a.kdpp, 1, 7) = b.kode_erp
                       AND a.tgltrans BETWEEN :tg1 AND :tg2
                       AND (   a.suspect = 0
                            OR a.suspect IS NULL
                            OR a.suspect = 5
                            OR a.suspect = 2
                            OR a.suspect = 6
                           )
                  GROUP BY SUBSTR (a.kdpp, 13, 2),
                           KET,
                           a.tgltrans,
                           SUBSTR (a.kdpp, 1, 7),
                           b.nama_bank,
                           a.suspect)
        GROUP BY channel, jenis, kode_bank, nama_bank, tgltrans, suspect
        ORDER BY 1, 2, 3)
 WHERE channel = :channel