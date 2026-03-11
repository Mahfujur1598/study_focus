
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  static Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'study_focus.db');

    return await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
          CREATE TABLE study_sessions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            focus_minutes INTEGER,
            subject_name TEXT,
            date_time TEXT,
            is_completed INTEGER                    
          )                  
          ''');

          await db.execute('''
          CREATE TABLE exams (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            exam_date_time TEXT NOT NULL       
            ) 
          ''');

          await db.execute('''
          CREATE TABLE daily_goal_subjects (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT NOT NULL,
            subject_name TEXT NOT NULL,
            target_minutes INTEGER NOT NULL,
            completed_minutes INTEGER NOT NULL DEFAULT 0,                   
            is_completed INTEGER NOT NULL DEFAULT 0,
            UNIQUE(date, subject_name)
          )                  
          ''');
        },
    );
  }
}