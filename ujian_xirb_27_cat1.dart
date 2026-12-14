import 'dart:io';

double hitungPakan({
    required double berat,
    required int populasi,
    double persentase=2.5,
}){
    double totalBerat= berat*populasi;
    return totalBerat*(persentase/100);
}

String tentukanStatus(int? populasi){

  if (populasi==null||populasi<0){
    return 'data populas ga valid';
  }
  else if(populasi==0){
    return 'Status: "PUNAH (Extinct)", Tindakan: "Arsip Data"'; 
  }
  else if(populasi <50){
    return 'Status: "CRITICAL(krisis)",Tindakan:"Penangkaran Intensif Prioritas utama"';
  }
  else if(populasi <= 250){
    return 'Status: "ENDANGERED(terancam)", Tindakan:"Proteksi Habitat & Monitoring Ketat"';
  }
  else{
    return 'status:"Aman",Tindakan"Observasi Berkala"';
  }
}

String cekKondisiSuhu(double? suhu){
  
  if(suhu==null){
    return 'data suhu ga valid bosku';
  }
  else if(suhu<36){
    return 'Kondisi:"Hipotermia"';
  }
  else if(suhu<39){
    return 'Kondisi: "Normal bos"';
  }
  else if(suhu>39){
    return 'Kondisi:"Demam"';
  }
  else{
    return 'Kondisi:"normal aje bang"';
  }
}

Map<String , dynamic>? CariSpesimen(
  List<Map<String , dynamic>>
  daftar ,
  String nama,
){
  for(var spesimen in daftar){
    if(spesimen['nama'].toString().toLowerCase()==nama.toLowerCase()){
      return spesimen;
    }
  }
  return null;
}

void main(){
  
  print('==station 1==');
  
  String namaSpesimen = 'orangUtan Kalimantan';
  String namaHabitat = 'Hutan Hujan Tropis';
  int jumlahDipantau= 12;
  double beratPerEkor=55.5;

  double totalBerat= jumlahDipantau*beratPerEkor;
  double kebutuhanPakan= hitungPakan(berat: beratPerEkor, populasi: jumlahDipantau);

  print('NAMA SPESIMEN : $namaSpesimen');
  print('Nama Habitat: $namaHabitat');
  print('Jumlah Di Pantau:$jumlahDipantau');
  print('Berat Per Ekor :$beratPerEkor kg');
  print('Total Berat:$totalBerat kg');
  print('Kebutuhan Pangan: $kebutuhanPakan kg/hari');



  print('\n ==Station 2==');
  stdout.write('Masukan Jumlah populasi Baru:');
  String? inputPopulasi = stdin.readLineSync();

  stdout.write('Masukan Suhu Tubuh Spesimen:');
  String? inputSuhu = stdin.readLineSync();

  int? populasiBaru= int.tryParse(inputPopulasi?? '');
  double? suhuTubuh = double.tryParse(inputSuhu??'');

  print(cekKondisiSuhu(suhuTubuh));
  print(tentukanStatus(populasiBaru));



  print('\n ==station3==');
  List<Map<String,dynamic>> inventarisSpesimen =[
    {'nama':'Harimau Sumatra','populasi':350,'terancam':true},
    {'nama':'Gajah Sumatra','populasi':1200,'terancam':true},
    {'nama':'Burung Jalak Bali','populasi':45,'terancam':true},
    {'nama':'Ayam Hutan','populasi':5000,'terancam':false},

  ];
  int totalPopulasiTerancam=0;
  Map<String , dynamic> spesimenTerkecil=inventarisSpesimen[0];

  print('Spesimen berkategori terancam:');
  
  for( var spesimen in inventarisSpesimen){
    if(spesimen['terancam']==true){
      print('- ${spesimen['nama']} (Populasi: ${spesimen['populasi']})');
      totalPopulasiTerancam+= spesimen['populasi'] as int;
    }

    if((spesimen['populasi'] as int )<(spesimenTerkecil['populasi'] as int)){
      spesimenTerkecil = spesimen;
    }
  }
  print('total populasi spesimen terancam: $totalPopulasiTerancam');
  print('total spesimen terkecil adalah : ${spesimenTerkecil['nama']} (${spesimenTerkecil['populasi']})'
  );


  print('\n ==section4==');

  stdout.write('Masukan nama spesimen');
  String namaDicari= stdin.readLineSync() ??'';

  Map<String , dynamic> ? hasilCari= CariSpesimen(inventarisSpesimen , namaDicari);

  if(hasilCari !=null){
    int? pop = hasilCari['populasi'] as int?;
    print('ditemukan: ${hasilCari['nama']} | Populasi:$pop');
    print(tentukanStatus(pop));
  }
  else{
    print('spesimen "$namaDicari" Tdak di temuukan');
  }

}