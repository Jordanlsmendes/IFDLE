using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace IFDLE_Project
{

    public partial class Docente1 : System.Web.UI.Page
    {
        private int idDocenteDoDia;
        private static Docente docenteCorreto;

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
        protected void Page_Load(object sender, EventArgs e)
        {
            // restaurar HTML salvo
            if (Session["ResultadoDocenteHTML"] != null)
            {
                areaResultados.InnerHtml = Session["ResultadoDocenteHTML"].ToString();
            }

            // se já acertou hoje, bloquear
            if (Session["AcertouDocente"] != null &&
                (DateTime)Session["AcertouDocente"] == DateTime.Today)
            {
                txtResposta.Enabled = false;
                btnEnviar.Enabled = false;
            }
            else
            {
                // sorteia o docente normalmente
                docenteCorreto = DocentesDAO.SortearDocenteDoDia();
            }
        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            if (docenteCorreto == null)
            {
                DocentesDAO.SortearDocenteDoDia(); // garante que está carregado
            }

            string chute = txtResposta.Text.Trim().ToLower();
            if (string.IsNullOrEmpty(chute)) return;

            using (var ctx = new DBIfdleEntities())
            {
                var docenteChutado = ctx.Docentes
                    .Include("Disciplina")
                    .FirstOrDefault(d => d.NomeDocente.ToLower() == chute);

                if (docenteChutado == null)
                {
                    areaResultados.InnerHtml = "<p style='color:red;'>Docente não encontrado.</p>";
                    return;
                }

                ExibirComparacao(docenteChutado);
            }
        }

        private void ExibirComparacao(Docente chute)
        {
            string html = "";

            bool acertouTudo = true;

            html += BoxComparacao("Nome", chute.NomeDocente, docenteCorreto.NomeDocente, ref acertouTudo);
            html += BoxComparacao("Gênero", chute.Genero, docenteCorreto.Genero, ref acertouTudo);
            html += BoxCurso(chute.Curso, docenteCorreto.Curso, ref acertouTudo);
            html += BoxNumero("Idade", chute.Idade, docenteCorreto.Idade, ref acertouTudo);
            html += BoxComparacao("Disciplina", chute.Disciplina.NomeDisciplina, docenteCorreto.Disciplina.NomeDisciplina, ref acertouTudo);
            html += BoxNumero("Ano de Ingresso", chute.AnoIngresso, docenteCorreto.AnoIngresso, ref acertouTudo);

            // SE ACERTOU → bloquear o dia
            if (acertouTudo)
            {
                Session["AcertouDocente"] = DateTime.Today;

                html += "<div class='msg-sucesso'>🎉 Você acertou o docente de hoje! Volte amanhã.</div>";

                txtResposta.Enabled = false;
                btnEnviar.Enabled = false;
            }

            areaResultados.InnerHtml = html;
            // salvar resultado para restaurar depois
            Session["ResultadoDocenteHTML"] = html;

            // se acertou, salva o ID do docente correto
            if (acertouTudo)
            {
                Session["AcertouDocente"] = DateTime.Today;
            }
        }

        private string BoxNumero(string label, int chute, int correto, ref bool acertouTudo)
        {
            string cor = (chute == correto) ? "verde" : "vermelho";

            if (cor == "vermelho")
                acertouTudo = false;

            string seta = "";
            if (chute > correto) seta = " <span class='seta'>↓</span>";
            if (chute < correto) seta = " <span class='seta'>↑</span>";

            return $"<div class='box {cor}'>{label}: {chute}{seta}</div>";
        }

        private string BoxCurso(string chute, string correto, ref bool acertouTudo)
        {
            string cor;

            if (chute == correto)
                cor = "verde";
            else if (chute.Substring(0, 1) == correto.Substring(0, 1))
                cor = "amarelo";
            else
                cor = "vermelho";

            if (cor != "verde")
                acertouTudo = false;

            return $"<div class='box {cor}'>Curso: {chute}</div>";
        }

        private string BoxComparacao(string label, object chute, object correto, ref bool acertouTudo)
        {
            string cor = chute.Equals(correto) ? "verde" : "vermelho";

            if (cor == "vermelho")
                acertouTudo = false;

            return $"<div class='box {cor}'>{label}: {chute}</div>";
        }

    }

}
