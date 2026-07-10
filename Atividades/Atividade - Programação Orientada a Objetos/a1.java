import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

class Leitor {
    private String nome;
    private int idade;
    private Book livroAtual;

    public Leitor(String nome, int idade) {
        this.nome = nome;
        this.idade = idade;
    }

    public void lerLivro(Book livro) {
        this.livroAtual = livro;
        if (livro != null) {
            livro.adicionarLeitor(this);
        }
    }

    public String getNome() { return nome; }
    public int getIdade() { return idade; }
    public Book getLivroAtual() { return livroAtual; }
}

class Book {
    private final String isbn; // Atividade 1: Não pode ser modificado após criado
    private String titulo;
    private String autor;
    private List<Leitor> leitoresQueLeram; // Atividade 1: Lista de leitores
    private List<LocalDateTime> momentosEmprestados; // Atividade 2: Histórico de datas

    public Book(String isbn, String titulo, String autor) {
        this.isbn = isbn;
        this.titulo = titulo;
        this.autor = autor;
        this.leitoresQueLeram = new ArrayList<>();
        this.momentosEmprestados = new ArrayList<>();
    }

    public void adicionarLeitor(Leitor leitor) {
        if (!leitoresQueLeram.contains(leitor)) {
            leitoresQueLeram.add(leitor);
        }
    }

    public void registrarEmprestimo() {
        this.momentosEmprestados.add(LocalDateTime.now());
    }

    public String getIsbn() { return isbn; }
    public String getTitulo() { return titulo; }
    public String getAutor() { return autor; }
    public List<Leitor> getLeitoresQueLeram() { return leitoresQueLeram; }
    public List<LocalDateTime> getMomentosEmprestados() { return momentosEmprestados; }
}

class Library {
    private List<Book> acervo = new ArrayList<>();

    public void adicionarLivro(Book livro) { 
        acervo.add(livro); 
    }

    public List<Book> buscarPorTitulo(String titulo) {
        List<Book> resultados = new ArrayList<>();
        for (Book b : acervo) {
            if (b.getTitulo().equalsIgnoreCase(titulo)) {
                resultados.add(b);
            }
        }
        return resultados;
    }

    public List<Book> buscarPorAutor(String autor) {
        List<Book> resultados = new ArrayList<>();
        for (Book b : acervo) {
            if (b.getAutor().equalsIgnoreCase(autor)) {
                resultados.add(b);
            }
        }
        return resultados;
    }

    public void emprestarLivro(Book livro, Leitor leitor) {
        if (acervo.contains(livro)) {
            livro.registrarEmprestimo(); // Adiciona o momento emprestado no livro
            leitor.lerLivro(livro);
        }
    }
}

abstract class Shape {
    public abstract double calcularArea();
    public abstract double calcularPerimetro();
}

class Retangulo extends Shape {
    private double largura;
    private double altura;

    public Retangulo(double largura, double altura) {
        this.largura = largura;
        this.altura = altura;
    }

    @Override 
    public double calcularArea() { return largura * altura; }
    
    @Override 
    public double calcularPerimetro() { return 2 * (largura + altura); }
}

class Circulo extends Shape {
    private double raio;

    public Circulo(double raio) {
        this.raio = raio;
    }

    @Override 
    public double calcularArea() { return Math.PI * raio * raio; }
    
    @Override 
    public double calcularPerimetro() { return 2 * Math.PI * raio; }
}

interface PaymentMethod {
    void processarPagamento(double valor);
}

class CreditCard implements PaymentMethod {
    @Override 
    public void processarPagamento(double valor) { 
        System.out.println("   [Crédito] Pago R$" + valor + " com Cartão de Crédito."); 
    }
}

class Money implements PaymentMethod {
    @Override 
    public void processarPagamento(double valor) { 
        System.out.println("   [Dinheiro] Pago R$" + valor + " em espécie."); 
    }
}

class Pix implements PaymentMethod {
    @Override 
    public void processarPagamento(double valor) { 
        System.out.println("   [Pix] Pago R$" + valor + " via Pix instantâneo."); 
    }
}

abstract class Mensagem {
    private String remetente;
    public Mensagem(String remetente) { this.remetente = remetente; }
    public String getRemetente() { return remetente; }
    public abstract void exibir();
}

class MensagemTexto extends Mensagem {
    private String texto;
    public MensagemTexto(String remetente, String texto) { super(remetente); this.texto = texto; }
    @Override public void exibir() { System.out.println("   [" + getRemetente() + "]: " + texto); }
}

class MensagemImagem extends Mensagem {
    private String url;
    public MensagemImagem(String remetente, String url) { super(remetente); this.url = url; }
    @Override public void exibir() { System.out.println("   [" + getRemetente() + " enviou imagem]: 🖼️ " + url); }
}

class MensagemAudio extends Mensagem {
    private int segundos;
    public MensagemAudio(String remetente, int segundos) { super(remetente); this.segundos = segundos; }
    @Override public void exibir() { System.out.println("   [" + getRemetente() + " enviou áudio]: 🎵 " + segundos + "s"); }
}

class MensagemVideo extends Mensagem {
    private String resolucao;
    public MensagemVideo(String remetente, String resolucao) { super(remetente); this.resolucao = resolucao; }
    @Override public void exibir() { System.out.println("   [" + getRemetente() + " enviou vídeo]: 🎥 " + resolucao); }
}

class UsuarioApp {
    private String nome;
    public UsuarioApp(String nome) { this.nome = nome; }
    public String getNome() { return nome; }
    public void enviarMensagem(Grupo grupo, Mensagem msg) { grupo.receberMensagem(this, msg); }
}

class AdministradorApp extends UsuarioApp {
    public AdministradorApp(String nome) { super(nome); }
    public void removerUsuario(Grupo grupo, UsuarioApp usuario) { grupo.removerMembro(usuario); }
}

class Grupo {
    private List<UsuarioApp> membros = new ArrayList<>();
    public void adicionarMembro(UsuarioApp u) { membros.add(u); }
    public void removerMembro(UsuarioApp u) { membros.remove(u); }
    public void receberMensagem(UsuarioApp u, Mensagem m) {
        if (membros.contains(u)) {
            m.exibir();
        } else {
            System.out.println("   ⚠️ Usuário " + u.getNome() + " não pertence a este grupo.");
        }
    }
}

public class Main {
    public static void main(String[] args) {
        System.out.println("=== TESTANDO QUESTÕES 1 & 2 (Biblioteca) ===");
        Library lib = new Library();
        Book livro = new Book("123-ABC", "Java OO", "Deitel");
        lib.adicionarLivro(livro);
        
        Leitor leitor = new Leitor("Carlos", 20);
        lib.emprestarLivro(livro, leitor);
        System.out.println("   Livro emprestado com sucesso!");
        System.out.println("   Último leitor do livro: " + livro.getLeitoresQueLeram().get(0).getNome());
        System.out.println("   Data do empréstimo registrada: " + livro.getMomentosEmprestados().get(0));

        System.out.println("\n=== TESTANDO QUESTÃO 3 (Shapes) ===");
        Shape retangulo = new Retangulo(5, 4);
        Shape circulo = new Circulo(3);
        System.out.println("   Área do Retângulo: " + retangulo.calcularArea());
        System.out.println("   Perímetro do Círculo: " + circulo.calcularPerimetro());

        System.out.println("\n=== TESTANDO QUESTÃO 4 (Pagamentos) ===");
        PaymentMethod pag1 = new Pix();
        PaymentMethod pag2 = new CreditCard();
        pag1.processarPagamento(120.50);
        pag2.processarPagamento(45.00);

        System.out.println("\n=== TESTANDO DESAFIO EXTRA (App de Mensagens) ===");
        Grupo grupoPOO = new Grupo();
        AdministradorApp admin = new AdministradorApp("Alice (Admin)");
        UsuarioApp user = new UsuarioApp("Bruno");
        
        grupoPOO.adicionarMembro(admin);
        grupoPOO.adicionarMembro(user);

        // Polimorfismo enviando múltiplos tipos de mensagens
        user.enviarMensagem(grupoPOO, new MensagemTexto("Bruno", "Fala galera!"));
        admin.enviarMensagem(grupoPOO, new MensagemImagem("Alice (Admin)", "http://link.com"));
        user.enviarMensagem(grupoPOO, new MensagemAudio("Bruno", 15));
        admin.enviarMensagem(grupoPOO, new MensagemVideo("Alice (Admin)", "1080p"));
    }
}
