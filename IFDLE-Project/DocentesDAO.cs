using System;
using System.Linq;

namespace IFDLE_Project
{
    internal class DocentesDAO
    {
        internal static Docente SortearDocenteDoDia()
        {
            using (var ctx = new DBIfdleEntities())
            {
                var docentes = ctx.Docentes.Include("Disciplina").OrderBy(d => d.IdDocente).ToList();

                if (docentes.Count == 0)
                    return null;

                // A semente é a data do dia (ex: 20251107 vira 20251107)
                int seed = int.Parse(DateTime.Now.ToString("yyyyMMdd"));
                Random rand = new Random(seed);

                int indexSorteado = rand.Next(docentes.Count);
                return docentes[indexSorteado];
            }
        }
    }
}