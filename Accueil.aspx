<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Accueil.aspx.cs" Inherits="FriendbookProject.Accueil" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Accueil - Friendbook</title>
    <link href="CSS/style.css" rel="stylesheet" />
    <style>
        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .welcome-section {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.3);
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-number {
            font-size: 48px;
            font-weight: bold;
            margin: 10px 0;
        }
        
        .stat-label {
            font-size: 18px;
            opacity: 0.9;
        }
        
        .actions-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        
        .action-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .action-icon {
            font-size: 64px;
            margin-bottom: 20px;
        }
        
        .action-title {
            font-size: 24px;
            color: #667eea;
            margin-bottom: 15px;
        }
        
        .action-description {
            color: #666;
            margin-bottom: 20px;
        }
        
        .btn-action {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            font-weight: bold;
            transition: all 0.3s;
        }
        
        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .user-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .btn-logout {
            background: #dc3545;
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s;
        }
        
        .btn-logout:hover {
            background: #c82333;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
        <header class="header">
            <div class="header-content">
                <div class="logo">💜 Friendbook</div>
                <nav>
                    <ul class="nav-menu">
                        <li><a href="Accueil.aspx">Tableau de bord</a></li>
                        <li><a href="Recherche.aspx">Rechercher</a></li>
                        <li><a href="Messages.aspx">Messages 
                            <asp:Label ID="lblNombreMessagesNonLus" runat="server" 
                                       style="background: red; color: white; padding: 2px 8px; border-radius: 10px; font-size: 12px; margin-left: 5px;"></asp:Label>
                        </a></li>
                        <li><asp:LinkButton ID="btnDeconnexion" runat="server" OnClick="btnDeconnexion_Click" 
                                            style="color: #dc3545; font-weight: bold;">Déconnexion</asp:LinkButton></li>
                    </ul>
                </nav>
            </div>
        </header>

        <!-- CONTENU PRINCIPAL -->
        <div class="dashboard-container">
            <!-- Section Bienvenue -->
            <div class="welcome-section">
                <div class="user-info">
                    <div>
                        <h1>Bienvenue, <asp:Label ID="lblNomUtilisateur" runat="server" style="color: #667eea;"></asp:Label> ! 👋</h1>
                        <p style="color: #666; margin-top: 10px;">
                            Membre depuis le <asp:Label ID="lblDateInscription" runat="server"></asp:Label>
                        </p>
                    </div>
                </div>
                
                <!-- Statistiques -->
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-icon">📧</div>
                        <div class="stat-number"><asp:Label ID="lblNombreMessagesRecus" runat="server"></asp:Label></div>
                        <div class="stat-label">Messages reçus</div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon">📤</div>
                        <div class="stat-number"><asp:Label ID="lblNombreMessagesEnvoyes" runat="server"></asp:Label></div>
                        <div class="stat-label">Messages envoyés</div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon">👥</div>
                        <div class="stat-number"><asp:Label ID="lblNombreMembres" runat="server"></asp:Label></div>
                        <div class="stat-label">Membres inscrits</div>
                    </div>
                </div>
            </div>

            <!-- Actions rapides -->
            <div class="actions-section">
                <div class="action-card">
                    <div class="action-icon">🔍</div>
                    <h3 class="action-title">Rechercher des membres</h3>
                    <p class="action-description">
                        Trouvez des personnes qui correspondent à vos critères de recherche
                    </p>
                    <a href="Recherche.aspx" class="btn-action">Commencer la recherche</a>
                </div>
                
                <div class="action-card">
                    <div class="action-icon">💬</div>
                    <h3 class="action-title">Mes messages</h3>
                    <p class="action-description">
                        Consultez et répondez à vos messages
                    </p>
                    <a href="Messages.aspx" class="btn-action">Voir mes messages</a>
                </div>
                
                <div class="action-card">
                    <div class="action-icon">👤</div>
                    <h3 class="action-title">Mon profil</h3>
                    <p class="action-description">
                        Gérez vos informations personnelles
                    </p>
                    <asp:Button ID="btnVoirProfil" runat="server" Text="Voir mon profil" 
                                CssClass="btn-action" OnClick="btnVoirProfil_Click" style="border: none;" />
                </div>
            </div>

            <!-- Informations du profil -->
            <div class="welcome-section" style="margin-top: 30px;">
                <h2 style="color: #667eea; margin-bottom: 20px;">Vos informations</h2>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px;">
                    <div>
                        <strong>Sexe:</strong> <asp:Label ID="lblSexe" runat="server"></asp:Label>
                    </div>
                    <div>
                        <strong>Âge:</strong> <asp:Label ID="lblAge" runat="server"></asp:Label>
                    </div>
                    <div>
                        <strong>Groupe ethnique:</strong> <asp:Label ID="lblEthnie" runat="server"></asp:Label>
                    </div>
                    <div>
                        <strong>Je recherche:</strong> <asp:Label ID="lblRaison" runat="server"></asp:Label>
                    </div>
                </div>
            </div>
        </div>

        <!-- FOOTER -->
        <footer class="footer" style="margin-top: 60px;">
            <p>&copy; 2024 Friendbook - Tous droits réservés | Projet Étudiant</p>
        </footer>
    </form>
</body> 
</html>