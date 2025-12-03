import 'package:flutter/material.dart';

class WidgetDasar extends StatefulWidget {
  const WidgetDasar({super.key});

  @override
  State<WidgetDasar> createState() => _WidgetDasarState();
}

class _WidgetDasarState extends State<WidgetDasar> {

  double boxsize = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 100,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text("Judul Widget"),
              background: Hero(
                tag: 'Hero', 
                child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(0),
                    child: Image.network(
                      'https://picsum.photos/800/400?random=1', 
                      fit: BoxFit.cover,),
                )
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 200,
              child: PageView(
                children: [
                  contohWidget("Page 1", Colors.green),
                  contohWidget("Page 2", Colors.red),
                  contohWidget("Page 3", Colors.blue),
                  contohWidget("Page 4", Colors.purple),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: InkWell(
                onTap: () {
                  setState(() {
                    boxsize = boxsize == 120 ? 180 : 120;
                  });
                },
                child: AnimatedContainer(
                  duration: Duration(
                    milliseconds: 500
                  ),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.all(20),
                  height: boxsize,
                  width: boxsize,
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(boxsize/6)
                  ),
                  child: Center(
                    child: Text("Klik !")),
                ),
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
                return ListTile(
                  leading: ClipRect(
                    child: Image.network('https://picsum.photos/id/$index/80'),
                  ),
                  title: Text("Gambar ke-$index"),
                  subtitle: Text("Keterangan gambar ke $index"),
                );
              },
              childCount: 5,
            )
          ),

          SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
                return ClipRect(
                  child: Image.network('https://picsum.photos/id/$index/80',
                  fit: BoxFit.cover,
                  ),
                );
              },
              childCount: 9
            ), 
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 10,
            ),
          )
        ],
      ),
    );
  }
}

Widget contohWidget(String title, Color color) {
  return Container(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(16)
    ),
    child: Center(
      child: Text(title),
    ),
  );
}