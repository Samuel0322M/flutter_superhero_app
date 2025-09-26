import 'package:flutter/material.dart';
import 'package:flutter_super_hero_app/data/models/superhero_detail_response.dart';
import 'package:flutter_super_hero_app/data/models/superhero_response.dart';
import 'package:flutter_super_hero_app/data/repositorio.dart';

class SuperheroSearch extends StatefulWidget {
  const SuperheroSearch({super.key});

  @override
  State<SuperheroSearch> createState() => _SuperheroSearchState();
}

class _SuperheroSearchState extends State<SuperheroSearch> {
  Future<SuperheroResponse?>? _superheroinfo;
  Repositorio repositorio = Repositorio();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SuperHero search")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search a SuperHero",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (text) {
                setState(() {
                  _superheroinfo = repositorio.fetchSuperheroinfo(text);
                });
              },
            ),
          ),
          bodyList(),
        ],
      ),
    );
  }

  FutureBuilder<SuperheroResponse?> bodyList() {
    return FutureBuilder(
          future: _superheroinfo,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text("ha ocurrido un error ${snapshot.error}");
            } else if (snapshot.hasData) {
              var superHeroList = snapshot.data?.result;
              return Expanded(
                child: ListView.builder(
                  itemCount: superHeroList?.length ?? 0,
                  itemBuilder: (context, index) {
                    if (superHeroList != null) {
                      return itemSuperHeroe(superHeroList[index]);
                    } else {
                      return Text("error");
                    }
                  },
                ),
              );
            } else {
              return Text("no hay resultados");
            }
          },
        );
  }

  Column itemSuperHeroe(SuperheroDetailResponse item) => Column(
    children: [
      
      Image.network(item.url, height: 250, width: double.infinity, fit: BoxFit.fill,),
      Text(item.url),
      Text(item.name)
    ],
  );
}
