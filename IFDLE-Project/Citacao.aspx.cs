using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace IFDLE_Project
{
    public partial class Citacao1 : System.Web.UI.Page
    {
        [System.Web.Services.WebMethod]
        [System.Web.Script.Services.ScriptMethod]
        public static List<string> GetDocentes(string prefixText)
        {
            using (var ctx = new DBIfdleEntities())
            {
                return ctx.Docentes
                    .Where(d => d.NomeDocente.StartsWith(prefixText))
                    .Select(d => d.NomeDocente)
                    .Take(10)
                    .ToList();
            }
        }

        private static Citacao citacaoDoDia;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Restaurar texto salvo
                if (Session["ResultadoCitacaoHTML"] != null)
                {
                    lblResultado.Text = Session["ResultadoCitacaoHTML"].ToString();
                }

                // restaurar palpite salvo (se existir)
                if (Session["PalpiteCitacao"] != null)
                {
                    txtResposta.Text = Session["PalpiteCitacao"].ToString();
                }

                // se já acertou hoje → bloquear e manter o palpite correto no campo
                if (Session["AcertouCitacao"] != null &&
                    ((DateTime)Session["AcertouCitacao"]).Date == DateTime.Today)
                {
                    txtResposta.Enabled = false;
                    btnVerificar.Enabled = false;

                    // garantir que o campo mostre a resposta correta (caso não esteja)
                    if (Session["PalpiteCorretoCitacao"] != null)
                        txtResposta.Text = Session["PalpiteCorretoCitacao"].ToString();
                }

                // Recuperar citação do dia
                citacaoDoDia = CitacaoDAO.SortearCitacaoDoDia();
                lblCitacao.Text = $"“{citacaoDoDia.TextoCitacao}”";
            }
        }


        protected void btnVerificar_Click(object sender, EventArgs e)
        {
            if (citacaoDoDia == null)
            {
                lblResultado.Text = "Nenhuma citação foi sorteada hoje.";
                return;
            }

            string resposta = txtResposta.Text.Trim().ToLower();
            string autorCorreto = citacaoDoDia.Docente.NomeDocente.ToLower();

            if (resposta == autorCorreto)
            {
                lblResultado.Text = "🎉 Acertou! Você conhece bem os mestres do IFES!";

                // Manter salvo
                Session["ResultadoCitacaoHTML"] = lblResultado.Text;

                // coloca o nome correto no TextBox (com capitalização original)
                string nomeCorretoOriginal = citacaoDoDia.Docente.NomeDocente;
                txtResposta.Text = nomeCorretoOriginal;


                // salvar palpite (para restaurar)
                Session["PalpiteCitacao"] = nomeCorretoOriginal;

                // marcar que foi acerto
                Session["AcertouCitacao"] = DateTime.Today;
                // opcional: salvar explícito que o palpite foi o correto
                Session["PalpiteCorretoCitacao"] = nomeCorretoOriginal;

                // bloquear inputs
                txtResposta.Enabled = false;
                btnVerificar.Enabled = false;
            }
            else
            {
                lblResultado.Text = "😅 Quase! Tente novamente.";
                // Salvar tentativa
                Session["ResultadoCitacaoHTML"] = lblResultado.Text;
            }
        }
    }
}