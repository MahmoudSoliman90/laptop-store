import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:start_end_project/feature/fav/fav_cubit/fav_cubit.dart';
import 'package:start_end_project/feature/home/model/lab_model.dart';
import '../../cubit/lap_cubit.dart';
import 'lap_details.dart';

class SuccessWidget extends StatelessWidget {
  const SuccessWidget({super.key, required this.list});

  final List<LabModel> list;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final laptop = list[index];
        final isFavorite = context.watch<FavCubit>().state is FavGetSuccessState &&
            (context.watch<FavCubit>().state as FavGetSuccessState)
                .product
                .contains(laptop);
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            clipBehavior: Clip.antiAlias,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF1A237E),
                    Color(0xFF3F51B5).withOpacity(0.9),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: 'laptop-${laptop.name}',
                    child: ClipRRect(
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20)),
                      child: Container(
                        height: 200,
                        width: double.infinity,
                        color: Color(0xFF1A237E), // خلفية زي الـ gradient
                        child: Image.network(
                          laptop.image,
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.contain, // تغيير لـ contain عشان تبقى كاملة
                          errorBuilder: (context, error, stackTrace) => Container(
                            height: 200,
                            color: Colors.grey.shade300,
                            child: Icon(Icons.broken_image,
                                size: 50, color: Colors.grey.shade600),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          laptop.name,
                          style: GoogleFonts.montserrat(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'EGP ${laptop.price.toStringAsFixed(2)}',
                          style: GoogleFonts.montserrat(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF00E5FF),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          laptop.description,
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: Colors.white70,
                            height: 1.4,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: laptop.status.toLowerCase() == 'available'
                                    ? Colors.green.withOpacity(0.2)
                                    : Colors.red.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                laptop.status,
                                style: GoogleFonts.montserrat(
                                  fontSize: 14,
                                  color: laptop.status.toLowerCase() ==
                                      'available'
                                      ? Colors.greenAccent
                                      : Colors.redAccent,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  laptop.category,
                                  style: GoogleFonts.openSans(
                                    fontSize: 14,
                                    color: Colors.white60,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                SizedBox(width: 8),
                                IconButton(
                                  icon: Icon(
                                    isFavorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFavorite
                                        ? Colors.redAccent
                                        : Colors.white70,
                                  ),
                                  onPressed: () {
                                    final favCubit = context.read<FavCubit>();
                                    if (isFavorite) {
                                      favCubit.deleteFavoriteCubit(id: laptop.id);
                                    } else {
                                      favCubit.addFavoriteCubit(id: laptop.id);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 8.0),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LaptopDetailScreen(laptop: laptop),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF00E5FF),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                        elevation: 2,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.info_outline, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'View Details',
                            style: GoogleFonts.montserrat(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}