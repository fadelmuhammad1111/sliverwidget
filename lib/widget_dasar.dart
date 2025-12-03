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
                    child: Image.network('https://picsum.photos/800/400?random=1'),
                )
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 200,
              child: PageView(
                children: [
                  Image.network("https://picsum.photos/800/400?random=1"),
                  Image.network("https://picsum.photos/800/400?random=1"),
                  Image.network("https://picsum.photos/800/400?random=1")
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
                  child: Center(child: Text("Klik !")),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}