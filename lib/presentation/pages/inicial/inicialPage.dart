import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';

class InicialPage extends StatelessWidget {
	const InicialPage({super.key});

	final List<Map<String, String>> riceTypes = const [
		{
			'name': 'Arroz Branco',
			'image': 'imagens/arroz_branco.jpg.png',
		},
		{
			'name': 'Arroz Integral',
			'image': 'imagens/arroz_branco.jpg.png',
		},
		{
			'name': 'Arroz Selvagem',
			'image': 'imagens/arroz_branco.jpg.png',
		},
		{
			'name': 'Arroz Negro',
			'image': 'imagens/arroz_branco.jpg.png',
		},
	];

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: const Color(0xFFF8F6FA),
			body: SafeArea(
				child: Column(
					children: [
						Padding(
							padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
							child: Material(
								elevation: 2,
								borderRadius: BorderRadius.circular(30),
								child: Container(
									decoration: BoxDecoration(
										color: Colors.white,
										borderRadius: BorderRadius.circular(30),
									),
									child: Row(
										children: [
											const Padding(
												padding: EdgeInsets.symmetric(horizontal: 12.0),
												child: Icon(Icons.search, color: Color(0xFF6C2998)),
											),
											const Expanded(
												child: TextField(
													decoration: InputDecoration(
														hintText: 'Buscar arroz...',
														border: InputBorder.none,
														hintStyle: TextStyle(color: Colors.grey),
													),
												),
											),
											IconButton(
												icon: const Icon(Icons.mic_none, color: Color(0xFF6C2998)),
												onPressed: () {},
											),
										],
									),
								),
							),
						),
						Expanded(
							child: Padding(
								padding: const EdgeInsets.symmetric(horizontal: 8.0),
								child: GridView.builder(
									itemCount: riceTypes.length,
									gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
										crossAxisCount: 2,
										crossAxisSpacing: 18,
										mainAxisSpacing: 28,
										childAspectRatio: 0.80,
									),
									itemBuilder: (context, index) {
										final rice = riceTypes[index];
										return InkWell(
											borderRadius: BorderRadius.circular(24),
											onTap: () {},
											child: AnimatedContainer(
												duration: const Duration(milliseconds: 200),
												curve: Curves.easeInOut,
												decoration: BoxDecoration(
													color: const Color(0xFFF3EFFF),
													borderRadius: BorderRadius.circular(24),
													boxShadow: [
														BoxShadow(
															color: Colors.black.withOpacity(0.07),
															blurRadius: 16,
															offset: const Offset(0, 6),
														),
													],
												),
												padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 18),
												child: Column(
													mainAxisAlignment: MainAxisAlignment.center,
													crossAxisAlignment: CrossAxisAlignment.center,
													children: [
														Container(
															width: 100,
															height: 100,
															decoration: BoxDecoration(
																shape: BoxShape.circle,
																boxShadow: [
																	BoxShadow(
																		color: Colors.black.withOpacity(0.10),
																		blurRadius: 12,
																		offset: const Offset(0, 4),
																	),
																],
															),
															child: ClipOval(
																child: Image.asset(
																	rice['image']!,
																	width: 100,
																	height: 100,
																	fit: BoxFit.cover,
																	errorBuilder: (context, error, stackTrace) => Container(
																		width: 100,
																		height: 100,
																		color: Colors.grey[200],
																		child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
																	),
																),
															),
														),
														const SizedBox(height: 18),
														Text(
															rice['name']!,
															style: const TextStyle(
																fontSize: 18,
																fontWeight: FontWeight.w600,
																color: Color(0xFF4B2E83),
																letterSpacing: 0.1,
															),
															textAlign: TextAlign.center,
														),
													],
												),
											),
										);
									},
								),
							),
						),
					],
				),
			),
			bottomNavigationBar: Container(
				decoration: const BoxDecoration(
					color: Color(0xFF6C2998),
					borderRadius: BorderRadius.only(
						topLeft: Radius.circular(32),
						topRight: Radius.circular(32),
					),
					boxShadow: [
						BoxShadow(
							color: Color(0x33000000),
							blurRadius: 10,
							offset: Offset(0, -2),
						),
					],
				),
				padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 18),
				child: Row(
					mainAxisAlignment: MainAxisAlignment.spaceEvenly,
					children: const [
						Icon(Icons.home_rounded, color: Colors.white, size: 32),
						Icon(Icons.favorite_rounded, color: Colors.white, size: 32),
						Icon(Icons.person_rounded, color: Colors.white, size: 32),
					],
				),
			),
		);
	}
}
