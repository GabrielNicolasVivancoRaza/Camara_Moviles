import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/foto.dart';
import '../providers/foto_providers.dart';

class FotoController{

  final FotoProvider provider;
  final ImagePicker picker = ImagePicker();

  FotoController(this.provider);

  //metodo para tomar foto
  Future<void> tomatFoto(BuildContext context) async{
    final XFile? foto = await picker.pickImage(source: ImageSource.camera);

    //si la foto no es null
    if(foto != null) {
      provider.agregarFotos(
        Foto(path: foto.path, nombre: "Foto ${provider.fotos.length + 1}", description: "Foto guardada...")
      );

      //notificacion local
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Foto guardada de forma correcta"),
        behavior: SnackBarBehavior.floating, duration: Duration(seconds: 3),
        ),
      );
    }
  }
}