class Pengaduan {
  String noLaporan;
  String namaPelapor;
  String jenisKriminal;
  String deskripsi;
  String status;
  bool isDikonfirmasi;

  Pengaduan({
    required this.noLaporan,
    required this.namaPelapor,
    required this.jenisKriminal,
    required this.deskripsi,
    required this.status,
    this.isDikonfirmasi = false,
  });
}