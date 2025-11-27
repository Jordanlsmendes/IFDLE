using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace IFDLE_Project
{
    public partial class Disciplina1 : System.Web.UI.Page
    {
        private static Disciplina disciplinaDoDia;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Restaurar resultado salvo
                if (Session["ResultadoDisciplinaHTML"] != null)
                {
                    lblResultado.Text = Session["ResultadoDisciplinaHTML"].ToString();
                }

                // Restaurar palpite salvo (se houver)
                if (Session["PalpiteDisciplina"] != null)
                {
                    txtResposta.Text = Session["PalpiteDisciplina"].ToString();
                }

                // Se já acertou hoje → bloquear e garantir que o TextBox mostre a disciplina correta
                if (Session["AcertouDisciplina"] != null &&
                    ((DateTime)Session["AcertouDisciplina"]).Date == DateTime.Today)
                {
                    txtResposta.Enabled = false;
                    btnOK.Enabled = false;

                    if (Session["PalpiteCorretoDisciplina"] != null)
                        txtResposta.Text = Session["PalpiteCorretoDisciplina"].ToString();
                }

                // Carregar disciplina do dia
                disciplinaDoDia = DisciplinasDAO.SortearDisciplinaDoDia();
                AtualizarLvDisciplinas(new List<Disciplina> { disciplinaDoDia });
            }

        }

        private void AtualizarLvDisciplinas(object disciplinas)
        {
            lvDisciplinas.DataSource = disciplinas;
            lvDisciplinas.DataBind();
        }

        protected void btnOK_Click(object sender, EventArgs e)
        {
            string respostaUsuario = txtResposta.Text.Trim().ToLower();
            string nomeCorreto = disciplinaDoDia.NomeDisciplina.Trim().ToLower();

            if (respostaUsuario == nomeCorreto)
            {
                lblResultado.Text = "🎉 Você acertou a disciplina de hoje!";

                // manter salvo para recarregar
                Session["ResultadoDisciplinaHTML"] = lblResultado.Text;

                // garante que o TextBox mostre o nome correto (formato original)
                string nomeCorretoOriginal = disciplinaDoDia.NomeDisciplina;
                txtResposta.Text = nomeCorretoOriginal;

                // salvar na sessão para restaurar depois
                Session["PalpiteDisciplina"] = nomeCorretoOriginal;
                Session["PalpiteCorretoDisciplina"] = nomeCorretoOriginal;

                // bloquear até amanhã
                Session["AcertouDisciplina"] = DateTime.Today;
                txtResposta.Enabled = false;
                btnOK.Enabled = false;
            }
            else
            {
                lblResultado.Text = "❌ Errou! Tente novamente 😉";
                Session["ResultadoDisciplinaHTML"] = lblResultado.Text;
                Session["PalpiteDisciplina"] = txtResposta.Text;
            }

        }

        [System.Web.Services.WebMethod]
        public static List<string> BuscarDisciplinas(string termo)
        {
            using (var ctx = new DBIfdleEntities())
            {
                return ctx.Disciplinas
                          .Where(d => d.NomeDisciplina.Contains(termo))
                          .OrderBy(d => d.NomeDisciplina)
                          .Select(d => d.NomeDisciplina)
                          .ToList();
            }
        }

    }
}