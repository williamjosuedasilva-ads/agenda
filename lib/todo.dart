import 'package:flutter/material.dart';

// MODELO DE DADOS: Mantém a estrutura da Tarefa
class Tarefa {
  String nome;
  bool isCompleted;

  Tarefa({required this.nome, this.isCompleted = false});
}

class TodoPage extends StatefulWidget {
  final DateTime selectedDate;

  const TodoPage({super.key, required this.selectedDate});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  // Lista onde guardamos as tarefas em memória
  final List<Tarefa> _tasks = [];

  // Controlador para o campo de texto do diálogo de adicionar
  final TextEditingController _taskController = TextEditingController();

  // --- REGRA DE NEGÓCIO: FUNÇÃO DE ORDENAÇÃO INTELIGENTE ---
  void _ordenarLista() {
    _tasks.sort((a, b) {
      // 1ª Regra: Filtrar por Status (Pendentes primeiro)
      if (a.isCompleted && !b.isCompleted)
        return 1; // 'a' vai para o fim se estiver concluído e 'b' não
      if (!a.isCompleted && b.isCompleted)
        return -1; // 'a' vai para o início se for pendente e 'b' concluído

      // 2ª Regra: Se os status forem iguais, ordena por Ordem Alfabética (A-Z)
      return a.nome.toLowerCase().compareTo(b.nome.toLowerCase());
    });
  }

  // Altera o status da tarefa (Concluída / Pendente)
  void _toggleTaskCompletion(int index) {
    setState(() {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      _ordenarLista(); // Reordena a lista na hora após marcar/desmarcar
    });
  }

  // Remove uma única tarefa da lista
  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
      _ordenarLista(); // Reordena para garantir o alinhamento
    });
  }

  // Função para adicionar tarefa via diálogo
  void _showAddTaskDialog(BuildContext context) {
    _taskController.clear();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Adicionar Tarefa'),
          content: TextField(
            controller: _taskController,
            decoration: const InputDecoration(
              hintText: 'Digite o nome da tarefa...',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                if (_taskController.text.isNotEmpty) {
                  setState(() {
                    _tasks.add(Tarefa(nome: _taskController.text));
                    _ordenarLista(); // Reordena para que o novo item entre no lugar alfabético correto das pendentes
                  });
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Adicionar'),
            ),
          ],
        );
      },
    );
  }

  // Confirmação para remover todas as tarefas
  void _showRemoveAllTasksDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Remover Todas as Tarefas'),
          content: const Text(
            'Tem certeza de que deseja remover todas as tarefas?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.purple),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _tasks.clear();
                });
                Navigator.of(context).pop();
              },
              child: const Text(
                'Remover Todas',
                style: TextStyle(color: Colors.purple),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.selectedDate;
    final dataFormatada =
        "${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}/${data.year}";

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Agenda de - $dataFormatada'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Lista de tarefas
          Expanded(
            child: _tasks.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhuma tarefa para este dia.',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final tarefa = _tasks[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: Icon(
                            tarefa.isCompleted
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: tarefa.isCompleted
                                ? Colors.green
                                : Colors.red,
                          ),
                          title: Text(
                            tarefa.nome,
                            style: TextStyle(
                              decoration: tarefa.isCompleted
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.check),
                                onPressed: () => _toggleTaskCompletion(index),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.redAccent,
                                ),
                                onPressed: () => _removeTask(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // Bloco inferior de Botões
          Padding(
            padding: const EdgeInsets.all(50.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _showAddTaskDialog(context),
                  child: const Text('Adicionar Tarefa'),
                ),
                ElevatedButton(
                  onPressed: () => _showRemoveAllTasksDialog(context),
                  child: const Text('Remover Todas'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
