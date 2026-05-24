<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Messages.aspx.cs" Inherits="FriendbookProject.Messages" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Messages - Friendbook</title>
    <link href="CSS/style.css" rel="stylesheet" />
    <style>
        .messages-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .messages-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .messages-section {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .send-message-section {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .message-card {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 15px;
            border-left: 4px solid #667eea;
        }
        
        .message-card.unread {
            background: linear-gradient(135deg, #ffeaa7 0%, #fdcb6e 100%);
            border-left: 4px solid #e17055;
            font-weight: bold;
        }
        
        .message-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }
        
        .message-from {
            color: #667eea;
            font-weight: bold;
            font-size: 16px;
        }
        
        .message-date {
            color: #999;
            font-size: 12px;
        }
        
        .message-content {
            color: #333;
            margin-top: 10px;
            line-height: 1.6;
        }
        
        .no-messages {
            text-align: center;
            padding: 40px;
            color: #999;
        }
        
        .tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .tab-btn {
            flex: 1;
            padding: 15px;
            background: #f5f7fa;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s;
        }
        
        .tab-btn.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        @media (max-width: 968px) {
            .messages-grid {
                grid-template-columns: 1fr;
            }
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
                        <li><a href="Messages.aspx">Messages</a></li>
                        <li><asp:LinkButton ID="btnDeconnexion" runat="server" OnClick="btnDeconnexion_Click" 
                                            style="color: #dc3545; font-weight: bold;">Déconnexion</asp:LinkButton></li>
                    </ul>
                </nav>
            </div>
        </header>

        <!-- CONTENU PRINCIPAL -->
        <div class="messages-container">
            <!-- Section Envoyer un message -->
            <div class="send-message-section">
                <h2 style="color: #667eea; margin-bottom: 25px;">✉️ Envoyer un nouveau message</h2>
                
                <asp:Panel ID="pnlMessageStatus" runat="server" Visible="false"></asp:Panel>
                
                <div class="form-group">
                    <label for="ddlDestinataire">Destinataire *</label>
                    <asp:DropDownList ID="ddlDestinataire" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Sélectionnez un membre --</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvDestinataire" runat="server"
                                                ControlToValidate="ddlDestinataire"
                                                InitialValue=""
                                                ErrorMessage="Veuillez sélectionner un destinataire"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label for="txtMessage">Message *</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" 
                                 Rows="5" CssClass="form-control" 
                                 placeholder="Écrivez votre message ici..."></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                                                ControlToValidate="txtMessage"
                                                ErrorMessage="Le message ne peut pas être vide"
                                                CssClass="validator" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <asp:Button ID="btnEnvoyer" runat="server" Text="📤 Envoyer le message" 
                            CssClass="btn-submit" OnClick="btnEnvoyer_Click" />
            </div>

            <!-- Grille Messages -->
            <div class="messages-grid">
                <!-- Messages reçus -->
                <div class="messages-section">
                    <h3 style="color: #667eea; margin-bottom: 20px;">
                        📥 Messages reçus (<asp:Label ID="lblNombreRecus" runat="server" Text="0"></asp:Label>)
                    </h3>
                    
                    <asp:Panel ID="pnlNoRecus" runat="server" Visible="false" CssClass="no-messages">
                        <div style="font-size: 48px; margin-bottom: 10px;">📭</div>
                        <p>Aucun message reçu</p>
                    </asp:Panel>

                    <asp:Repeater ID="rptMessagesRecus" runat="server">
                        <ItemTemplate>
                            <div class='message-card <%# (bool)Eval("EstLu") ? "" : "unread" %>'>
                                <div class="message-header">
                                    <span class="message-from">
                                        De: <%# Eval("ExpediteurNom") %>
                                        <%# (bool)Eval("EstLu") ? "" : " 🔴 Nouveau" %>
                                    </span>
                                    <span class="message-date">
                                        <%# Convert.ToDateTime(Eval("DateEnvoi")).ToString("dd/MM/yyyy HH:mm") %>
                                    </span>
                                </div>
                                <div class="message-content">
                                    <%# Eval("Contenu") %>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Messages envoyés -->
                <div class="messages-section">
                    <h3 style="color: #667eea; margin-bottom: 20px;">
                        📤 Messages envoyés (<asp:Label ID="lblNombreEnvoyes" runat="server" Text="0"></asp:Label>)
                    </h3>
                    
                    <asp:Panel ID="pnlNoEnvoyes" runat="server" Visible="false" CssClass="no-messages">
                        <div style="font-size: 48px; margin-bottom: 10px;">📪</div>
                        <p>Aucun message envoyé</p>
                    </asp:Panel>

                    <asp:Repeater ID="rptMessagesEnvoyes" runat="server">
                        <ItemTemplate>
                            <div class="message-card">
                                <div class="message-header">
                                    <span class="message-from">
                                        À: <%# Eval("DestinataireNom") %>
                                    </span>
                                    <span class="message-date">
                                        <%# Convert.ToDateTime(Eval("DateEnvoi")).ToString("dd/MM/yyyy HH:mm") %>
                                    </span>
                                </div>
                                <div class="message-content">
                                    <%# Eval("Contenu") %>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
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