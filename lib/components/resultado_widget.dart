import 'package:flutter/material.dart';

class ResultadoWidget extends StatelessWidget implements PreferredSizeWidget {
  final int qtdBombas;
  final bool venceu;
  final Function onReiniciar;
  final Function onChangeQTDMinas;

  ResultadoWidget({
    @required this.qtdBombas,
    @required this.venceu,
    @required this.onReiniciar,
    @required this.onChangeQTDMinas,
  });

  Color _getCor() {
    if (venceu == null) {
      return Colors.yellow;
    } else if (venceu) {
      return Colors.green[300];
    } else {
      return Colors.red[300];
    }
  }

  IconData _getIcon() {
    if (venceu == null) {
      return Icons.sentiment_satisfied;
    } else if (venceu) {
      return Icons.sentiment_very_satisfied;
    } else {
      return Icons.sentiment_very_dissatisfied;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      child: SafeArea(
        child: Container(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              DropdownButton<int>(
                value: qtdBombas,
                icon: Icon(Icons.arrow_downward),
                onChanged: onChangeQTDMinas,
                items: <int>[3, 5, 10, 15, 20].map<DropdownMenuItem<int>>(
                  (e) {
                    return DropdownMenuItem(
                      value: e,
                      child: Text(e.toString()),
                    );
                  },
                ).toList(),
              ),
              CircleAvatar(
                backgroundColor: _getCor(),
                child: IconButton(
                  padding: EdgeInsets.all(0),
                  icon: Icon(
                    _getIcon(),
                    color: Colors.black,
                    size: 35,
                  ),
                  onPressed: onReiniciar,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(120);
}
