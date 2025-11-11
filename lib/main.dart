import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Lab08.. ahora es el lab 13 App',
      theme: const CupertinoThemeData(
        primaryColor: CupertinoColors.systemBlue,
        // fondo tipo iOS grouped
        scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
        // ajustar tipografías para un look más iOS
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(fontSize: 16.0, color: CupertinoColors.label),
          navTitleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
          navLargeTitleTextStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
          actionTextStyle: TextStyle(fontSize: 16.0, color: CupertinoColors.activeBlue),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// 1. VISTA DE LOGIN
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // Usamos un CustomScrollView con CupertinoSliverNavigationBar para título grande
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('LOGIN'),
            middle: const Text(''),
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    CupertinoTextField(
                      controller: _emailController,
                      placeholder: 'Email',
                      padding: const EdgeInsets.all(14),
                    ),
                    const SizedBox(height: 12),
                    CupertinoTextField(
                      controller: _passwordController,
                      obscureText: true,
                      placeholder: 'Password',
                      padding: const EdgeInsets.all(14),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 48,
                      child: CupertinoButton.filled(
                        onPressed: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(builder: (context) => const MenuScreen()),
                          );
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: const Text('LOGIN', style: TextStyle(fontSize: 16)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: CupertinoButton(
                        onPressed: () {},
                        child: const Text('¿Olvidaste tu contraseña?'),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 2. VISTA DE MENÚ PRINCIPAL
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Menu con secciones agrupadas al estilo iOS
    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('MENU'),
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            automaticallyImplyLeading: false,
          ),
          SliverSafeArea(
            top: false,
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  const SizedBox(height: 12),
                  // Sección principal
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemBackground.resolveFrom(context),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: CupertinoColors.systemGrey.withOpacity(0.06), blurRadius: 6),
                      ],
                    ),
                    child: Column(
                      children: [
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
                          onPressed: () {
                            Navigator.push(
                              context,
                              CupertinoPageRoute(builder: (context) => const FruitListScreen()),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('Frutas'),
                              Icon(CupertinoIcons.right_chevron),
                            ],
                          ),
                        ),
                        Container(height: 1, color: CupertinoColors.separator.resolveFrom(context)),
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
                          onPressed: () {
                            Navigator.push(
                              context,
                              CupertinoPageRoute(builder: (context) => const ProductRegistrationScreen()),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('Registro de Productos'),
                              Icon(CupertinoIcons.right_chevron),
                            ],
                          ),
                        ),
                        Container(height: 1, color: CupertinoColors.separator.resolveFrom(context)),
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('Logout'),
                              Icon(CupertinoIcons.person),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 3. VISTA DE LISTA DE FRUTAS
class FruitListScreen extends StatelessWidget {
  const FruitListScreen({super.key});

  final List<String> fruits = const [
    'Manzana',
    'Banana',
    'Naranja',
    'Pera',
    'Uva',
    'Fresa',
    'Piña',
    'Mango',
    'Kiwi',
    'Papaya',
  ];

  @override
  Widget build(BuildContext context) {
    // Lista de frutas con buscador y estilo iOS
    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Frutas'),
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            leading: CupertinoButton(
              padding: EdgeInsets.zero,
              child: const Icon(CupertinoIcons.back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: CupertinoSearchTextField(
                onChanged: (value) {},
                placeholder: 'Buscar fruta',
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Column(
                  children: [
                    CupertinoListTile(
                      title: Text('Item ${index + 1}'),
                      subtitle: Text(fruits[index]),
                      trailing: const Icon(CupertinoIcons.info),
                      onTap: () {},
                    ),
                    Container(height: 1, color: CupertinoColors.separator.resolveFrom(context)),
                  ],
                );
              },
              childCount: fruits.length,
            ),
          ),
          SliverFillRemaining(hasScrollBody: false, child: const SizedBox.shrink()),
        ],
      ),
    );
  }
}

// 4. VISTA DE REGISTRO DE PRODUCTOS
class ProductRegistrationScreen extends StatefulWidget {
  const ProductRegistrationScreen({super.key});

  @override
  State<ProductRegistrationScreen> createState() => _ProductRegistrationScreenState();
}

class _ProductRegistrationScreenState extends State<ProductRegistrationScreen> {
  final TextEditingController _productController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Formulario con estilo de formulario iOS
    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Registro'),
            middle: const Text(''),
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            leading: CupertinoButton(
              padding: EdgeInsets.zero,
              child: const Icon(CupertinoIcons.back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: CupertinoFormSection(
                header: const Text('REGISTRO DE PRODUCTOS'),
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _productController,
                    placeholder: 'Nombre del producto',
                  ),
                  CupertinoTextFormFieldRow(
                    controller: _priceController,
                    placeholder: 'Precio',
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: CupertinoButton.filled(
                      onPressed: () {
                        showCupertinoDialog(
                          context: context,
                          builder: (BuildContext context) => CupertinoAlertDialog(
                            title: const Text('Producto guardado'),
                            content: const Text('Producto guardado (estático)'),
                            actions: <CupertinoDialogAction>[
                              CupertinoDialogAction(
                                child: const Text('OK'),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text('GUARDAR'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CupertinoButton(
                      color: CupertinoColors.systemGrey,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Volver al Menú'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
