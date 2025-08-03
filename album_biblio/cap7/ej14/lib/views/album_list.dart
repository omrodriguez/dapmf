import 'package:flutter/material.dart';
import '../model/albumbiblio.dart';
import '../model/album.dart';
import 'album_vista.dart';
import 'perfil_usuario.dart';

class AlbumLista extends StatefulWidget {

  const AlbumLista({super.key});

  @override
  State<AlbumLista> createState() => _AlbumListaState();
}

class _AlbumListaState extends State<AlbumLista> {
  int selectedAlbum = 0;
  late AlbumBiblio albumes;

  @override
  void initState() {
    super.initState();
    albumes = AlbumBiblio();
    albumes.addAlbum(Album( titulo: "The Dark Side of the Moon",
      artista: "Pink Floyd", anio: 1973, genre: Genre.rock));
    albumes.addAlbum(Album( titulo: "Pet Sounds",
      artista: "The Beach Boys", anio: 1966, genre: Genre.rock));
    albumes.addAlbum(Album( titulo: "OK Computer",
      artista: "Radiohead", anio: 1997, genre: Genre.rock));
    albumes.addAlbum(Album( titulo: "Who's next",
      artista: "The Who", anio: 1971, genre: Genre.rock));
    albumes.addAlbum(Album( titulo: "Nevermind",
      artista: "Nirvana", anio: 1991, genre: Genre.rock));
    albumes.addAlbum(Album( titulo: "Off the Wall",
      artista: "Michael Jackson", anio: 1979, genre: Genre.pop));
    albumes.addAlbum(Album( titulo: "Blonde on Blonde",
      artista: "Bob Dylan", anio: 1966, genre: Genre.rock));
    albumes.addAlbum(Album( titulo: "Born to Run",
      artista: "Bruce Springsteen", anio: 1975, genre: Genre.rock));}

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Biblioteca de Álbumes"),
        actions: [
          PopupMenuButton(
                itemBuilder:(context) => <PopupMenuEntry>[
                  const PopupMenuItem(
                    value: 1,
                    child: Text("Perfíl del usuario")),
                  const PopupMenuItem(
                    value: 2,
                    child: Text("Acerca de ...")),],
                onSelected: (value) {setState(() {
                  if (value == 1) {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const PerfilUsuario()));
                  } else if (value == 2) {
                    // Aquí se mostrará una página con datos de la aplicación
                  }});})],),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: ListTile.divideTiles(context: context, 
          tiles: crearLista(), color:Colors.amber).toList(),
        ),
      floatingActionButton: FloatingActionButton(
        onPressed: () { },
        tooltip: 'Nuevo album',
        child: const Icon(Icons.add),
      ),);}

  List<Widget> crearLista() {
    final List<Widget> lista = <Widget>[];
    for(int i = 0; i < albumes.albumes.length; i++ ){
      Album album = albumes.albumes[i];
      lista.add(
        ListTile(
          leading: const Icon(Icons.album),
          title: Text(album.titulo),
          subtitle: Text("${album.artista}, Año: ${album.anio}, Género: ${album.genero}"),
          trailing: SizedBox(width: 120,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: crearButtonsBar(i))),
          textColor: Colors.white,
          tileColor: Colors.lightBlue,
          selectedColor: Colors.blue,
          selectedTileColor: Colors.deepOrange.shade100,
          selected: (selectedAlbum == i),
          onTap: () => albumTapped(i)));
    }
    return lista;
  }

  void albumTapped(int i) {
    setState(() {
      selectedAlbum = i;
    });
  }

  Widget crearButtonsBar(int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
    children: [
      IconButton(
        tooltip: "Ver",
        onPressed: () { mostrarAlbum(context, index); },
        icon: const Icon(Icons.search)),
      IconButton(
        tooltip: "Editar",
        onPressed: () { }, 
        icon: const Icon(Icons.edit)),
      IconButton(
        tooltip: "Eliminar",
        onPressed: () { }, 
        icon: const Icon(Icons.delete)),
    ],);
  }
  void mostrarAlbum(BuildContext context, int index) {
    Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => 
              AlbumVista(album: albumes.getAlbumByIndex(index),),));}
}