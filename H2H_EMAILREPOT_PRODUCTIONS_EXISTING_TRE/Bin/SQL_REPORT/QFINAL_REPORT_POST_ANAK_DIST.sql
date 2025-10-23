SELECT   'A' urut, ':judul' jenis, tgltrans, COUNT (*) lembar,
         SUM (rptag + rpbk) rpbayar
    FROM h2h
   WHERE tgltrans BETWEEN :tg1 AND :tg2 AND (suspect='0' or suspect='2' or suspect is null ) and kdgerak='22'
   AND kd_dist = :kd_dist
GROUP BY tgltrans
order by 1,3