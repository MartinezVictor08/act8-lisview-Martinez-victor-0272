import 'package:flutter/material.dart';

void main() => runApp(const AppDentista());

class AppDentista extends StatelessWidget {
  const AppDentista({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Dentista(),
    );
  }
}

class Dentista extends StatelessWidget {
  const Dentista({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dentista el martinez 6J',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 101, 241, 211),
        leading: const Icon(
          Icons.camera_alt,
          color: Color.fromARGB(255, 0, 0, 0),
        ),
        actions: const [
          Icon(Icons.favorite, color: Color.fromARGB(255, 0, 0, 0)),
          SizedBox(width: 15),
          Icon(Icons.edit, color: Color.fromARGB(255, 0, 0, 0)),
          SizedBox(width: 15),
        ],
      ),
      // SE AGREGÓ LA PROPIEDAD BODY AQUÍ:
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: const Text(
                'Mi Perfil',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Abriendo Perfil...')),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.pinkAccent,
                child: Icon(Icons.favorite, color: Colors.white),
              ),
              title: const Text(
                'Dentistas',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Cargando Favoritos...')),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.amber,
                child: Icon(Icons.star, color: Colors.white),
              ),
              title: const Text(
                'Materiales',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Explorando planes Premium')),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.black87,
                child: Icon(Icons.logout, color: Colors.white),
              ),
              title: const Text(
                'Cerrar Sesión',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Cerrando sesión segura...')),
                );
              },
            ),
          ),
          // Ejemplo de cómo usar tu función personalizada:
          crearTarjetaPersonalizada(
            'https://raw.githubusercontent.com/diego-martinez-6j/img_IOS/main/dentista.jpg',
            'Dr. Martínez',
            'Especialista en Ortodoncia',
          ),
        ],
      ),
    );
  }
}

// Función fuera de la clase principal para mayor orden
Widget crearTarjetaPersonalizada(
  String urlImagen,
  String titulo,
  String subtitulo,
) {
  return Card(
    color: const Color.fromARGB(150, 31, 136, 162),
    elevation: 5,
    margin: const EdgeInsets.symmetric(vertical: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: ListTile(
      leading: CircleAvatar(backgroundImage: NetworkImage(urlImagen)),
      title: Text(
        titulo,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(subtitulo, style: const TextStyle(color: Colors.white70)),
      trailing: const Icon(Icons.favorite_border, color: Colors.white),
    ),
  );
}
