using System;
using System.Web.UI;
using FriendbookProject.DataLayer;

namespace FriendbookProject
{
    public partial class Inscription : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Si l'utilisateur est déjà connecté, redirection vers l'accueil
            if (Session["UserID"] != null)
            {
                Response.Redirect("Default.aspx");
            }
        }

        /// <summary>
        /// Événement déclenché lors du clic sur le bouton S'inscrire
        /// </summary>
        protected void btnInscrire_Click(object sender, EventArgs e)
        {
            // Vérifier que la page est valide
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                // Récupérer les valeurs du formulaire
                string nomUtilisateur = txtNomUtilisateur.Text.Trim();
                string motDePasse = txtMotDePasse.Text;
                string sexe = ddlSexe.SelectedValue;
                string categorieAge = ddlCategorieAge.SelectedValue;
                string groupeEthnique = ddlGroupeEthnique.SelectedValue;
                string raison = ddlRaison.SelectedValue;

                // Créer une instance de la couche données
                MembresData membresData = new MembresData();

                // Vérifier si le nom d'utilisateur existe déjà
                if (membresData.NomUtilisateurExiste(nomUtilisateur))
                {
                    AfficherMessage("Ce nom d'utilisateur existe déjà. Veuillez en choisir un autre.", false);
                    return;
                }

                // Inscrire le membre
                bool succes = membresData.InscrireMembre(nomUtilisateur, motDePasse, sexe,
                                                         categorieAge, groupeEthnique, raison);

                if (succes)
                {
                    AfficherMessage("Inscription réussie ! Vous pouvez maintenant vous connecter.", true);

                    // Vider les champs du formulaire
                    ViderFormulaire();

                    // Optionnel : Redirection automatique vers la page de connexion après 2 secondes
                    Response.AddHeader("REFRESH", "2;URL=Connexion.aspx");
                }
                else
                {
                    AfficherMessage("Une erreur s'est produite lors de l'inscription. Veuillez réessayer.", false);
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Erreur lors de l'inscription : " + ex.Message);
            }

        }

        /// <summary>
        /// Affiche un message de succès ou d'erreur
        /// </summary>
        private void AfficherMessage(string message, bool estSucces)
        {
            pnlMessage.Visible = true;
            pnlMessage.CssClass = estSucces ? "message message-success" : "message message-error";
            pnlMessage.Controls.Clear();
            pnlMessage.Controls.Add(new LiteralControl(message));
        }

        /// <summary>
        /// Vide tous les champs du formulaire
        /// </summary>
        private void ViderFormulaire()
        {
            txtNomUtilisateur.Text = string.Empty;
            txtMotDePasse.Text = string.Empty;
            txtConfirmMotDePasse.Text = string.Empty;
            ddlSexe.SelectedIndex = 0;
            ddlCategorieAge.SelectedIndex = 0;
            ddlGroupeEthnique.SelectedIndex = 0;
            ddlRaison.SelectedIndex = 0;
        }
    }
}