<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Recherche.aspx.cs" Inherits="FriendbookProject.Recherche" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Recherche - Friendbook</title>
    <link href="CSS/style.css" rel="stylesheet" />
    <style>
        .search-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .search-form {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .filters-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .results-section {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .member-card {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: transform 0.3s;
        }
        
        .member-card:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .member-info {
            flex: 1;
        }
        
        .member-name {
            font-size: 24px;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 10px;
        }
        
        .member-details {
            color: #666;
            font-size: 14px;
        }
        
        .btn-message {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-message:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .no-results {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 18px;
        }
        
        .btn-search {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .btn-search:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header class="header">
            <div class="header-content">
                <div class="logo">💜 Friendbook</div>
                <nav>
                    <ul class="nav-menu">
                        <li><a href="Accueil.aspx">Tableau de bord</a></li>
                        <li><a href="Recherche.aspx">Rechercher</a></li>
                        <li><a href="Messages.aspx">Messages</a></li>
                        <li><asp:LinkButton ID="btnDeconnexion" runat="server" OnClick="btnDeconnexion_Click" 
                                            style="color: #dc3545; font-weight: bold;">Déconnexion</asp:LinkButton></li>
                    </ul>
                </nav>
            </div>
        </header>

        <div class="search-container">
            <div class="search-form">
                <h2 style="color: #667eea; margin-bottom: 25px;">🔍 Rechercher des membres</h2>
                
                <div class="filters-grid">
                    <!-- Sexe -->
                    <div class="form-group">
                        <label for="ddlSexe">Sexe</label>
                        <asp:DropDownList ID="ddlSexe" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Tous" Selected="True">Tous</asp:ListItem>
                            <asp:ListItem Value="Homme">Homme</asp:ListItem>
                            <asp:ListItem Value="Femme">Femme</asp:ListItem>
                            <asp:ListItem Value="Autre">Autre</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label for="ddlCategorieAge">Catégorie d'âge</label>
                        <asp:DropDownList ID="ddlCategorieAge" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Tous" Selected="True">Tous</asp:ListItem>
                            <asp:ListItem Value="18-25">18-25 ans</asp:ListItem>
                            <asp:ListItem Value="26-35">26-35 ans</asp:ListItem>
                            <asp:ListItem Value="36-45">36-45 ans</asp:ListItem>
                            <asp:ListItem Value="46-55">46-55 ans</asp:ListItem>
                            <asp:ListItem Value="56+">56 ans et plus</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label for="ddlRaison">Recherche</label>
                        <asp:DropDownList ID="ddlRaison" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Tous" Selected="True">Tous</asp:ListItem>
                            <asp:ListItem Value="Amour">L'amour</asp:ListItem>
                            <asp:ListItem Value="Amitié">De l'amitié</asp:ListItem>
                            <asp:ListItem Value="Rencontre">Des rencontres</asp:ListItem>
                            <asp:ListItem Value="Activités">Des activités en commun</asp:ListItem>
                            <asp:ListItem Value="Autre">Autres intérêts</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <asp:Button ID="btnRechercher" runat="server" Text="🔍 Rechercher" 
                            CssClass="btn-search" OnClick="btnRechercher_Click" />
            </div>

            <div class="results-section">
                <h2 style="color: #667eea; margin-bottom: 25px;">
                    Résultats (<asp:Label ID="lblNombreResultats" runat="server" Text="0"></asp:Label>)
                </h2>
                
                <asp:Panel ID="pnlNoResults" runat="server" Visible="false" CssClass="no-results">
                    <div style="font-size: 64px; margin-bottom: 20px;">😔</div>
                    <p>Aucun membre ne correspond à vos critères.</p>
                    <p>Essayez de modifier vos filtres de recherche.</p>
                </asp:Panel>

                <asp:Repeater ID="rptResultats" runat="server" OnItemCommand="rptResultats_ItemCommand">
                    <ItemTemplate>
                        <div class="member-card">
                            <div class="member-info">
                                <div class="member-name">
                                    👤 <%# Eval("NomUtilisateur") %>
                                </div>
                                <div class="member-details">
                                    <span style="margin-right: 15px;">👥 <%# Eval("Sexe") %></span>
                                    <span style="margin-right: 15px;">🎂 <%# Eval("CategorieAge") %></span>
                                    <span style="margin-right: 15px;">🌍 <%# Eval("GroupeEthnique") %></span>
                                    <span>💭 <%# Eval("Raison") %></span>
                                </div>
                            </div>
                            <div>
                                <asp:LinkButton ID="btnEnvoyerMessage" runat="server" 
                                                CssClass="btn-message"
                                                CommandName="EnvoyerMessage"
                                                CommandArgument='<%# Eval("ID") %>'
                                                Text="💬 Envoyer un message" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <footer class="footer" style="margin-top: 60px;">
            <p>&copy; 2024 Friendbook - Tous droits réservés | Projet Étudiant</p>
        </footer>
    </form>
</body>
</html>