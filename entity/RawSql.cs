using FiszkiDataBase;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading.Tasks;
using static Microsoft.EntityFrameworkCore.DbLoggerCategory;

namespace entity
{
    public class RawSql
    {
        public static void Main(string[] args)
        {
            RawSql r = new RawSql();
            Console.WriteLine("program started");
            r.UseSql();
            Console.WriteLine("program sie skonczyl");
            Console.ReadLine();
        }
        /*
        public static void Main(string[] args)
        {
            RawSql r = new RawSql();
            Console.WriteLine("program started");
            r.UseSqlDataBase();
            Console.WriteLine("program sie skonczyl");
            Console.ReadLine();
        }*/

        public void UseSql()
        {
            Foryoutube2Context foryoutube = new Foryoutube2Context();
            var z = foryoutube.TeachSetsFiches.ToList();
            var blogNames = foryoutube.NextFiche.FromSqlRaw("NextFicheToTeach 10").ToList().First();// property are very inportnet, need add entity 
                                                                                                    // now unity chex index
                                                                                                    //you can do things after inject
            /*SELECT
            FROM Customers
            WHERE City = @p0
            */
            Console.WriteLine($"IdTeachSet {blogNames.IdTeachSet} idfich {blogNames.IdFiche}");


        }
        public void UseSqlDataBase()
        {//SqlQueryRaw<int>("SELECT COUNT(*) AS Value FROM sqlite_master WHERE type = 'table' AND name = 'Blogs'")
            var formattableString = FormattableStringFactory.Create("NextFicheToTeach 10");

            Foryoutube2Context foryoutube = new Foryoutube2Context();
            var z = foryoutube.TeachSetsFiches.ToList();
            var blogNames = foryoutube.Database.SqlQuery<NextFiche>(formattableString).ToList().First();// property are very inportnet
            Console.WriteLine($"IdTeachSet {blogNames.IdTeachSet} idfich {blogNames.IdFiche}");

        }
    }
}
