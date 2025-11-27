<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Docente.aspx.cs" Inherits="IFDLE_Project.Docente1" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>IFDLE - Docente</title>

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

        /* Painel principal */
        .painel {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            border: 3px solid #006837;
            padding: 35px;
            width: 60%;
            max-width: 900px;
            margin: 40px auto;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.25);
        }

        .painel h2 {
            font-size: 2rem;
            margin-bottom: 25px;
            font-weight: bold;
            color: #006837;
        }

        /* Caixa de texto */
        .input {
            padding: 10px;
            border-radius: 12px;
            border: 2px solid #006837;
            width: 280px;
            font-size: 1rem;
        }

        /* Botão enviar */
        #btnEnviar {
            background: #006837;
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 12px;
            margin-left: 10px;
            cursor: pointer;
            transition: 0.2s;
            font-weight: bold;
        }

        #btnEnviar:hover {
            background: #004d26;
        }

/* GRID dos resultados */
        .resultado-container {
            margin-top: 30px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 15px;
            justify-content: center;
        }

        /* ESTILO BASE DAS BOXES */
        .box {
            padding: 18px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: bold;
            text-align: center;
            color: white;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            border: 2px solid rgba(0,0,0,0.15);
            transition: transform .15s;
        }

        /* Animação ao aparecer */
        .box:hover {
            transform: scale(1.04);
        }

        /* CORES IGUAIS AO VALDLE */
        .verde {
            background: #2ecc71;
        }

        .amarelo {
            background: #f1c40f;
        }

        .vermelho {
            background: #e74c3c;
        }

        /* Seta */
        .seta {
            font-size: 1.4rem;
            margin-left: 5px;
        }
        /* Cada caixa de informação */
        .caixa-info {
            background: #ffffff;
            border-left: 6px solid #0a8a44;
            border-radius: 10px;
            padding: 18px 22px;
            margin: 12px auto;
            width: 80%;
            max-width: 700px;
            font-size: 1.2rem;
            color: #004d26;
            text-align: left;
            box-shadow: 0px 3px 8px rgba(0, 0, 0, 0.15);
        }

        /* Autocomplete */
        .ui-autocomplete {
            max-height: 200px;
            overflow-y: auto;
            overflow-x: hidden;
            border-radius: 10px;
            background: white;
            border: 1px solid #ccc;
        }
        .ui-menu-item-wrapper:hover {
            background: #e9ffe9 !important;
            color: #006837 !important;
        }
    </style>
</head>

<body>

    <form id="form1" runat="server">

        <!-- NAVBAR -->
        <header>
            <nav class="navbar navbar-expand-lg">
                <div class="container-fluid">
                    <a class="navbar-brand" href="Default.aspx">
                        <img src="img/IFdle-removebg-preview.png" alt="" class="logo-jogos">
                    </a>

                    <div class="collapse navbar-collapse" id="navbarNav">
                        <ul class="navbar-nav">
                            <li class="nav-item"><a class="nav-link nav-aba" href="Default.aspx">Menu</a></li>
                            <li class="nav-item"><a class="nav-link nav-aba" href="Disciplina.aspx">Disciplina</a></li>
                            <li class="nav-item"><a class="nav-link nav-aba" href="Local.aspx">Local</a></li>
                            <li class="nav-item"><a class="nav-link link-ativo" href="Docente.aspx">Docente</a></li>
                            <li class="nav-item"><a class="nav-link nav-aba" href="Citacao.aspx">Citação</a></li>
                        </ul>
                    </div>
                </div>
            </nav>
        </header>

        <!-- PAINEL -->
        <div class="painel">
            <h2>ADIVINHE O DOCENTE</h2>

            <asp:TextBox ID="txtResposta" runat="server" CssClass="input"></asp:TextBox>
            <asp:Button ID="btnEnviar" runat="server" Text="Enviar" OnClick="btnEnviar_Click" />

            <div class="resultado-container" id="areaResultados" runat="server"></div>
        </div>

        <!-- FOOTER ORIGINAL -->
        <footer>
            <section>
                <div class="container1">
                    <footer class="row row-cols-1 row-cols-sm-2 row-cols-md-5 py-5 my-5 border-top">
                        <div class="col mb-3">
                            <img class="logo-footer" src="img/Identidade_Visual-removebg-preview.png" alt="IFdle">
                            <p class="text-body-secondary ano-footer">&copy; 2025</p>
                        </div>

                        <div class="col mb-3"></div>

                        <div class="col mb-3">
                            <h5>Integrantes</h5>
                            <ul class="nav flex-column">
                                <li><p>Davi Gomes de Oliveira</p></li>
                                <li><p>Isa Nunes Rangel</p></li>
                                <li><p>Higor Henrique Correa Lopes</p></li>
                                <li><p>Jordan Luiz Siqueira Mendes</p></li>
                                <li><p>Leonam Dezidério Pinheiro</p></li>
                                <li><p>Maria Luiza Toniato Lopes</p></li>
                                <li><p>Rhuan Emanuel Andrade Ferreira</p></li>
                            </ul>
                        </div>

                        <div class="col mb-3">
                            <h5>Disciplina</h5>
                            <p>Projeto Integrador</p>
                        </div>

                        <div class="col mb-3">
                            <h5>Professor</h5>
                            <p>Dr. Carlos Alexandre Siqueira da Silva</p>
                        </div>
                    </footer>
                </div>
            </section>
        </footer>

    </form>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css"/>

    <script>
        $(function () {
            $("#<%= txtResposta.ClientID %>").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        url: "Docente.aspx/GetDocentes",
                        data: JSON.stringify({ prefixText: request.term }),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        }
                    });
                },
                minLength: 1
            });
        });
    </script>

</body>
</html>