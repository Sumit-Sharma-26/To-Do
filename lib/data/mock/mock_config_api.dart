const String mockConfigJson = '''
{
  "appName": "ToDo Tasks",
  "applicationId": "com.example.todo.tasks",
  "themeMode": "dark",
  "colors": {
    "primary": "#6C63FF",
    "secondary": "#FF6584",
    "background": "#0F1222"
  },
  "components": {
    "showAddButton": true,
    "showSearchBar": true,
    "showFilters": true
  },
  "filters": ["all", "active", "completed"],
  "dynamicButtons": [
    { "id": "btn_help", "label": "Help", "action": "show_help" },
    { "id": "btn_clear_done", "label": "Clear Done", "action": "clear_completed" }
  ]
}
''';