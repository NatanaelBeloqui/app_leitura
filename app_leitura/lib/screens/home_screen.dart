// home_screen.dart
import 'package:flutter/material.dart';
import '../models/usuario.dart';

class Livro {
  final String titulo;
  final String autor;
  final String genero;
  final Color cor;

  const Livro({
    required this.titulo,
    required this.autor,
    required this.genero,
    required this.cor,
  });
}

const List<Livro> _livros = [
  Livro(
    titulo: 'O Senhor dos Anéis',
    autor: 'J.R.R. Tolkien',
    genero: 'Fantasia',
    cor: Color(0xFF6B8F71),
  ),
  Livro(
    titulo: 'E Não Sobrou Nenhum',
    autor: 'Agatha Christie',
    genero: 'Mistério',
    cor: Color(0xFF8B4A4A),
  ),
  Livro(
    titulo: 'Vinte Mil Léguas Submarinas',
    autor: 'Julio Verne',
    genero: 'Aventura',
    cor: Color(0xFF4A7B8B),
  ),
  Livro(
    titulo: 'Star Wars: Herdeiro do Império',
    autor: 'Timothy Zahn',
    genero: 'Ficção Científica',
    cor: Color(0xFF5A5A8B),
  ),
  Livro(
    titulo: 'As 48 Leis do Poder',
    autor: 'Robert Greene',
    genero: 'Não-ficção',
    cor: Color(0xFFD4A853),
  ),
];

class HomeScreen extends StatelessWidget {
  final Usuario usuario;

  const HomeScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1208),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildSectionTitle()),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _LivroTile(
                  livro: _livros[index],
                  posicao: index + 1,
                ),
                childCount: _livros.length,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1F0E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFD4A853).withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFD4A853).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Color(0xFFD4A853),
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Olá, ${usuario.nome.split(' ').first}! 👋',
                      style: const TextStyle(
                        color: Color(0xFFF5E6C8),
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Sua estante particular',
                      style: TextStyle(
                        color: const Color(0xFFF5E6C8).withOpacity(0.4),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFD4A853).withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome_rounded,
                    color: Color(0xFFD4A853), size: 16),
                const SizedBox(width: 10),
                Text(
                  '${_livros.length} livros lidos recentemente',
                  style: const TextStyle(
                    color: Color(0xFFD4A853),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
      child: Row(
        children: [
          const Text(
            'Últimas leituras',
            style: TextStyle(
              color: Color(0xFFF5E6C8),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFFD4A853).withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_livros.length}',
              style: const TextStyle(
                color: Color(0xFFD4A853),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LivroTile extends StatelessWidget {
  final Livro livro;
  final int posicao;

  const _LivroTile({required this.livro, required this.posicao});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1F0E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: livro.cor.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          // Número da posição
          SizedBox(
            width: 28,
            child: Text(
              '$posicao',
              style: TextStyle(
                color: livro.cor.withOpacity(0.5),
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          // Capa decorativa
          Container(
            width: 44,
            height: 58,
            decoration: BoxDecoration(
              color: livro.cor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: livro.cor.withOpacity(0.4),
              ),
            ),
            child: Icon(
              Icons.book_rounded,
              color: livro.cor,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          // Título e autor
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  livro.titulo,
                  style: const TextStyle(
                    color: Color(0xFFF5E6C8),
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  livro.autor,
                  style: TextStyle(
                    color: const Color(0xFFF5E6C8).withOpacity(0.45),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: livro.cor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    livro.genero,
                    style: TextStyle(
                      color: livro.cor,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.check_circle_rounded,
            color: livro.cor.withOpacity(0.6),
            size: 18,
          ),
        ],
      ),
    );
  }
}