# todo_cubit

A new Flutter project.

## Firebase API key güvenliği

- `.env.firebase.example.json` dosyasını `.env.firebase.json` olarak kopyalayın.
- Kendi Firebase API key değerlerinizi `.env.firebase.json` içine yazın.
- Uygulamayı şu şekilde çalıştırın:

```bash
flutter run --dart-define-from-file=.env.firebase.json
```

Not: `.env.firebase.json` `.gitignore` içinde olduğu için Git'e eklenmez.
