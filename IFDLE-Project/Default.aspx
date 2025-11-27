<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="IFDLE_Project.Default" %>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>IFdle</title>
    <link rel="stylesheet" href="css/bootstrap.css">
    <link rel="stylesheet" href="css/style.css">

</head>

<body>
    <header>
        <nav class="navbar navbar-expand-lg">
            <div class="container-fluid">
                <a class="navbar-brand" id="navbar" href="#">
                    <img src="img/IFdle-removebg-preview.png" alt="Imagem" class="nav-logo">
                </a>
            </div>
        </nav>
    </header>

    <main>
        <section>
            <div class="col-lg-2 col-m-4 my-5 mx-auto">
                <div class="d-grid gap-5 ">
                    <a class="btn btn-success rounded-pill px-3 botao-jogos" href="Docente.aspx" >DOCENTE</a>
                    <a class="btn btn-success rounded-pill px-3 botao-jogos" href="Local.aspx">LOCAL</a>
                    <a class="btn btn-success rounded-pill px-3 botao-jogos" href="Disciplina.aspx">DISCIPLINA</a>
                    <a class="btn btn-success rounded-pill px-3 botao-jogos" href="Citacao.aspx">CITAÇÃO</a>
                </div>
            </div>
        </section>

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