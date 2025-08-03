import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/iphone_ad.dart';

class MyAdsScreen extends StatefulWidget {
  @override
  _MyAdsScreenState createState() => _MyAdsScreenState();
}

class _MyAdsScreenState extends State<MyAdsScreen> {
  late Box<IphoneAd> adsBox;

  @override
  void initState() {
    super.initState();
    adsBox = Hive.box<IphoneAd>('adsBox');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Ads'),
      ),
      body: ValueListenableBuilder(
        valueListenable: adsBox.listenable(),
        builder: (context, Box<IphoneAd> box, _) {
          if (box.values.isEmpty) {
            return Center(child: Text('No ads posted yet.'));
          }

          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final ad = box.getAt(index)!;
              return Card(
                margin: EdgeInsets.all(10),
                child: ListTile(
                  leading: ad.imagePath != null
                      ? Image.file(
                          File(ad.imagePath!),
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey[300],
                          child: Icon(Icons.phone_iphone, color: Colors.grey),
                        ),
                  title: Text(ad.model),
                  subtitle: Text('Price: NPR ${ad.price}\n${ad.description}'),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
