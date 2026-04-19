import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _navSelecionado = 3;

  void _irParaAba(int index) {
    if (index == _navSelecionado) return;

    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/home');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/agenda-estudos');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/desempenho');
        break;
      case 3:
        break;
    }
  }

  void _abrirEditarPerfil() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EditProfilePage(),
      ),
    );
  }

  Widget _itemPerfil({
    required IconData icon,
    required String titulo,
    VoidCallback? onTap,
    bool destaque = false,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(
              icon,
              color: destaque ? const Color(0xFFF2C94C) : Colors.white70,
              size: 22,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                titulo,
                style: TextStyle(
                  fontFamily: 'ClashDisplay',
                  color: destaque ? const Color(0xFFF2C94C) : Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white38,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Sair',
          style: TextStyle(
            fontFamily: 'ClashDisplay',
            color: Colors.white,
          ),
        ),
        content: const Text(
          'Deseja realmente sair da sua conta?',
          style: TextStyle(
            color: Colors.white70,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancelar',
              style: TextStyle(color: Colors.white70),
            ),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFF2C94C),
              foregroundColor: Colors.black,
            ),
            child: const Text('Sair'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 110),
              children: [
                Row(
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/home');
                      },
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFF181818),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0x22F2C94C),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                          size: 21,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'Meu Perfil',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFF181818),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0x22F2C94C),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.settings_outlined,
                        color: Colors.white,
                        size: 21,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.04),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: 92,
                                height: 92,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFF2C94C),
                                    width: 2,
                                  ),
                                  color: const Color(0xFF232323),
                                ),
                                child: ClipOval(
                                  child: Center(
                                    child: Image.asset(
                                      'assets/images/logo.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF2C94C),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFF121212),
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_outlined,
                                    size: 20,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Gabriela',
                                  style: TextStyle(
                                    fontFamily: 'ClashDisplay',
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '@juspass.study',
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: _abrirEditarPerfil,
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFF2C94C),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: const Text(
                            'Editar Perfil',
                            style: TextStyle(
                              fontFamily: 'ClashDisplay',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.04),
                    ),
                  ),
                  child: Column(
                    children: [
                      _itemPerfil(
                        icon: Icons.favorite_border_rounded,
                        titulo: 'Favoritos',
                      ),
                      Divider(color: Colors.white.withOpacity(0.06)),
                      _itemPerfil(
                        icon: Icons.download_outlined,
                        titulo: 'Downloads',
                      ),
                      Divider(color: Colors.white.withOpacity(0.06)),
                      _itemPerfil(
                        icon: Icons.language_rounded,
                        titulo: 'Idioma',
                      ),
                      Divider(color: Colors.white.withOpacity(0.06)),
                      _itemPerfil(
                        icon: Icons.location_on_outlined,
                        titulo: 'Localização',
                      ),
                      Divider(color: Colors.white.withOpacity(0.06)),
                      _itemPerfil(
                        icon: Icons.workspace_premium_outlined,
                        titulo: 'Assinatura',
                      ),
                      Divider(color: Colors.white.withOpacity(0.06)),
                      _itemPerfil(
                        icon: Icons.delete_outline_rounded,
                        titulo: 'Limpar cache',
                      ),
                      Divider(color: Colors.white.withOpacity(0.06)),
                      _itemPerfil(
                        icon: Icons.history_rounded,
                        titulo: 'Histórico',
                      ),
                      Divider(color: Colors.white.withOpacity(0.06)),
                      _itemPerfil(
                        icon: Icons.logout_rounded,
                        titulo: 'Sair',
                        destaque: true,
                        onTap: _mostrarLogout,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 18,
              child: _BottomNavBar(
                selectedIndex: _navSelecionado,
                onChanged: _irParaAba,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController nomeController =
      TextEditingController(text: 'Gabriela');
  final TextEditingController emailController =
      TextEditingController(text: 'gabriela@email.com');
  final TextEditingController usuarioController =
      TextEditingController(text: '@juspass.study');
  final TextEditingController senhaController =
      TextEditingController(text: '12345678');
  final TextEditingController telefoneController =
      TextEditingController(text: '(11) 99999-9999');

  bool obscurePassword = true;

  Widget _campo({
    required String label,
    required TextEditingController controller,
    bool obscure = false,
    Widget? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'ClashDisplay',
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          obscureText: obscure,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFF1C1C1C),
            suffixIcon: suffix,
            hintStyle: const TextStyle(color: Colors.white38),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    usuarioController.dispose();
    senhaController.dispose();
    telefoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
          children: [
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF181818),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0x22F2C94C),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                      size: 21,
                    ),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'Editar Perfil',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'ClashDisplay',
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2C94C),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: Colors.black,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFF2C94C),
                        width: 2,
                      ),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/logo.png'),
                        fit: BoxFit.cover,
                      ),
                      color: const Color(0xFF232323),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2C94C),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF121212),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.camera_alt_outlined,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _campo(
              label: 'Nome',
              controller: nomeController,
            ),
            const SizedBox(height: 18),
            _campo(
              label: 'E-mail',
              controller: emailController,
            ),
            const SizedBox(height: 18),
            _campo(
              label: 'Usuário',
              controller: usuarioController,
            ),
            const SizedBox(height: 18),
            _campo(
              label: 'Senha',
              controller: senhaController,
              obscure: obscurePassword,
              suffix: IconButton(
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Colors.white54,
                ),
              ),
            ),
            const SizedBox(height: 18),
            _campo(
              label: 'Telefone',
              controller: telefoneController,
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const _BottomNavBar({
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      Icons.home_outlined,
      Icons.calendar_today_outlined,
      Icons.bar_chart_outlined,
      Icons.person_outline,
    ];

    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0E0E0E),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: const Color(0x22F2C94C),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final selected = selectedIndex == index;

          return IconButton(
            onPressed: () => onChanged(index),
            icon: Icon(
              items[index],
              color: selected ? const Color(0xFFF2C94C) : Colors.white70,
              size: 22,
            ),
          );
        }),
      ),
    );
  }
}