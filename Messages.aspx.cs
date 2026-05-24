using FriendbookProject.DataLayer;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FriendbookProject
{
    public partial class Messages : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Vérifier si l'utilisateur est connecté
            if (Session["UserID"] == null)
            {
                Response.Redirect("Connexion.aspx");
                return;
            }

            if (!IsPostBack)
            {
                ChargerDestinataires();
                ChargerMessages();

                // Si un destinataire est passé en paramètre (depuis la recherche)
                if (Request.QueryString["dest"] != null)
                {
                    string destID = Request.QueryString["dest"];
                    if (ddlDestinataire.Items.FindByValue(destID) != null)
                    {
                        ddlDestinataire.SelectedValue = destID;
                    }
                }
            }
        }

        /// <summary>
        /// Charge la liste des destinataires possibles (tous les autres membres)
        /// </summary>
        private void ChargerDestinataires()
        {
            try
            {
                int membreID = Convert.ToInt32(Session["UserID"]);
                MembresData membresData = new MembresData();

                // Rechercher tous les membres sauf l'utilisateur connecté
                DataTable membres = membresData.RechercherMembres("Tous", "Tous", "Tous", membreID);

                // Remplir la liste déroulante
                ddlDestinataire.Items.Clear();
                ddlDestinataire.Items.Add(new System.Web.UI.WebControls.ListItem("-- Sélectionnez un membre --", ""));

                foreach (DataRow row in membres.Rows)
                {
                    string id = row["ID"].ToString();
                    string nom = row["NomUtilisateur"].ToString();
                    ddlDestinataire.Items.Add(new System.Web.UI.WebControls.ListItem(nom, id));
                }
            }
            catch (Exception ex)
            {
                AfficherMessage("Erreur lors du chargement des membres: " + ex.Message, false);
            }
        }

        /// <summary>
        /// Charge tous les messages (reçus et envoyés)
        /// </summary>
        private void ChargerMessages()
        {
            try
            {
                int membreID = Convert.ToInt32(Session["UserID"]);
                MembresData membresData = new MembresData();

                // Messages reçus
                DataTable messagesRecus = membresData.ObtenirMessagesRecus(membreID);
                if (messagesRecus.Rows.Count > 0)
                {
                    rptMessagesRecus.DataSource = messagesRecus;
                    rptMessagesRecus.DataBind();
                    rptMessagesRecus.Visible = true;
                    pnlNoRecus.Visible = false;
                    lblNombreRecus.Text = messagesRecus.Rows.Count.ToString();

                    // Marquer tous les messages comme lus
                    foreach (DataRow row in messagesRecus.Rows)
                    {
                        if (!(bool)row["EstLu"])
                        {
                            int messageID = Convert.ToInt32(row["ID"]);
                            membresData.MarquerCommeLu(messageID);
                        }
                    }
                }
                else
                {
                    rptMessagesRecus.Visible = false;
                    pnlNoRecus.Visible = true;
                    lblNombreRecus.Text = "0";
                }

                // Messages envoyés
                DataTable messagesEnvoyes = membresData.ObtenirMessagesEnvoyes(membreID);
                if (messagesEnvoyes.Rows.Count > 0)
                {
                    rptMessagesEnvoyes.DataSource = messagesEnvoyes;
                    rptMessagesEnvoyes.DataBind();
                    rptMessagesEnvoyes.Visible = true;
                    pnlNoEnvoyes.Visible = false;
                    lblNombreEnvoyes.Text = messagesEnvoyes.Rows.Count.ToString();
                }
                else
                {
                    rptMessagesEnvoyes.Visible = false;
                    pnlNoEnvoyes.Visible = true;
                    lblNombreEnvoyes.Text = "0";
                }
            }
            catch (Exception ex)
            {
                AfficherMessage("Erreur lors du chargement des messages: " + ex.Message, false);
            }
        }

        /// <summary>
        /// Événement déclenché lors du clic sur le bouton Envoyer
        /// </summary>
        protected void btnEnvoyer_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                int expediteurID = Convert.ToInt32(Session["UserID"]);
                int destinataireID = Convert.ToInt32(ddlDestinataire.SelectedValue);
                string contenu = txtMessage.Text.Trim();

                // Vérifier que l'utilisateur ne s'envoie pas un message à lui-même
                if (expediteurID == destinataireID)
                {
                    AfficherMessage("Vous ne pouvez pas vous envoyer un message à vous-même.", false);
                    return;
                }

                MembresData membresData = new MembresData();
                bool succes = membresData.EnvoyerMessage(expediteurID, destinataireID, contenu);

                if (succes)
                {
                    AfficherMessage("Message envoyé avec succès !", true);

                    // Vider le formulaire
                    txtMessage.Text = string.Empty;
                    ddlDestinataire.SelectedIndex = 0;

                    // Recharger les messages
                    ChargerMessages();
                }
                else
                {
                    AfficherMessage("Erreur lors de l'envoi du message. Veuillez réessayer.", false);
                }
            }
            catch (Exception ex)
            {
                AfficherMessage("Erreur: " + ex.Message, false);
            }
        }

        /// <summary>
        /// Affiche un message de succès ou d'erreur
        /// </summary>
        private void AfficherMessage(string message, bool estSucces)
        {
            pnlMessageStatus.Visible = true;
            pnlMessageStatus.CssClass = estSucces ? "message message-success" : "message message-error";
            pnlMessageStatus.Controls.Clear();
            pnlMessageStatus.Controls.Add(new LiteralControl(message));
        }

        /// <summary>
        /// Bouton Déconnexion
        /// </summary>
        protected void btnDeconnexion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Default.aspx");
        }
    }
}