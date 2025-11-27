<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Disciplina.aspx.cs" Inherits="IFDLE_Project.Disciplina1" %>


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

        .container {
            background: rgba(255, 255, 255, 0.95);
            border: 3px solid #006837;
            border-radius: 15px;
            padding: 35px;
            text-align: center;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
            width: 350px;
        }

            .container h2 {
                font-size: 1.4rem;
                margin-bottom: 15px;
                color: #006837;
                font-weight: bold;
            }

        .emoji-display {
            background: #e5f2e8;
            border-radius: 10px;
            padding: 20px;
            margin: 15px 0;
            border: 2px dashed #006837;
            font-size: 2rem;
            letter-spacing: 10px;
        }

        .hint {
            font-size: 0.9rem;
            color: #444;
        }

        .search-box {
            margin-top: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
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

        .suggestions-list {
            list-style: none;
            padding: 0;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            max-width: 250px;
            background: white;
            position: absolute;
            z-index: 1000;
        }

            .suggestions-list li {
                padding: 5px 10px;
                cursor: pointer;
            }

                .suggestions-list li:hover {
                    background-color: #f0f0f0;
                }

        .modal {
            display: none;
            position: fixed;
            z-index: 9999;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.6);
        }

        .modal-content {
            background-color: #fff;
            margin: 10% auto;
            padding: 20px;
            border-radius: 12px;
            width: 80%;
            max-width: 400px;
            text-align: center;
            box-shadow: 0 0 20px rgba(0,0,0,0.3);
        }

        .close {
            float: right;
            font-size: 22px;
            cursor: pointer;
        }

        .share-btn {
            background-color: #00a651;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 20px;
            cursor: pointer;
        }

            .share-btn:hover {
                background-color: #008c45;
            }
        .resultado-diario {
            margin-top: 15px;
            text-align: center;
            font-size: 18px;
        }
    </style>

</head>

<body>
    <header>
        <nav class="navbar navbar-expand-lg">
            <div class="container-fluid">
                <a class="navbar-brand" href="Default.aspx">
                    <img src="img/IFdle-removebg-preview.png" alt="" class="logo-jogos">
                </a>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav">
                        <li class="nav-item">
                            <a class="nav-link nav-aba" href="Default.aspx">Menu</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link link-ativo">Disciplina</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link nav-aba" href="Local.aspx">Local</a>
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


    <main>
        <form runat="server">
            <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true" />
            <div class="container">
                <h2>Que disciplina estes emojis descrevem?</h2>
                <div class="emoji-display">
                    <asp:ListView ID="lvDisciplinas" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("DicaEmoji") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:ListView>
                </div>

                <div class="search-box">
                    <asp:TextBox ID="txtResposta" runat="server" placeholder="Buscar disciplina..." />
                    <asp:Button ID="btnOK" runat="server" Text="OK" OnClick="btnOK_Click" />
                </div>
                <div class="resultado-diario">
                    <asp:Label ID="lblResultado" runat="server" Text="" CssClass="resultado"></asp:Label>
                </div>
                <ul id="suggestions" class="suggestions-list"></ul>

            </div>
    </main>

    <footer>

        <section>
            <div class="b-example-divider"></div>

            <div class="container1">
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
                            <li class="nav-item mb-2">
                                <p>Davi Gomes de Oliveira</p>
                            </li>
                            <li class="nav-item mb-2">
                                <p>Isa Nunes Rangel</p>
                            </li>
                            <li class="nav-item mb-2">
                                <p>Higor Henrique Correa Lopes</p>
                            </li>
                            <li class="nav-item mb-2">
                                <p>Jordan Luiz Siqueira Mendes</p>
                                <li class="nav-item mb-2">
                                    <p>Leonam Dezidério Pinheiro</p>
                                </li>
                            <li class="nav-item mb-2">
                                <p>Maria Luiza Toniato Lopes</p>
                            </li>
                            <li class="nav-item mb-2">
                                <p>Rhuan Emanuel Andrade Ferreira</p>

                        </ul>
                    </div>

                    <div class="col mb-3">
                        <h5>Disciplina</h5>
                        <ul class="nav flex-column">
                            <li class="nav-item mb-2">
                                <p>Projeto integrador</p>
                            </li>

                        </ul>
                    </div>

                    <div class="col mb-3">
                        <h5>Professor</h5>
                        <ul class="nav flex-column">

                            <li class="nav-item mb-2">
                                <p>Dr. Carlos Alexandre Siqueira da Silva</p>

                        </ul>
                    </div>
                </footer>
            </div>

        </section>
        </form>
    </footer>






    <script src="js/bootstrap.bundle.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const input = document.getElementById("<%= txtResposta.ClientID %>");
            const list = document.getElementById("suggestions");

            input.addEventListener("input", function () {
                const termo = input.value.trim();

                if (termo.length < 1) {
                    list.innerHTML = "";
                    return;
                }

                // Chamada ao método C#
                PageMethods.BuscarDisciplinas(termo, function (result) {
                    list.innerHTML = "";

                    result.forEach(nome => {
                        const item = document.createElement("li");
                        item.textContent = nome;
                        item.onclick = function () {
                            input.value = nome;
                            list.innerHTML = "";
                        };
                        list.appendChild(item);
                    });
                });
            });
        });

    </script>
</body >

</html >
