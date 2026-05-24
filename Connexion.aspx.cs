using System;
using System.Web.UI;
using FriendbookProject.DataLayer;

namespace FriendbookProject
{
    public partial class Connexion : System.Web.UI.Page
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
        /// Événement déclenché lors du clic sur le bouton Se connecter
        /// </summary>
        protected void btnConnecter_Click(object sender, EventArgs e)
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

                // Créer une instance de la couche données
                MembresData membresData = new MembresData();

                // Authentifier le membre
                int? membreID = membresData.AuthentifierMembre(nomUtilisateur, motDePasse);

                if (membreID.HasValue)
                {
                    // Connexion réussie
                    // Stocker l'ID du membre dans la session
                    Session["UserID"] = membreID.Value;
                    Session["UserName"] = nomUtilisateur;

                    // Afficher un message de succès
                    AfficherMessage("Connexion réussie ! Bienvenue " + nomUtilisateur + " !", true);

                    // Redirection vers la page d'accueil après 1 seconde
                    Response.AddHeader("REFRESH", "1;URL=Accueil.aspx");

                    // Note : Plus tard, on pourra rediriger vers une page de profil ou de recherche
                    // Response.Redirect("Profil.aspx");
                }
                else
                {
                    // Connexion échouée
                    AfficherMessage("Nom d'utilisateur ou mot de passe incorrect. Veuillez réessayer.", false);

                    // Vider le champ mot de passe par sécurité
                    txtMotDePasse.Text = string.Empty;
                }
            }
            catch (Exception ex)
            {
                AfficherMessage("Erreur technique : " + ex.Message, false);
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
    }
}