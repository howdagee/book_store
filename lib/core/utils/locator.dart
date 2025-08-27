final ModuleLocator locator = ModuleLocator.instance;

/// Represents a dependency module in the service locator.
///
/// Each `Module` encapsulates the logic for creating and managing an instance
/// of a specific type `T`. It controls whether the instance is a singleton,
/// and whether its creation is lazy or eager.
///
/// Example:
/// ```dart
/// final List<Module<Object>> modules = [
///   // A lazily-loaded singleton service.
///   Module<MyService>(
///     builder: () => MyService(),
///     lazy: true,
///   ),
///   // A non-singleton ViewModel, created new each time it's requested.
///   Module<MyViewModel>(
///     builder: () => MyViewModel(),
///     lazy: true,
///     isSingleton: false,
///   ),
/// ];
///
/// locator.registerMany(modules);
///
/// // Later, retrieve an instance:
/// final myService = locator<MyService>();
/// ```
class Module<T> {
  /// Creates a new module definition.
  ///
  /// [builder] is a function that returns a new instance of type `T`.
  ///
  /// [lazy] determines if the instance should be created when registered
  /// (`false`) or on the first request (`true`).
  ///
  /// [isSingleton] determines if the same instance should be returned on every
  /// request (`true`) or if a new instance should be created each time
  /// (`false`). Defaults to `true`.
  Module({
    required this.builder,
    required this.lazy,
    this.isSingleton = true,
  });

  /// The function responsible for creating an instance of `T`.
  final T Function() builder;

  /// If `true`, the instance is created only when it's first requested.
  /// If `false`, it's created immediately upon registration.
  final bool lazy;

  /// If `true`, the same instance is returned for every `getInstance()` call.
  /// If `false`, a new instance is created for every call.
  final bool isSingleton;

  /// The [Type] of the object this module provides.
  Type get type => T;

  T? _instance;

  void _createInstance() {
    if (isSingleton) {
      _instance ??= builder();
      return;
    } else {
      // For non-singleton, always create a new instance
      _instance = builder();
    }
  }

  T getInstance() {
    _createInstance();
    return _instance!;
  }
}

class ModuleLocator {
  ModuleLocator._();
  static final ModuleLocator instance = ModuleLocator._();
  final Map<Type, Module<Object>> _modules = {};

  void registerMany<T>(List<Module<Object>> modules) {
    for (final module in modules) {
      final type = module.type;
      if (_modules.containsKey(type)) {
        throw ModuleAlreadyRegisteredException(type);
      }
      _modules[type] = module;

      // Create the instance immediately if it's not lazy
      if (!module.lazy) {
        module._createInstance();
      }
    }
  }

  T call<T>() {
    final module = _modules[T];
    if (module == null) {
      throw ModuleNotFoundException(T);
    }
    // getInstance will now correctly return the cached instance for non-lazy
    // or create/return the cached instance for lazy.
    return (module as Module<T>).getInstance();
  }

  void reset() {
    // Clear instances when resetting
    for (final module in _modules.values) {
      module._instance = null;
    }
    _modules.clear();
  }
}

class ModuleNotFoundException implements Exception {
  ModuleNotFoundException(this.type);
  final Type type;
}

class ModuleAlreadyRegisteredException implements Exception {
  ModuleAlreadyRegisteredException(this.type);
  final Type type;
}
