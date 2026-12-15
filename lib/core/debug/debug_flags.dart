import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'debug_flags.g.dart';

class DebugFlagsStore {
  bool failNextLoad = false;
  bool failNextSave = false;
  bool forceEmpty = false;

  void armFailNextLoad() => failNextLoad = true;

  void armFailNextSave() => failNextSave = true;

  void toggleForceEmpty() => forceEmpty = !forceEmpty;

  void setForceEmpty(bool value) => forceEmpty = value;

  bool consumeFailNextLoad() {
    if (!failNextLoad) return false;
    failNextLoad = false;
    return true;
  }

  bool consumeFailNextSave() {
    if (!failNextSave) return false;
    failNextSave = false;
    return true;
  }
}

@Riverpod(keepAlive: true)
DebugFlagsStore debugFlagsStore(Ref ref) => DebugFlagsStore();
