select * FROM (
SELECT CHANNEL,PRODUK, kode_bank,nama_bank,KODE_GATEWAY,tgltrans,suspect,
SUM (lembar) lembar, SUM (rpbayar) rpbayar
FROM(
SELECT (select distinct nama_bank from olap.master_kdpp where substr(kdpp,1,7) = substr(a.kdpp,1,7) ) channel,
'NONTAGLIS' PRODUK,USERID KODE_GATEWAY,
substr(a.kdpp,1,7) AS kode_bank,a.suspect, b.nama_bank,
a.tgltrans tgltrans,COUNT (1) lembar, SUM (a.rptag) rpbayar
FROM olap.transaksi_nontaglis a,
(SELECT kode_erp, nama_bank, kdpp
FROM olap.master_kdpp
GROUP BY kode_erp, nama_bank, kdpp)b
WHERE a.kdpp = b.kdpp
AND a.tgltrans BETWEEN :tg1 AND :tg2
AND (a.suspect = 0 OR a.suspect = 2 OR a.suspect IS NULL)
 and exists (select 1 from olap.master_switcher z where a.userid=z.cdc_s_id
              and z.h2hbank=1)
GROUP BY --SUBSTR (a.kdpp, 1, 7),
a.userid,
a.tgltrans,
substr(a.kdpp,1,7),
b.nama_bank,
a.suspect)
group by 
CHANNEL,PRODUK, kode_bank,nama_bank,KODE_GATEWAY,tgltrans,suspect)
WHERE channel = :channel