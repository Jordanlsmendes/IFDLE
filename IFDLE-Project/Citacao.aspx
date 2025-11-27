<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Citacao.aspx.cs" Inherits="IFDLE_Project.Citacao1" %>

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

    .quote-box {
      margin: 30px auto;
      max-width: 700px;
      background: rgba(255, 255, 255, 0.95);
      border-radius: 12px;
      padding: 20px;
      border: 2px solid #006837;
      box-shadow: 0px 4px 8px rgba(0,0,0,0.2);
    }

    .quote-box p {
      font-size: 1.3rem;
      font-weight: bold;
      color: #006837;
    }

    .tries {
      margin-top: 15px;
      font-size: 1rem;
      color: #444;
      font-weight: bold;
    }

    .search-box {
      margin: 25px auto;
      display: flex;
      justify-content: center;
      align-items: center;
      max-width: 400px;
      background: white;
      border-radius: 30px;
      padding: 5px;
      box-shadow: 0px 3px 8px rgba(0, 0, 0, 0.2);
    }

    .search-box input {
      flex: 1;
      border: none;
      outline: none;
      padding: 10px;
      border-radius: 30px 0 0 30px;
      font-size: 1rem;
    }

    .search-box button {
      background: #006837;
      border: none;
      padding: 10px 20px;
      border-radius: 0 30px 30px 0;
      color: white;
      font-weight: bold;
      cursor: pointer;
      transition: 0.2s;
    }

    .search-box button:hover {
      background: #004d26;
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
                            <a class="nav-link nav-aba" href="Local.aspx">Local</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link nav-aba" href="Docente.aspx">Docente</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link link-ativo">Citação</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Caixa da Citação -->
        <form runat="server">
              <div class="quote-box">
                    <asp:Label ID="lblCitacao" runat="server" CssClass="citacao-texto"></asp:Label>

                    <div class="search-box">
                        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
                        <asp:TextBox ID="txtResposta" runat="server" placeholder="Digite o nome do docente..."></asp:TextBox>
                        <ajaxToolkit:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtResposta" ServiceMethod="GetDocentes" MinimumPrefixLength="1" CompletionInterval="10" EnableCaching="true" CompletionSetCount="10" />
                        <asp:Button ID="btnVerificar" runat="server" Text="OK" OnClick="btnVerificar_Click" />
                    </div>

                    <asp:Label ID="lblResultado" runat="server" CssClass="resultado">Leia a citação e adivinhe qual docente disse isso!</asp:Label>     
              </div>
         </form> 
    </header>

    <main>

    </main>

    <footer>

        <section>
            <div class="b-example-divider menu"></div>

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