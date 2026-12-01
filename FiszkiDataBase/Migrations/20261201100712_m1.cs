using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace FiszkiDataBase.Migrations
{
    /// <inheritdoc />
    public partial class m1 : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "NextFiche",
                columns: table => new
                {
                    IdFiche = table.Column<int>(type: "int", nullable: true),
                    IdTeachSet = table.Column<int>(type: "int", nullable: true),
                    TypeAnswer = table.Column<int>(type: "int", nullable: true),
                    LimitTimeSek = table.Column<int>(type: "int", nullable: true)
                },
                constraints: table =>
                {
                });
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "NextFiche");
        }
    }
}
