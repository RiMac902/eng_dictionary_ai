# English Dictionary AI

A modern English dictionary application built with Flutter that combines AI-powered definitions with Notion integration for personal word collections.

## Features

- AI-powered word definitions and examples
- Notion integration for word storage and management
- Clean Architecture implementation
- Native iOS-style UI with Cupertino design
- Favorites and personal collections

## Architecture

The project follows Clean Architecture principles with the following structure:

```
lib/
├── core/           # Core functionality and utilities
│   ├── constants/  # App-wide constants
│   ├── error/      # Error handling
│   ├── network/    # Network utilities
│   └── utils/      # Helper functions
├── data/           # Data layer
│   ├── datasources/# Data sources (local & remote)
│   ├── models/     # Data models
│   └── repositories/# Repository implementations
├── domain/         # Business logic layer
│   ├── entities/   # Business objects
│   ├── repositories/# Repository interfaces
│   └── usecases/   # Use cases
└── presentation/   # UI layer
    ├── bloc/       # State management
    ├── pages/      # Screen implementations
    └── widgets/    # Reusable widgets
```

## Tech Stack

- **Flutter** - UI framework
- **Cupertino** - iOS-style UI components
- **BLoC** - State management
- **Freezed** - Code generation for data classes
- **Dio** - HTTP client
- **Go Router** - Navigation
- **GetIt & Injectable** - Dependency injection
- **Notion API** - Word storage
- **OpenAI API** - AI-powered definitions

## Getting Started

1. Clone the repository
```bash
git clone https://github.com/yourusername/eng_dictionary_ai.git
```

2. Install dependencies
```bash
flutter pub get
```

3. Generate code
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Set up environment variables
Create a `.env` file in the root directory with:
```
NOTION_API_KEY=your_notion_api_key
OPENAI_API_KEY=your_openai_api_key
```

5. Run the app
```bash
flutter run
```

## Development

- Follow the [Flutter style guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful commit messages following conventional commits
- Write tests for new features
- Update documentation when adding new features

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Feat(feature): add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
