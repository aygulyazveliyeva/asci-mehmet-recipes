
import 'package:flutter/material.dart';

class TarifDetayEkrani extends StatefulWidget {
  const TarifDetayEkrani({super.key});

  @override
  State<TarifDetayEkrani> createState() =>
      _TarifDetayEkraniState();
}

class _TarifDetayEkraniState extends State<TarifDetayEkrani> {
  int kisiSayisi = 4;
  bool favoriMi = false;

  final Color arkaPlan = const Color(0xFFFFF5EC);
  final Color anaRenk = const Color(0xFF8B4513);

  String miktar(double deger) {
    return deger.toStringAsFixed(1).replaceAll('.0', '');
  }

  Widget malzeme(String ad, double miktarDegeri, String birim) {
    double hesaplananMiktar = miktarDegeri * kisiSayisi / 4;

    return ListTile(
      leading: Icon(
        Icons.check_circle_outline,
        color: anaRenk,
      ),
      title: Text(
        ad,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      trailing: Text(
        '${miktar(hesaplananMiktar)} $birim',
        style: TextStyle(
          color: anaRenk,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget adim(int numara, String aciklama) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: const Color(0xFFFFE3D2),
            child: Text(
              '$numara',
              style: TextStyle(
                color: anaRenk,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              aciklama,
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: arkaPlan,

      appBar: AppBar(
        backgroundColor: arkaPlan,
        foregroundColor: anaRenk,
        elevation: 0,
        title: const Text(
          'Tarif Detayı',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                favoriMi = !favoriMi;
              });
            },
            icon: Icon(
              favoriMi ? Icons.favorite : Icons.favorite_border,
              color: anaRenk,
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 220,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE3D2),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              Icons.cake,
              size: 100,
              color: anaRenk,
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Tiramisu',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: anaRenk,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'İtalyan mutfağının klasik ve nefis tatlısı. '
            'Kahve aroması ve yumuşacık kremasıyla '
            'her lokmada ayrı bir lezzet.',
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 22),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _bilgi(Icons.access_time, '30 dakika'),
              _bilgi(Icons.signal_cellular_alt, 'Orta'),
              _bilgi(Icons.people_outline, '$kisiSayisi kişi'),
            ],
          ),

          const SizedBox(height: 30),

          Text(
            'Malzemeler',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: anaRenk,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Kaç kişilik hazırlayacaksın?',
                style: TextStyle(fontSize: 14),
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      if (kisiSayisi > 1) {
                        setState(() => kisiSayisi--);
                      }
                    },
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text(
                    '$kisiSayisi kişi',
                    style: TextStyle(
                      color: anaRenk,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() => kisiSayisi++);
                    },
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 8),

          malzeme('Mascarpone peyniri', 250, 'g'),
          malzeme('Kedi dili bisküvi', 200, 'g'),
          malzeme('Kahve', 200, 'ml'),
          malzeme('Yumurta sarısı', 3, 'adet'),
          malzeme('Toz şeker', 75, 'g'),
          malzeme('Kakao', 20, 'g'),

          const SizedBox(height: 28),

          Text(
            'Hazırlanışı',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: anaRenk,
            ),
          ),

          const SizedBox(height: 18),

          adim(1, 'Yumurta sarılarını ve şekeri bir kapta çırpın.'),
          adim(2, 'Mascarpone peynirini ekleyip pürüzsüz olana kadar karıştırın.'),
          adim(3, 'Kedi dili bisküvileri hazırladığınız kahveye batırın.'),
          adim(4, 'Bisküvileri ve kremayı kat kat dizin.'),
          adim(5, 'Tatlıyı buzdolabında dinlendirin.'),
          adim(6, 'Servis etmeden önce üzerine kakao serpin.'),

          const SizedBox(height: 25),

          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF9A4A12),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 58),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: const Text(
              'Afiyet Olsun!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bilgi(IconData ikon, String yazi) {
    return Row(
      children: [
        Icon(ikon, color: anaRenk),
        const SizedBox(width: 5),
        Text(yazi),
      ],
    );
  }
}
