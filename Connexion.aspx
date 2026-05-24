<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Connexion.aspx.cs" Inherits="FriendbookProject.Connexion" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Connexion - Friendbook</title>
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
            <div class="form-container">
                <h2>Se connecter</h2>
                
                <!-- Message de succès/erreur -->
                <asp:Panel ID="pnlMessage" runat="server" Visible="false"></asp:Panel>

                <!-- Nom d'utilisateur -->
                <div class="form-group">
                    <label for="txtNomUtilisateur">Nom d'utilisateur</label>
                    <asp:TextBox ID="txtNomUtilisateur" runat="server" CssClass="form-control" 
                                 placeholder="Entrez votre nom d'utilisateur"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNom" runat="server" 
                                                ControlToValidate="txtNomUtilisateur"
                                                ErrorMessage="Le nom d'utilisateur est obligatoire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- Mot de passe -->
                <div class="form-group">
                    <label for="txtMotDePasse">Mot de passe</label>
                    <asp:TextBox ID="txtMotDePasse" runat="server" TextMode="Password" 
                                 CssClass="form-control" placeholder="Entrez votre mot de passe"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMotDePasse" runat="server"
                                                ControlToValidate="txtMotDePasse"
                                                ErrorMessage="Le mot de passe est obligatoire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- Bouton Connexion -->
                <asp:Button ID="btnConnecter" runat="server" Text="Se connecter" 
                            CssClass="btn-submit" OnClick="btnConnecter_Click" />

                <p style="text-align: center; margin-top: 20px; color: #666;">
                    Pas encore inscrit ? <a href="Inscription.aspx" style="color: #667eea; text-decoration: none; font-weight: bold;">Créez un compte ici</a>
                </p>
            </div>
        </div>

        <!-- FOOTER -->
        <footer class="footer">
            <p>&copy; 2024 Friendbook - Tous droits réservés | Projet Étudiant</p>
        </footer>
    </form>
</body>
</html>