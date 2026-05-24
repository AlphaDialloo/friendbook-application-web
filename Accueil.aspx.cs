using FriendbookProject.DataLayer;
using System;
using System.Data;
using System.Web.UI;

namespace FriendbookProject
{
    public partial class Accueil : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Connexion.aspx");
                return;
            }

            if (!IsPostBack)
            {
                ChargerDonneesMembre();
            }
        }

        private void ChargerDonneesMembre()
        {
            try
            {
                int membreID = Convert.ToInt32(Session["UserID"]);
                MembresData membresData = new MembresData();

                DataRow membre = membresData.ObtenirMembreParID(membreID);

                if (membre != null)
                {
                    lblNomUtilisateur.Text = membre["NomUtilisateur"].ToString();
                    lblDateInscription.Text = Convert.ToDateTime(membre["DateInscription"]).ToString("dd/MM/yyyy");
                    lblSexe.Text = membre["Sexe"].ToString();
                    lblAge.Text = membre["CategorieAge"].ToString();

                    lblEthnie.Text = string.IsNullOrEmpty(membre["GroupeEthnique"].ToString())
                                     ? "Non spécifié"
                                     : membre["GroupeEthnique"].ToString();

                    lblRaison.Text = membre["Raison"].ToString();

                    ChargerStatistiques(membreID, membresData);
                }
                else
                {  
                    Session.Clear();
                    Response.Redirect("Connexion.aspx");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Erreur: " + ex.Message + "');</script>");
            }
        }

        private void ChargerStatistiques(int membreID, MembresData membresData)
        {
            DataTable messagesRecus = membresData.ObtenirMessagesRecus(membreID);
            lblNombreMessagesRecus.Text = messagesRecus.Rows.Count.ToString();

            DataTable messagesEnvoyes = membresData.ObtenirMessagesEnvoyes(membreID);
            lblNombreMessagesEnvoyes.Text = messagesEnvoyes.Rows.Count.ToString();

            int messagesNonLus = membresData.CompterMessagesNonLus(membreID);
            lblNombreMessagesNonLus.Visible = (messagesNonLus > 0);
            lblNombreMessagesNonLus.Text = messagesNonLus.ToString();

            // 👉 À remplacer une fois la méthode ajoutée
            lblNombreMembres.Text = "∞";
        }

        protected void btnDeconnexion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Default.aspx");
        }

        protected void btnVoirProfil_Click(object sender, EventArgs e)
        {
            Response.Write("<script>alert('Votre profil est affiché sur cette page. Une page dédiée sera créée ultérieurement.');</script>");
        }
    }
}
