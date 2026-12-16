import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/suplaer/suplaer_bloc.dart';
import '../../routes/router.dart';

class SuplaerPage extends StatefulWidget {
  const SuplaerPage({super.key});

  @override
  State<SuplaerPage> createState() => _SuplaerPageState();
}

class _SuplaerPageState extends State<SuplaerPage> {
  @override
  void initState() {
    super.initState();
    context.read<SuplaerBloc>().add(SuplaerEventLoadList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Suplaer')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(Routes.suplaerAdd),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<SuplaerBloc, SuplaerState>(
        buildWhen: (_, s) => s is! SuplaerStateSaved,
        builder: (context, state) {
          if (state is SuplaerStateLoadedList) {
            if (state.list.isEmpty) return const Center(child: Text('Belum ada data'));
            return ListView.builder(
              itemCount: state.list.length,
              itemBuilder: (context, i) {
                final item = state.list[i];
                return ListTile(
                  title: Text(item.namaSuplaer ?? ''),
                  subtitle: Text('${item.code} • ${item.noHp ?? '-'}'),
                    onTap: () => context.pushNamed(
                      Routes.suplaerDetail,
                      pathParameters: {'id': '${item.id}'},
                      extra: item,
                    ),
                );
              },
            );
          }
          if (state is SuplaerStateError) {
            return Center(
              child: TextButton(
                onPressed: () => context.read<SuplaerBloc>().add(SuplaerEventLoadList()),
                child: Text('${state.message}\nKetuk untuk coba lagi', textAlign: TextAlign.center),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
