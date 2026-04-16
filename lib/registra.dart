import 'package:flutter/material.dart';
import 'tela_confirma.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => RegistrationScreenState();
}

class RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController ageTextController = TextEditingController();
  final TextEditingController userEmailController = TextEditingController();

  bool termsAccepted = false;
  List<String> genderOptions = ['Masculino', 'Feminino', 'Outro'];
  String? selectedGender;

  void showErrorMessage(String errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
    );
  }

  InputDecoration customFieldStyle(String hintTextLabel) {
    return InputDecoration(
      hintText: hintTextLabel,
      labelText: hintTextLabel,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro de Usuário'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Preencha os campos abaixo",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                TextField(
                  controller: userNameController,
                  textInputAction: TextInputAction.next,
                  decoration: customFieldStyle("Nome"),
                ),
                const SizedBox(height: 16),

                TextField(
                  controller: ageTextController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  decoration: customFieldStyle("Idade"),
                ),
                const SizedBox(height: 16),

                TextField(
                  controller: userEmailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  decoration: customFieldStyle("Email"),
                ),
                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  decoration: customFieldStyle("Sexo"),
                  initialValue: selectedGender,
                  hint: const Text("Selecione seu sexo"),
                  items: genderOptions.map((String optionValue) {
                    return DropdownMenuItem<String>(
                      value: optionValue,
                      child: Text(optionValue),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedGender = newValue;
                    });
                  },
                ),
                const SizedBox(height: 20),

                Row(
                  children: [
                    Checkbox(
                      value: termsAccepted,
                      activeColor: Colors.green[900],
                      onChanged: (bool? newValue) {
                        setState(() {
                          termsAccepted = newValue ?? false;
                        });
                      },
                    ),
                    const Expanded(
                      child: Text(
                        "Aceito os termos de uso e condições.",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: validateAndRegister,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[900],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      "Cadastrar",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateAndRegister() {
    String userEmailTrimmed = userEmailController.text.trim();
    String ageTextTrimmed = ageTextController.text.trim();
    String userNameTrimmed = userNameController.text.trim();

    if (!termsAccepted) {
      showErrorMessage("Aceite os termos de uso!");
      return;
    }

    if (ageTextTrimmed.isEmpty) {
      showErrorMessage("A idade não pode estar vazia.");
      return;
    }

    int parsedAge;
    try {
      parsedAge = int.parse(ageTextTrimmed);
      if (parsedAge < 18) {
        showErrorMessage("Você não pode ter menos de 18 anos!");
        return;
      }
    } catch (e) {
      showErrorMessage("Idade inválida. Digite apenas números.");
      return;
    }

    if (selectedGender == null) {
      showErrorMessage("Selecione um sexo.");
      return;
    }

    if (userEmailTrimmed.isEmpty ||
        !userEmailTrimmed.contains('@') ||
        !userEmailTrimmed.contains('.')) {
      showErrorMessage("Por favor, insira um e-mail válido com '@'");
      return;
    }

    if (userNameTrimmed.isEmpty) {
      showErrorMessage("O nome não pode ser vazio.");
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaConfirma(
          termsAccepted: termsAccepted,
          userEmail: userEmailTrimmed,
          userAge: parsedAge,
          userGender: selectedGender!,
          userName: userNameTrimmed,
        ),
      ),
    );
  }

  @override
  void dispose() {
    userNameController.dispose();
    ageTextController.dispose();
    userEmailController.dispose();
    super.dispose();
  }
}
