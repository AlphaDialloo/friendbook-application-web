<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="FriendbookProject.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Friendbook - Site de Rencontres Sociales</title>
    <link href="CSS/style.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
        <header class="header">
            <div class="header-content">
                <div class="logo">💜 Friendbook</div>
                <nav>
                    <ul class="nav-menu">
                        <li><a href="Default.aspx">Accueil</a></li>
                        <li><a href="Inscription.aspx">Inscription</a></li>
                        <li><a href="Connexion.aspx">Connexion</a></li>
                    </ul>
                </nav>
            </div>
        </header>

        <!-- CONTENU PRINCIPAL -->
        <div class="container">
            <div class="hero-section">
                <h1>Bienvenue sur Friendbook</h1>
                <p>Le site de rencontres où les célibataires se connectent !</p>
                <p>Trouvez l'amour, l'amitié ou simplement de nouveaux intérêts communs.</p>
                
                <div class="btn-group">
                    <a href="Inscription.aspx" class="btn btn-primary">Créer un compte</a>
                    <a href="Connexion.aspx" class="btn btn-secondary">Se connecter</a>
                </div>

                <div style="margin-top: 60px;">
                    <h2 style="color: #764ba2; margin-bottom: 20px;">Pourquoi Friendbook ?</h2>
                    <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 30px; margin-top: 30px;">
                        <div style="padding: 20px;">
                            <div style="font-size: 48px; margin-bottom: 10px;">❤️</div>
                            <h3 style="color: #667eea;">Trouvez l'amour</h3>
                            <p style="color: #666;">Rencontrez des personnes qui partagent vos valeurs</p>
                        </div>
                        <div style="padding: 20px;">
                            <div style="font-size: 48px; margin-bottom: 10px;">👥</div>
                            <h3 style="color: #667eea;">Créez des amitiés</h3>
                            <p style="color: #666;">Élargissez votre cercle social</p>
                        </div>
                        <div style="padding: 20px;">
                            <div style="font-size: 48px; margin-bottom: 10px;">🎯</div>
                            <h3 style="color: #667eea;">Intérêts communs</h3>
                            <p style="color: #666;">Connectez-vous selon vos passions</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- FOOTER -->
        <footer class="footer">
            <p>&copy; 2024 Friendbook - Tous droits réservés | Projet Étudiant</p>
        </footer>
    </form>
</body>
</html>