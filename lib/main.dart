import 'package:eng_dictionary_ai/presentation/pages/root_page.dart';
import 'package:eng_dictionary_ai/injection.dart';
import 'package:eng_dictionary_ai/presentation/bloc/dictionary/dictionary_bloc.dart';
import 'package:eng_dictionary_ai/presentation/bloc/review/review_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DictionaryBloc>(create: (_) => getIt<DictionaryBloc>()),
        BlocProvider<ReviewBloc>(create: (_) => getIt<ReviewBloc>()),
      ],
      child: const CupertinoApp(
        title: 'English Dictionary',
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(
          primaryColor: CupertinoColors.black,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: CupertinoColors.transparent,
        ),
        home: RootPage(),
      ),
    );
  }
}

