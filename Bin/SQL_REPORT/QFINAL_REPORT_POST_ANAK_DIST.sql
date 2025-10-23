SELECT   'A' urut, --':judul' jenis, 
	'POSTPAID_'||b.singkatan_dist jenis,tgltrans, COUNT (*) lembar,
         SUM (rptag + rpbk) rpbayar
    FROM h2h a, olap.master_distribusi b
   WHERE a.tgltrans BETWEEN :tg1 AND :tg2 AND (suspect='0' or suspect='2' or suspect is null ) and kdgerak='22'
   AND a.kd_dist = :kd_dist
   and a.kd_dist = b.kd_dist
GROUP BY a.tgltrans, 'POSTPAID_'||b.singkatan_dist
order by 1,3