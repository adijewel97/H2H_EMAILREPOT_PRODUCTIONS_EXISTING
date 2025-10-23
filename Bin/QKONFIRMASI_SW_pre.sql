select * FROM (
SELECT CHANNEL,PRODUK, kode_bank,nama_bank,KODE_GATEWAY,tglbayar,tgl_rekon,
SUM (lembar) lembar, SUM (rpbayar) rpbayar
FROM(
SELECT (select distinct nama_bank from olap.master_kdpp where substr(kdpp,1,7) = substr(a.kdpp,1,7) ) channel,
'PREPAID' PRODUK,USERID KODE_GATEWAY , substr(a.kdpp,1,7)kode_bank, b.nama_bank,
a.tglbayar tglbayar, a.tgl_rekon tgl_rekon, COUNT (1) lembar,
SUM (a.rptag) rpbayar
FROM olap.transaksi_prepaid a,
(SELECT kode_erp, nama_bank, kdpp
FROM olap.master_kdpp
GROUP BY kode_erp, nama_bank, kdpp) b
WHERE a.kdpp = b.kdpp
AND a.tglbayar BETWEEN :tg1 AND :tg2
AND a.refnum IS NOT NULL
AND a.unsold IS NULL
and exists (select 1 from olap.master_switcher z where a.userid=z.cdc_s_id
                  and z.h2hbank=1)
GROUP BY SUBSTR (a.kdpp, 1, 7),
a.tglbayar,
A.USERID,
--a.kdpp,
b.nama_bank,
a.tgl_rekon)
GROUP BY channel, PRODUK, kode_bank, nama_bank, KODE_GATEWAY,tglbayar, tgl_rekon
ORDER BY 1, 2, 3)
WHERE channel = :channel
