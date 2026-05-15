class BlocTemplates {

  static String getCamelCase(String input) {
    final words = input.split('_');
    return words
        .map(
          (word) => word.isEmpty
              ? ''
              : word[0].toUpperCase() + word.substring(1).toLowerCase(),
        )
        .join('');
  }

  final String fileName;
  late String blocName;

  BlocTemplates(this.fileName) {
    blocName = getCamelCase(fileName);
  }

  static String getBloc(String fileName, String blocName) {
    return """ 
import 'package:bloc/bloc.dart';
import '${fileName}_event.dart';
import '${fileName}_state.dart';

class ${blocName}Bloc extends Bloc<${blocName}Event, ${blocName}State> {
  
  final String fileName;
  final String blocName;

  ${blocName}Bloc(this.fileName) : super(${blocName}Initial());
  
  @override
  Stream<${blocName}State> mapEventToState(${blocName}Event event) async* {
  // Event handling logic...
  }
}
""";
  }

  static String getEvent(String blocName) {
    return """
import 'package:equatable/equatable.dart';

abstract class ${blocName}Event extends Equatable {
  const ${blocName}Event();

  @override
  List<Object?> get props => [];
}

class ${blocName}EventExample extends ${blocName}Event {
  // Event properties and methods...
}
""";
  }

  static String getState(String blocName) {
    return """
import 'package:equatable/equatable.dart';

abstract class ${blocName}State extends Equatable {
const ${blocName}State();

  @override
  List<Object?> get props => [];
}

class ${blocName}Initial extends ${blocName}State {
// Initial state...
}
class ${blocName}Error extends ${blocName}State {
  final String error;

  const ${blocName}Error({required this.error});

  @override
  List<Object> get props => [error];
}
""";
  }
}
