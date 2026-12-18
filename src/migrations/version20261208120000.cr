class Vox::Migrations::Version20261208120000 < AORM::Migrations::AbstractMigration
  def description : String
    "Add media metadata"
  end

  def up : Nil
    self.add_sql <<-SQL
    CREATE TABLE IF NOT EXISTS `medias` (
      `id` INTEGER PRIMARY KEY AUTOINCREMENT,
      `entity_id` INTEGER NOT NULL,
      `entity_name` VARCHAR(255) NOT NULL,
      `file_name` VARCHAR(255) NOT NULL
    );
    SQL

    self.add_sql <<-SQL
    CREATE INDEX IF NOT EXISTS `idx_medias_entity` ON `medias` (`entity_id`, `entity_name`);
    SQL
  end

  def down : Nil
    self.add_sql "DROP TABLE IF EXISTS `medias`;"
  end
end
