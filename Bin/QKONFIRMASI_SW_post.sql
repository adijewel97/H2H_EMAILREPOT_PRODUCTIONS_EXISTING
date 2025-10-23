select * FROM (
SELECT CHANNEL, PRODUK, kode_bank,nama_bank,KODE_GATEWAY,tgltrans, suspect,
                 SUM (lembar) lembar, SUM (rpbayar) rpbayar
            FROM(SELECT (select distinct nama_bank from olap.master_kdpp where substr(kdpp,1,7) = substr(a.kdpp,1,7) and rownum < 2) channel,
                           'POSTPAID' as PRODUK ,USERID KODE_GATEWAY ,
                           SUBSTR (a.kdpp, 1, 7) AS kode_bank, a.suspect,
                           b.nama_bank, a.tgltrans, COUNT (1) lembar,
                           SUM (a.rptag + a.rpbk) rpbayar
                      FROM olap.h2h a,
                           (SELECT   kode_erp, nama_bank, kdpp
                                FROM olap.master_kdpp
                            GROUP BY kode_erp, nama_bank, kdpp) b,olap.master_distribusi c
                     WHERE a.kdpp = b.kdpp
                       AND a.tgltrans BETWEEN :tg1 AND :tg2
                       AND (   a.suspect = 0
                            OR a.suspect IS NULL
                            OR a.suspect = 5
                            OR a.suspect = 2
                            OR a.suspect = 6)
                       and c.kd_dist=a.kd_dist
					   and exists (select 1 from olap.master_switcher z where a.userid=z.cdc_s_id
                        and z.h2hbank=1)
                           GROUP BY --a.nama_bank,
                           --KET,
                           A.USERID,
                           a.tgltrans,
                           c.SINGKATAN_DIST,
                           SUBSTR (a.kdpp, 1, 7),
                           b.nama_bank,
                           a.suspect)
GROUP BY channel, PRODUK, kode_bank, nama_bank, KODE_GATEWAY,tgltrans, suspect
        ORDER BY 1, 2, 3)
WHERE channel = :channel



