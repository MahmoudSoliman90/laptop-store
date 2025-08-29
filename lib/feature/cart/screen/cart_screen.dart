import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../home/model/lab_model.dart';
import '../../home/view/wedgit/lap_details.dart';
import '../cubit/card_cubit.dart';
import '../cubit/card_state.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Cart',
          style: GoogleFonts.poppins(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF1A237E),
        elevation: 0,
        flexibleSpace: Container(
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
        ),
      ),
      backgroundColor: Color(0xFF1A237E),
      body: BlocBuilder<CardCubit, CardState>(
        builder: (context, state) {
          if (state is CardLoading) {
            return Center(child: CircularProgressIndicator(color: Color(0xFF00E5FF)));
          }
          // if (state is CardErrorState) {
          //   return Center(
          //     child: Text(
          //       'Error: ${state.message}',
          //       style: GoogleFonts.montserrat(
          //         fontSize: 20,
          //         color: Colors.redAccent,
          //       ),
          //     ),
          //   );
          // }
          if (state is CardGetState) {
            if (state.product.isEmpty) {
              return Center(
                child: Text(
                  'Your Cart is Empty',
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    color: Colors.white70,
                  ),
                ),
              );
            }
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    itemCount: state.product.length,
                    itemBuilder: (context, index) {
                      final product = state.product[index];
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
                                  tag: 'product-${product.name}',
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                    child: Image.network(
                                      product.image,
                                      height: 200,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => Container(
                                        height: 200,
                                        color: Colors.grey.shade300,
                                        child: Icon(
                                          Icons.broken_image,
                                          size: 50,
                                          color: Colors.grey.shade600,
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
                                        product.name,
                                        style: GoogleFonts.montserrat(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'EGP ${product.price.toStringAsFixed(2)}',
                                        style: GoogleFonts.montserrat(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF00E5FF),
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        product.description,
                                        style: GoogleFonts.openSans(
                                          fontSize: 16,
                                          color: Colors.white70,
                                          height: 1.4,
                                        ),
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 8),
                                      ListTile(
                                        contentPadding: EdgeInsets.zero,
                                        title: Text(
                                          product.category,
                                          style: GoogleFonts.openSans(
                                            fontSize: 14,
                                            color: Colors.white60,
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                        // trailing: IconButton(
                                        //   icon: Icon(Icons.delete, color: Colors.redAccent),
                                        //   onPressed: () {
                                        //     context
                                        //         .read<CardCubit>()
                                        //         .deleteFromCart(id: product.id);
                                        //   },
                                        // ),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              IconButton(
                                                icon: Icon(Icons.remove_circle, color: Colors.white70),
                                                onPressed: () {
                                                  print('Decrease quantity for ${product.name}');
                                                },
                                              ),
                                              Text(
                                                '1',
                                                style: GoogleFonts.montserrat(
                                                  fontSize: 16,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              IconButton(
                                                icon: Icon(Icons.add_circle, color: Colors.white70),
                                                onPressed: () {
                                                  print('Increase quantity for ${product.name}');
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
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => LaptopDetailScreen(laptop: product),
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
                  ),
                ),
                if (state.product.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton(
                      onPressed: () {
                        print('Proceed to Checkout');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF00E5FF),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                        elevation: 2,
                      ),
                      child: Text(
                        'Proceed to Checkout',
                        style: GoogleFonts.montserrat(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }
          return Center(child: CircularProgressIndicator(color: Color(0xFF00E5FF)));
        },
      ),
    );
  }
}