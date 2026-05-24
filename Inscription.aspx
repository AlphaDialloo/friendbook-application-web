<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Inscription.aspx.cs" Inherits="FriendbookProject.Inscription" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Inscription - Friendbook</title>
    <link href="CSS/style.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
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

        <div class="container">
            <div class="form-container">
                <h2>Créer un compte</h2>
                
                <asp:Panel ID="pnlMessage" runat="server" Visible="false"></asp:Panel>

                <div class="form-group">
                    <label for="txtNomUtilisateur">Nom d'utilisateur *</label>
                    <asp:TextBox ID="txtNomUtilisateur" runat="server" CssClass="form-control" 
                                 placeholder="Choisissez un nom d'utilisateur"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNom" runat="server" 
                                                ControlToValidate="txtNomUtilisateur"
                                                ErrorMessage="Le nom d'utilisateur est obligatoire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revNom" runat="server"
                                                    ControlToValidate="txtNomUtilisateur"
                                                    ValidationExpression="^[a-zA-Z0-9_]{3,20}$"
                                                    ErrorMessage="3-20 caractères, lettres, chiffres et _ seulement"
                                                    CssClass="validator" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <label for="txtMotDePasse">Mot de passe *</label>
                    <asp:TextBox ID="txtMotDePasse" runat="server" TextMode="Password" 
                                 CssClass="form-control" placeholder="Mot de passe sécurisé"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMotDePasse" runat="server"
                                                ControlToValidate="txtMotDePasse"
                                                ErrorMessage="Le mot de passe est obligatoire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revMotDePasse" runat="server"
                                                    ControlToValidate="txtMotDePasse"
                                                    ValidationExpression="^.{6,}$"
                                                    ErrorMessage="Au moins 6 caractères"
                                                    CssClass="validator" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <label for="txtConfirmMotDePasse">Confirmer le mot de passe *</label>
                    <asp:TextBox ID="txtConfirmMotDePasse" runat="server" TextMode="Password" 
                                 CssClass="form-control" placeholder="Retapez votre mot de passe"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvConfirm" runat="server"
                                                ControlToValidate="txtConfirmMotDePasse"
                                                ErrorMessage="La confirmation est obligatoire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvMotDePasse" runat="server"
                                          ControlToValidate="txtConfirmMotDePasse"
                                          ControlToCompare="txtMotDePasse"
                                          ErrorMessage="Les mots de passe ne correspondent pas"
                                          CssClass="validator" Display="Dynamic"></asp:CompareValidator>
                </div>

                <div class="form-group">
                    <label for="ddlSexe">Sexe *</label>
                    <asp:DropDownList ID="ddlSexe" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Sélectionnez --</asp:ListItem>
                        <asp:ListItem Value="Homme">Homme</asp:ListItem>
                        <asp:ListItem Value="Femme">Femme</asp:ListItem>
                        <asp:ListItem Value="Autre">Autre</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvSexe" runat="server"
                                                ControlToValidate="ddlSexe"
                                                InitialValue=""
                                                ErrorMessage="Le sexe est obligatoire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label for="ddlCategorieAge">Catégorie d'âge *</label>
                    <asp:DropDownList ID="ddlCategorieAge" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Sélectionnez --</asp:ListItem>
                        <asp:ListItem Value="18-25">18-25 ans</asp:ListItem>
                        <asp:ListItem Value="26-35">26-35 ans</asp:ListItem>
                        <asp:ListItem Value="36-45">36-45 ans</asp:ListItem>
                        <asp:ListItem Value="46-55">46-55 ans</asp:ListItem>
                        <asp:ListItem Value="56+">56 ans et plus</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvAge" runat="server"
                                                ControlToValidate="ddlCategorieAge"
                                                InitialValue=""
                                                ErrorMessage="La catégorie d'âge est obligatoire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label for="ddlGroupeEthnique">Groupe ethnique (optionnel)</label>
                    <asp:DropDownList ID="ddlGroupeEthnique" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Non spécifié --</asp:ListItem>
                        <asp:ListItem Value="Africain">Africain</asp:ListItem>
                        <asp:ListItem Value="Asiatique">Asiatique</asp:ListItem>
                        <asp:ListItem Value="Caucasien">Caucasien</asp:ListItem>
                        <asp:ListItem Value="Hispanique">Hispanique</asp:ListItem>
                        <asp:ListItem Value="Moyen-Oriental">Moyen-Oriental</asp:ListItem>
                        <asp:ListItem Value="Mixte">Mixte</asp:ListItem>
                        <asp:ListItem Value="Autre">Autre</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label for="ddlRaison">Je recherche *</label>
                    <asp:DropDownList ID="ddlRaison" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Sélectionnez --</asp:ListItem>
                        <asp:ListItem Value="Amour">L'amour</asp:ListItem>
                        <asp:ListItem Value="Amitié">De l'amitié</asp:ListItem>
                        <asp:ListItem Value="Rencontre">Des rencontres</asp:ListItem>
                        <asp:ListItem Value="Activités">Des activités en commun</asp:ListItem>
                        <asp:ListItem Value="Autre">Autres intérêts</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvRaison" runat="server"
                                                ControlToValidate="ddlRaison"
                                                InitialValue=""
                                                ErrorMessage="La raison est obligatoire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <asp:Button ID="btnInscrire" runat="server" Text="S'inscrire" 
                            CssClass="btn-submit" OnClick="btnInscrire_Click" />

                <p style="text-align: center; margin-top: 20px; color: #666;">
                    Déjà inscrit ? <a href="Connexion.aspx" style="color: #667eea; text-decoration: none; font-weight: bold;">Connectez-vous ici</a>
                </p>
            </div>
        </div>

        <footer class="footer">
            <p>&copy; 2024 Friendbook - Tous droits réservés | Projet Étudiant</p>
        </footer>
    </form>
</body>
</html>