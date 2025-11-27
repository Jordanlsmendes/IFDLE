using System;
using System.Collections.Generic;
using System.Data.Entity.Migrations;
using System.Linq;

namespace IFDLE_Project
{
    internal class DisciplinasDAO
    {
        internal static Disciplina SortearDisciplinaDoDia()
        {
            using (var ctx = new DBIfdleEntities())
            {
                var disciplinas = ctx.Disciplinas.OrderBy(d => d.IdDisciplina).ToList();

                if (disciplinas.Count == 0)
                    return null;

                // A semente é a data do dia (ex: 20251107 vira 20251107)
                int seed = int.Parse(DateTime.Now.ToString("yyyyMMdd"));
                Random rand = new Random(seed);

                int indexSorteado = rand.Next(disciplinas.Count);
                return disciplinas[indexSorteado];
            }
        }
    }
}