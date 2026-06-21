import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'todo.dart'; // Importa a página de tarefas para podermos navegar até ela

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key}); // Boa prática: adicionar o construtor com a key

  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  // Variável que guarda o dia que está atualmente em foco no calendário
  DateTime _focusedDay = DateTime.now();
  
  // Variável para guardar o dia que o usuário clicou (opcional para uso futuro)
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendário'),
        backgroundColor: Colors.blueAccent, // Mantendo o padrão azul do seu app
      ),
      // SingleChildScrollView evita erros de tamanho caso a tela seja pequena
      body: SingleChildScrollView( 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Widget do pacote TableCalendar configurado corretamente
            TableCalendar(
              calendarFormat: CalendarFormat.month, 
              focusedDay: _focusedDay,             
              firstDay: DateTime(2000), // Ano limite passado    
              lastDay: DateTime(2050),  // Ano limite futuro    
              
              // Correção: 'F' maiúsculo em onFormatChanged
              onFormatChanged: (format) { 
                setState(() {
                  // Caso mude o formato do calendário (semana, quinzena, mês)
                });
              },
              
              // Evento disparado quando o usuário clica em qualquer dia do calendário
              onDaySelected: (selectedDay, focusedDay) {  
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay; // Atualiza o dia em foco
                });

                // Navega para a página do Todo list ao clicar em um dia
                Navigator.push(              
                  context,
                  MaterialPageRoute(
                    // PASSAMOS O PARÂMETRO AQUI:
                    builder: (context) => TodoPage(selectedDate: selectedDay),
                  ),
                );
              },
            ),
          ],
        ),
      ), 
    ); // O Scaffold agora fecha perfeitamente aqui
  }
}