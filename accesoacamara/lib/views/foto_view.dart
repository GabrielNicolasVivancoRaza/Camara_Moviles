import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/foto_controllers.dart';
import '../providers/foto_providers.dart';
import '../widgets/foto_item.dart';

class FotoView extends StatelessWidget{
  
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FotoProvider> (context);
    final controller = FotoController(provider);
    
    return Scaffold(
      appBar: AppBar(title: Text("Mis fotografias"),),
      body: ListView.builder(
        itemCount: provider.fotos.length,
          itemBuilder: (_,index){
          return FotoItem(foto: provider.fotos[index]);
          }),
      
      floatingActionButton: FloatingActionButton(
          onPressed: () => controller.tomatFoto(context),
      child: Icon(Icons.photo_camera_outlined),),
    );
  }
  
}
