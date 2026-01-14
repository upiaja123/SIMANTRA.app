import 'dart:io';
import 'package:postgres/postgres.dart';

// Connection string from user: postgresql://postgres:E-pusara170805@db.rxabztxqzlqqowdlovlv.supabase.co:5432/postgres

void main() async {
  stdout.writeln('🚀 Starting Database Migration...');

  const endpoint = 'db.rxabztxqzlqqowdlovlv.supabase.co';
  const databaseName = 'postgres';
  const username = 'postgres';
  const password = 'E-pusara170805';

  // Create the connection using Endpoint (new postgres 3.0+ API)
  final connection = await Connection.open(
    Endpoint(
      host: endpoint,
      database: databaseName,
      username: username,
      password: password,
      port: 5432,
    ),
    settings: const ConnectionSettings(
      sslMode: SslMode.require, // Supabase requires SSL
    ),
  );

  try {
    stdout.writeln('✅ Connected to Database!');

    // Read the SQL file
    final File schemaFile = File('database_schema.sql');
    if (!await schemaFile.exists()) {
      stdout.writeln(
          '❌ Error: database_schema.sql not found in current directory.');
      return;
    }

    final String sql = await schemaFile.readAsString();

    // Execute the SQL
    stdout.writeln('📦 Executing Schema...');
    // Split key statements if necessary, but simple execution is usually fine for DDL if not too large
    // The query method executes SQL.
    await connection.execute(sql);

    stdout.writeln('✅ Migration Successfully Completed!');
  } catch (e) {
    stdout.writeln('❌ Migration Failed: $e');
  } finally {
    await connection.close();
    stdout.writeln('🔌 Connection closed.');
  }
}
