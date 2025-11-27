<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Local.aspx.cs" Inherits="IFDLE_Project.Local1" %>
<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>IFdle</title>
    <link rel="stylesheet" href="css/bootstrap.css">
    <link rel="stylesheet" href="css/style.css">
    <style>

    body {
      margin: 0;
      padding: 0;
      font-family: Arial, sans-serif;
      background: #f8f8f8 url('img/Fundo.png') no-repeat center center fixed;
      background-size: cover;
      color: #004d26;
      text-align: center;
    }

    header {
      margin-top: 30px;
    }

    header h1 {
      color: #006837;
      font-size: 2.5rem;
      font-weight: bold;
    }

    header p {
      font-size: 1.2rem;
      color: #333;
    }

    .map-buttons {
      margin: 20px auto;
      max-width: 800px;
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 10px;
    }

    .map-buttons button {
      background: #006837;
      border: none;
      padding: 12px 20px;
      border-radius: 8px;
      color: white;
      font-weight: bold;
      cursor: pointer;
      transition: 0.2s;
    }

    .map-buttons button:hover {
      background: #004d26;
      transform: scale(1.05);
    }

    .toggle {
      margin: 20px auto;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
    }

    .toggle input[type="checkbox"] {
      display: none;
    }

    .toggle label {
      position: relative;
      display: inline-block;
      width: 60px;
      height: 30px;
      background: #ccc;
      border-radius: 30px;
      cursor: pointer;
      transition: background 0.3s;
    }

    .toggle label::after {
      content: "";
      position: absolute;
      top: 4px;
      left: 4px;
      width: 22px;
      height: 22px;
      background: white;
      border-radius: 50%;
      transition: 0.3s;
    }

    .toggle input[type="checkbox"]:checked + label {
      background: #006837;
    }

    .toggle input[type="checkbox"]:checked + label::after {
      transform: translateX(30px);
    }

    .map-area {
      margin: 30px auto;
      width: 500px;
      height: 400px;
      background: #e5f2e8;
      border: 3px solid #006837;
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .map-area p {
      font-size: 1.3rem;
      font-weight: bold;
      color: #004d26;
    }

    .result-grid {
      margin-top: 20px;
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 15px;
      max-width: 700px;
      margin-left: auto;
      margin-right: auto;
    }

    .card {
      background: #006837;
      color: white;
      border-radius: 10px;
      padding: 15px;
      font-weight: bold;
      box-shadow: 0px 4px 6px rgba(0,0,0,0.2);
    }

  </style>
</head>

<body>
<header>
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.html">
                <img src="img/IFdle-removebg-preview.png" alt="" class="logo-jogos">
            </a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link nav-aba"  href="Default.aspx">Menu</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-aba" href="Disciplina.aspx">Disciplina</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link link-ativo">Local</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-aba" href="Docente.aspx">Docente</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-aba" href="Citacao.aspx">Citação</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</header>

     <!-- Botões de locais -->
      <div class="map-buttons">
        <button>Biblioteca</button>
        <button>Refeitório</button>
        <button>Lab. informática</button>
        <button>Quadra</button>
        <button>Auditório</button>
        <button>Prédio Principal</button>
        <button>Bloco C</button>
        <button>Entrada</button>
      </div>

      <!-- Toggle -->
      <div class="toggle">
        <span>Ocultar Local</span>
        <input type="checkbox" id="switch">
        <label for="switch"></label>
        <span>Mostrar Local</span>
      </div>

      <!-- Área central -->
      <div class="map-area">
        <p>Selecione um local para começar!</p>
      </div>

      <!-- Resultado -->
      <div class="result-grid">
        <div class="card">LOCAL</div>
        <div class="card">DESCRIÇÃO</div>
        <div class="card">ESPAÇO</div>
      </div>

    <main>

    </main>

    <footer>

        <section>
            <div class="b-example-divider"></div>

            <div class="container">
                <footer class="row row-cols-1 row-cols-sm-2 row-cols-md-5 py-5 my-5 border-top">
                    <div class="col mb-3">
                        <a href="/" class="d-flex align-items-center mb-3 link-body-emphasis text-decoration-none"
                            aria-label="Bootstrap">
                            <img class="logo-footer" src="img/Identidade_Visual-removebg-preview.png" alt="IFdle">
                        </a>
                        <p class="text-body-secondary ano-footer">&copy; 2025</p>
                    </div>

                    <div class="col mb-3">

                    </div>

                    <div class="col mb-3">
                        <h5>Integrantes</h5>
                        <ul class="nav flex-column">
                            <li class="nav-item mb-2"><p>Davi Gomes de Oliveira</p></li>
                            <li class="nav-item mb-2"><p>Isa Nunes Rangel</p></li>
                            <li class="nav-item mb-2"><p>Higor Henrique Correa Lopes</p></li>
                            <li class="nav-item mb-2"><p>Jordan Luiz Siqueira Mendes</p>
                            <li class="nav-item mb-2"><p>Leonam Dezidério Pinheiro</p></li>
                            <li class="nav-item mb-2"><p>Maria Luiza Toniato Lopes</p></li>
                            <li class="nav-item mb-2"><p>Rhuan Emanuel Andrade Ferreira</p>

                        </ul>
                    </div>

                    <div class="col mb-3">
                        <h5>Disciplina</h5>
                        <ul class="nav flex-column">
                            <li class="nav-item mb-2"><p>Projeto integrador</p></li>
                            
                        </ul>
                    </div>

                    <div class="col mb-3">
                        <h5>Professor</h5>
                        <ul class="nav flex-column">
                            
                            <li class="nav-item mb-2"><p>Dr. Carlos Alexandre Siqueira da Silva</p>
                            
                        </ul>
                    </div>
                </footer>
            </div>

        </section>
    </footer>







    <script src="js/bootstrap.bundle.js"></script>
</body>

</html>