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
    public partial class Recherche : System.Web.UI.Page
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
                EffectuerRecherche();
            }
        }

        /// <summary>
        /// </summary>
        protected void btnRechercher_Click(object sender, EventArgs e)
        {
            EffectuerRecherche();
        }

        /// <summary>
        /// </summary>
        private void EffectuerRecherche()
        {
            try
            {
                int membreID = Convert.ToInt32(Session["UserID"]);
                MembresData membresData = new MembresData();

                string sexe = ddlSexe.SelectedValue;
                string categorieAge = ddlCategorieAge.SelectedValue;
                string raison = ddlRaison.SelectedValue;

                DataTable resultats = membresData.RechercherMembres(sexe, categorieAge, raison, membreID);

                if (resultats.Rows.Count > 0)
                {
                    rptResultats.DataSource = resultats;
                    rptResultats.DataBind();
                    rptResultats.Visible = true;
                    pnlNoResults.Visible = false;
                    lblNombreResultats.Text = resultats.Rows.Count.ToString();
                }
                else
                {
                    rptResultats.Visible = false;
                    pnlNoResults.Visible = true;
                    lblNombreResultats.Text = "0";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Erreur lors de la recherche: " + ex.Message + "');</script>");
            }
        }

        /// <summary>
        /// </summary>
        protected void rptResultats_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "EnvoyerMessage")
            {
                try
                {
                    int destinataireID = Convert.ToInt32(e.CommandArgument);

                    Session["DestinataireID"] = destinataireID;

                    Response.Redirect("Messages.aspx?dest=" + destinataireID);
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('Erreur: " + ex.Message + "');</script>");
                }
            }
        }

        /// <summary>
        /// </summary>
        protected void btnDeconnexion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Default.aspx");
        }
    }
}