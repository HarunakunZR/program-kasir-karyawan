uses crt;

var
  minyak, beras, gula, kecap, telur : longint;
  hargaminyak, hargaberas, hargagula, hargakecap, hargatelur : longint;
  jumlahminyak, jumlahberas, jumlahgula, jumlahkecap, jumlahtelur : integer;
  diskon, total, pajak, totalsetelahpajak : real;
  member, jenispembayaran : string;

begin
  clrscr;
  minyak := 20000;
  beras := 25000;
  gula := 18000;
  kecap := 15000;
  telur := 3000;

  writeln('===============================');
  writeln('       KASIR SEDERHANA        ');
  writeln('===============================');
  writeln('Minyak : Rp.', minyak);
  writeln('Beras  : Rp.', beras);
  writeln('Gula   : Rp.', gula);
  writeln('Kecap  : Rp.', kecap);
  writeln('Telur  : Rp.', telur);
  writeln('===============================');
  writeln;

  write('Masukkan jumlah minyak : '); readln(jumlahminyak);
  write('Masukkan jumlah beras  : '); readln(jumlahberas);
  write('Masukkan jumlah gula   : '); readln(jumlahgula);
  write('Masukkan jumlah kecap  : '); readln(jumlahkecap);
  write('Masukkan jumlah telur  : '); readln(jumlahtelur);
  writeln;

  hargaminyak := minyak * jumlahminyak;
  hargaberas := beras * jumlahberas;
  hargagula := gula * jumlahgula;
  hargakecap := kecap * jumlahkecap;
  hargatelur := telur * jumlahtelur;

  total := hargaminyak + hargaberas + hargagula + hargakecap + hargatelur;

  write('Apakah anda member (ya/tidak) : '); readln(member);
  if member = 'ya' then
    diskon := 0.1 * total
  else
    diskon := 0;

  pajak := 0.1 * (total - diskon);
  totalsetelahpajak := total - diskon + pajak;

  writeln;
  writeln('Total Harga          : Rp.', total:0:2);
  writeln('Diskon               : Rp.', diskon:0:2);
  writeln('Pajak (10%)          : Rp.', pajak:0:2);
  writeln('Total Setelah Pajak  : Rp.', totalsetelahpajak:0:2);
  writeln;

  write('Masukkan Jenis Pembayaran (tunai/kartu/QRIS) : ');
  readln(jenispembayaran);

  if jenispembayaran = 'kartu' then
  begin
    totalsetelahpajak := totalsetelahpajak + (0.02 * totalsetelahpajak);
    writeln('Total Setelah Biaya Kartu (2%) : Rp.', totalsetelahpajak:0:2);
  end;

  writeln;
  writeln('Terima kasih telah berbelanja!');
  readln;
end.
