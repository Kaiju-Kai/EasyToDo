import 'package:auto_route/auto_route.dart';
import 'package:easy_todo/presentation/screens/widgets/todo_app_bar.dart';
import 'package:flutter/material.dart';

@RoutePage()
class TodoDetailScreen extends StatelessWidget {
  final int? id;
  const TodoDetailScreen({@pathParam this.id, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 35, 9, 80),
      appBar: TodoAppBar(
        showLeading: true,
        showActions: false,
        pageTitle: '$id',
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: SizedBox(
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        'Описание',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    Text(
                      'Краткое описание',
                      style: TextStyle(color: Colors.grey[800], fontSize: 16),
                    ),
                    const SizedBox(height: 20.0),
                    Center(
                      child: Text(
                        'Файлы',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Text('data $index');
                      },
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: const Row(
                        children: [
                          Icon(
                            Icons.description,
                            size: 20,
                            color: Colors.deepPurple,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Добавить файл',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.deepPurple,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
