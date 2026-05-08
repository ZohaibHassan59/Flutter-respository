
import 'package:flutter/material.dart';
import 'package:movie_app/models/movies/movies.dart';
import 'package:movie_app/view/movie_detail/widget/detail_row_widget.dart';

class MovieDetailScreen extends StatelessWidget {
   final Movies movies;
  const MovieDetailScreen({super.key,required this.movies});

  @override
  Widget build(BuildContext context) {
     return Scaffold(
       body: CustomScrollView(
         
         slivers: [
           SliverAppBar(
             pinned: true,
             floating: false,
             expandedHeight: 250,
             toolbarHeight: 70,
             title: Text(movies.name.toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: Colors.white),maxLines: 2,),
             backgroundColor: Colors.blueGrey,
             // centerTitle: true,
             flexibleSpace: FlexibleSpaceBar(
               background: Image.network(movies.image?.medium ?? '',fit: BoxFit.cover,),
               collapseMode: CollapseMode.parallax,
             ),
           ),
       
           SliverToBoxAdapter(
             child: Card(
               child: Column(
                 children: [
                   DetailRowWidget(label: "Title", value: movies.name ?? ''),
                   SizedBox(height: 15,),
                   DetailRowWidget(label: "Status", value: movies.status ?? ""),
                   SizedBox(height: 15,),
                   DetailRowWidget(label: "Language", value: movies.language ?? ""),
                   SizedBox(height: 15,),
                   DetailRowWidget(label: "Schedule", value: movies.schedule?.days?.join(', ') ?? "N/A"),
       
                   SizedBox(height: 15,),
                   DetailRowWidget(label: "Runtime", value: "${movies.runtime ?? '-'} min "),
                   SizedBox(height: 15,),
                   DetailRowWidget(label: "Average Runtime", value: movies.averageRuntime?.toString() ?? "N/A"),
                   SizedBox(height: 15,),
                   DetailRowWidget(label: "Premiered", value: movies.premiered.toString()),
                   SizedBox(height: 15,),
                   DetailRowWidget(label: "Rating ", value: movies.rating?.average?.toString() ?? 'N/A')
       
                 ],
               ),
             ),
           ),
           SliverToBoxAdapter(
           child: Padding(
             padding: const EdgeInsets.all(8.0),
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Text("Summary:",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                 SizedBox(height: 12,),
                 Text(movies.summary?.replaceAll(RegExp(r'<[^>]*>'), '') ?? "No Summary available",style: TextStyle(color: Colors.brown,fontSize: 20),),

               ],
             ),
           ),
           )
         ],
       ),
     );
  }
}


//Scaffold(
//   backgroundColor: Color(0xFFF2F3F7),
//   appBar: AppBar(
//     title: Text(movies.name.toString()),
//     centerTitle: true,
//     backgroundColor: Colors.tealAccent,
//   ),
// body: Column(
//   // mainAxisAlignment: MainAxisAlignment.center,
//   crossAxisAlignment: CrossAxisAlignment.center,
//   children: [
//     SizedBox(
//       height: 50,
//     ),
//     Expanded(
//       child: ClipRRect(
//
//         borderRadius: BorderRadius.circular(16),
//         child: Image.network(movies.image?.medium ?? '',
//
//           fit: BoxFit.contain,
//         ),
//       ),
//     ),
//     SizedBox(height: 50,),
//     Padding(
//       padding: const EdgeInsets.all(15),
//       child: Card(
//              color: Colors.white ,
//          child: Column(
//            children: [
//              DetailRowWidget(label: "Title", value: movies.name ?? ""),
//              SizedBox(height: 15,),
//              DetailRowWidget(label: "Status", value: movies.status ?? ""),
//              SizedBox(height: 15,),
//              DetailRowWidget(label: "Country", value: movies.language ?? ""),
//              SizedBox(height: 15,),
//              DetailRowWidget(label: "Schedule", value: movies.schedule?.days.toString() ?? ""),
//
//              SizedBox(height: 15,),
//              DetailRowWidget(label: "Runtime", value: movies.runtime?.toString() ?? ""),
//              SizedBox(height: 15,),
//              DetailRowWidget(label: "Average Runtime", value: movies.averageRuntime?.toString() ?? "N/A"),
//              SizedBox(height: 15,),
//              DetailRowWidget(label: "Premiered", value: movies.premiered.toString()),
//              SizedBox(height: 15,),
//              DetailRowWidget(label: "Rating ", value: movies.rating?.average?.toString() ?? 'N/A')
//
//
//            ],
//          ),
//       ),
//     ),
//     Text("Summary:"),
//     SizedBox(width: 5,),
//     Text(movies.summary.toString())
//   ],
// ),
//
// );

// body: CustomScrollView(
//   slivers: [
//     SliverAppBar(
//       backgroundColor: Colors.black12,
//       toolbarHeight: 150,
//       floating: true,
//       centerTitle: true,
//       pinned: true,
//       stretch: true,
//       expandedHeight: 400,
//       flexibleSpace: FlexibleSpaceBar(
//         background: Image.network(
//             movies.image?.medium ?? '',fit: BoxFit.contain,
//         ),
//         title: Text(movies.name.toString(),style: TextStyle(color: Colors.white),),
//       ),
//     ),
//     SliverFillRemaining(
//
//     ),
//   ],
// )