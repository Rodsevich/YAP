/// An Optimized Flutter Development Environment package for providing the
/// tools for a clean project.
library;

export 'package:easy_print/easy_print.dart';
export 'package:flutter_bloc/flutter_bloc.dart'
    show
        BlocProvider,
        MultiBlocProvider,
        MultiRepositoryProvider,
        RepositoryProvider;

export 'src/bloc/base.dart';
export 'src/bloc/settings/bloc.dart';
export 'src/bloc/settings/repository.dart';
export 'src/bloc/theming/bloc.dart';
export 'src/bloc/theming/repository.dart';
export 'src/entity_base.entity.dart';
export 'src/flutter/component.dart';
export 'src/flutter/liquid_design.dart';
export 'src/flutter/material_app.dart';
export 'src/flutter/page.dart';
export 'src/flutter/run_app.dart';
export 'src/flutter/scaffold.dart';
export 'src/flutter/theming.dart';
export 'src/flutter/view.dart';
export 'src/logging/base.dart' show easyPrint;
export 'src/model_base.model.dart';
export 'src/net/repository.dart';
