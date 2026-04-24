import 'package:flutter/material.dart';
import 'package:jwb_mobile/main.dart'; // Para usuarioLogado

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController telefoneController = TextEditingController();
  DateTime? dataNascimento;
  String? sexo;

  bool _mostraPerfil = false; // controla se mostra cadastro ou perfil

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.white,
    body: Column(
      children: [
        Container(
          height: 100,
          color: const Color(0xFF34568B),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.all(16),
          child: Image.asset('assets/logo-blue.png', height: 60),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF34568B),
                borderRadius: BorderRadius.circular(20),
              ),
              child: usuarioLogado != null ? _buildPerfil() : _buildFormulario(),
            ),
          ),
        ),
      ],
    ),
  );
}


  Widget _buildFormulario() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Cadastro',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          _buildCampoTexto("Nome completo", nomeController),
          _buildCampoTexto("Email", emailController),
          _buildCampoTexto("Senha", senhaController, isSenha: true),
          _buildCampoTexto("Telefone", telefoneController),
          const SizedBox(height: 12),
          _buildCampoDataNascimento(),
          const SizedBox(height: 12),
          _buildSexoSelector(),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
             onPressed: () {
  if (_formKey.currentState!.validate()) {
    usuarioLogado = Usuario(
      nome: nomeController.text,
      email: emailController.text,
      senha: senhaController.text,
      telefone: telefoneController.text,
      dataNascimento: dataNascimento,
      sexo: sexo,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Cadastro realizado!"),
      ),
    );

    // Limpa os campos (opcional)
    nomeController.clear();
    emailController.clear();
    senhaController.clear();
    telefoneController.clear();
    dataNascimento = null;
    sexo = null;

    setState(() {
      // Apenas atualiza a interface, não precisa do _mostraPerfil
    });
  }
},

              child: const Text(
                "Cadastrar",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerfil() {
    final usuario = usuarioLogado!;
    String inicialNome = usuario.nome.isNotEmpty
        ? usuario.nome[0].toUpperCase()
        : '?';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.orange,
          child: Text(
            inicialNome,
            style: const TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          usuario.nome,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        _buildInfoRow(Icons.email, usuario.email),
        _buildInfoRow(Icons.phone, usuario.telefone),
        _buildInfoRow(
          Icons.cake,
          usuario.dataNascimento != null
              ? '${usuario.dataNascimento!.day.toString().padLeft(2, '0')}/'
                '${usuario.dataNascimento!.month.toString().padLeft(2, '0')}/'
                '${usuario.dataNascimento!.year}'
              : 'Não informado',
        ),
        _buildInfoRow(Icons.person, usuario.sexo ?? 'Não informado'),
        const SizedBox(height: 32),
        ElevatedButton.icon(
          icon: const Icon(Icons.logout),
          label: const Text('Sair'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            padding:
                const EdgeInsets.symmetric(vertical: 14, horizontal: 32),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            textStyle: const TextStyle(fontSize: 18),
          ),
          onPressed: () {
            usuarioLogado = null;
            setState(() {
              _mostraPerfil = false; // volta para o cadastro
            });
          },
        ),
      ],
    );
  }

  Widget _buildCampoTexto(
    String label,
    TextEditingController controller, {
    bool isSenha = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        obscureText: isSenha,
        decoration: InputDecoration(
          hintText: label,
          fillColor: Colors.white,
          filled: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
        validator:
            (value) =>
                value == null || value.isEmpty ? 'Campo obrigatório' : null,
      ),
    );
  }

  Widget _buildCampoDataNascimento() {
    return Row(
      children: [
        const Icon(Icons.calendar_today, color: Colors.white),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            dataNascimento == null
                ? 'Data de Nascimento'
                : '${dataNascimento!.day}/${dataNascimento!.month}/${dataNascimento!.year}',
            style: const TextStyle(color: Colors.white),
          ),
        ),
        TextButton(
          onPressed: () async {
            final data = await showDatePicker(
              context: context,
              initialDate: DateTime(2000),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (data != null) {
              setState(() {
                dataNascimento = data;
              });
            }
          },
          child: const Text(
            "Selecionar",
            style: TextStyle(color: Colors.orange),
          ),
        ),
      ],
    );
  }

  Widget _buildSexoSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Sexo:", style: TextStyle(color: Colors.white)),
        Row(
          children: [
            Expanded(
              child: RadioListTile<String>(
                value: "Masculino",
                activeColor: Colors.orange,
                groupValue: sexo,
                title: const Text(
                  "Masculino",
                  style: TextStyle(color: Colors.white),
                ),
                onChanged: (value) {
                  setState(() {
                    sexo = value;
                  });
                },
              ),
            ),
            Expanded(
              child: RadioListTile<String>(
                value: "Feminino",
                activeColor: Colors.orange,
                groupValue: sexo,
                title: const Text(
                  "Feminino",
                  style: TextStyle(color: Colors.white),
                ),
                onChanged: (value) {
                  setState(() {
                    sexo = value;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String texto) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              texto,
              style: const TextStyle(fontSize: 17, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
