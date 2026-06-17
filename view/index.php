<?php

require_once "../database/database.php";
require_once "../class/TiketRegular.php";
require_once "../class/TiketIMAX.php";
require_once "../class/TiketVelvet.php";

$db = new Database();

function tampilkanStudio($jenisStudio, $db)
{
    $query = "SELECT * FROM tabel_tiket WHERE jenis_studio='$jenisStudio'";
    $result = $db->koneksi->query($query);

    echo "<h2>Studio $jenisStudio</h2>";

    echo "
    <table border='1' cellpadding='10' cellspacing='0' width='100%'>
        <tr>
            <th>ID</th>
            <th>Nama Film</th>
            <th>Jadwal Tayang</th>
            <th>Jumlah Kursi</th>
            <th>Total Harga</th>
            <th>Fasilitas</th>
        </tr>
    ";

    while ($row = $result->fetch_assoc()) {

        if ($jenisStudio == "Regular") {
            $tiket = new TiketRegular(
                $row['id_tiket'],
                $row['nama_film'],
                $row['jadwal_tayang'],
                $row['jumlah_kursi'],
                $row['harga_dasar_tiket'],
                $row['tipe_audio'],
                $row['lokasi_baris']
            );
        } elseif ($jenisStudio == "IMAX") {
            $tiket = new TiketIMAX(
                $row['id_tiket'],
                $row['nama_film'],
                $row['jadwal_tayang'],
                $row['jumlah_kursi'],
                $row['harga_dasar_tiket'],
                $row['kacamata_3d_id'],
                $row['efek_gerak_fitur']
            );
        } else {
            $tiket = new TiketVelvet(
                $row['id_tiket'],
                $row['nama_film'],
                $row['jadwal_tayang'],
                $row['jumlah_kursi'],
                $row['harga_dasar_tiket'],
                $row['bantal_selimut_pack'],
                $row['layanan_butler']
            );
        }

        echo "
        <tr>
            <td>{$row['id_tiket']}</td>
            <td>{$row['nama_film']}</td>
            <td>{$row['jadwal_tayang']}</td>
            <td>{$row['jumlah_kursi']}</td>
            <td>Rp " . number_format($tiket->hitungTotalHarga(), 0, ',', '.') . "</td>
            <td>" . $tiket->tampilkanInfoFasilitas() . "</td>
        </tr>
        ";
    }

    echo "</table><br><br>";
}

?>

<!DOCTYPE html>
<html>
<head>
    <title>Data Tiket Bioskop</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            margin: 20px;
        }

        h1{
            text-align: center;
        }

        h2{
            margin-top: 40px;
        }

        table{
            border-collapse: collapse;
        }

        th{
            background-color: #007bff;
            color: white;
        }

        th, td{
            padding: 10px;
            text-align: center;
        }
    </style>
</head>
<body>

<h1>Daftar Tiket Bioskop</h1>

<?php
tampilkanStudio("Regular", $db);
tampilkanStudio("IMAX", $db);
tampilkanStudio("Velvet", $db);
?>

</body>
</html>