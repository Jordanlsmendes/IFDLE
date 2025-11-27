using System;
using System.Collections.Generic;
using System.Linq;
namespace IFDLE_Project
{
    internal class CitacaoDAO
    {
        internal static Citacao SortearCitacaoDoDia()
        {
            Citacao citacao = null;

            try
            {
                using (var ctx = new DBIfdleEntities())
                {
                    var total = ctx.Citacoes.Count();
                    if (total == 0) return null;

                    // Sorteia com base na data
                    int dia = DateTime.Now.DayOfYear;
                    int index = dia % total;

                    citacao = ctx.Citacoes
                        .Include("Docente")
                        .OrderBy(c => c.IdCitacao)
                        .Skip(index)
                        .FirstOrDefault();
                }
            }
            catch (Exception ex)
            {
                // Tratar log se quiser
            }

            return citacao;
        }
    }
}