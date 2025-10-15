import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:components_lib/components_lib.dart';

class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: [
        WidgetbookCategory(
          name: 'Components',
          children: [
            // FBButton
            WidgetbookComponent(
              name: 'FBButton',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) {
                    final texto = context.knobs.string(label: 'Texto', initialValue: 'Continuar');
                    final isLoading = context.knobs.boolean(label: 'Loading', initialValue: false);
                    final borderRadius = context.knobs.double.slider(label: 'Border Radius', initialValue: 10, max: 50);
                    final fontSize = context.knobs.double.slider(label: 'Font Size', initialValue: 16, max: 30);
                    final textColor = context.knobs.color(label: 'Text Color', initialValue: Colors.white);
                    final paddingH = context.knobs.double.slider(label: 'Padding Horizontal', initialValue: 24, max: 50);
                    final paddingV = context.knobs.double.slider(label: 'Padding Vertical', initialValue: 14, max: 50);
                    final bgPrimary = context.knobs.color(label: 'Background Primary', initialValue: Colors.red);
                    final bgSecondary = context.knobs.color(label: 'Background Secondary', initialValue: Colors.red);

                    return Center(
                      child: FBButton(
                        texto: texto,
                        isLoading: isLoading,
                        borderRadius: borderRadius,
                        fontSize: fontSize,
                        textColor: textColor,
                        backgroundColorPrimary: bgPrimary,
                        backgroundColorSecundary: bgSecondary,
                        padding: EdgeInsets.symmetric(horizontal: paddingH, vertical: paddingV),
                        onPressed: () {},
                      ),
                    );
                  },
                ),
                WidgetbookUseCase(
                  name: 'Vermelho',
                  builder: (context) {
                    final texto = context.knobs.string(label: 'Texto', initialValue: 'Excluir');
                    final isLoading = context.knobs.boolean(label: 'Loading', initialValue: false);
                    final borderRadius = context.knobs.double.slider(label: 'Border Radius', initialValue: 10, max: 50);
                    final fontSize = context.knobs.double.slider(label: 'Font Size', initialValue: 16, max: 30);
                    final textColor = context.knobs.color(label: 'Text Color', initialValue: Colors.white);
                    final paddingH = context.knobs.double.slider(label: 'Padding Horizontal', initialValue: 24, max: 50);
                    final paddingV = context.knobs.double.slider(label: 'Padding Vertical', initialValue: 14, max: 50);

                    return Center(
                      child: FBButton.botaoVermelho(
                        texto: texto,
                        isLoading: isLoading,
                        borderRadius: borderRadius,
                        fontSize: fontSize,
                        textColor: textColor,
                        padding: EdgeInsets.symmetric(horizontal: paddingH, vertical: paddingV),
                        onPressed: () {},
                      ),
                    );
                  },
                ),
                WidgetbookUseCase(
                  name: 'Cinza Escuro',
                  builder: (context) {
                    final texto = context.knobs.string(label: 'Texto', initialValue: 'Continuar');
                    final isLoading = context.knobs.boolean(label: 'Loading', initialValue: false);
                    final borderRadius = context.knobs.double.slider(label: 'Border Radius', initialValue: 10, max: 50);
                    final fontSize = context.knobs.double.slider(label: 'Font Size', initialValue: 16, max: 30);
                    final textColor = context.knobs.color(label: 'Text Color', initialValue: Colors.white);
                    final paddingH = context.knobs.double.slider(label: 'Padding Horizontal', initialValue: 24, max: 50);
                    final paddingV = context.knobs.double.slider(label: 'Padding Vertical', initialValue: 14, max: 50);

                    return Center(
                      child: FBButton.botaoCinzaEscuro(
                        texto: texto,
                        isLoading: isLoading,
                        borderRadius: borderRadius,
                        fontSize: fontSize,
                        textColor: textColor,
                        padding: EdgeInsets.symmetric(horizontal: paddingH, vertical: paddingV),
                        onPressed: () {},
                      ),
                    );
                  },
                ),
              ],
            ),

            // FBTextButton
            WidgetbookComponent(
              name: 'FBTextButton',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) {
                    final texto = context.knobs.string(label: 'Texto', initialValue: 'Texto do Botão');
                    final textColor = context.knobs.color(label: 'Text Color', initialValue: Colors.black);
                    final fontSize = context.knobs.double.slider(label: 'Font Size', initialValue: 16, max: 30);
                    final paddingH = context.knobs.double.slider(label: 'Padding Horizontal', initialValue: 16, max: 50);
                    final paddingV = context.knobs.double.slider(label: 'Padding Vertical', initialValue: 12, max: 50);
                    final hasIcon = context.knobs.boolean(label: 'Com Ícone', initialValue: false);

                    return Center(
                      child: FBTextButton(
                        texto: texto,
                        textColor: textColor,
                        fontSize: fontSize,
                        icon: hasIcon ? Icons.home : null,
                        padding: EdgeInsets.symmetric(horizontal: paddingH, vertical: paddingV),
                        onPressed: () {},
                      ),
                    );
                  },
                ),
              ],
            ),

            // FBTextField
            WidgetbookComponent(
              name: 'FBTextField',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) {
                    final hintText = context.knobs.string(label: 'Hint Text', initialValue: 'Digite aqui...');
                    final bordaVisivel = context.knobs.boolean(label: 'Borda Visível', initialValue: true);
                    final obscureText = context.knobs.boolean(label: 'Texto Oculto', initialValue: false);
                    final readOnly = context.knobs.boolean(label: 'Somente Leitura', initialValue: false);
                    final leftIconEnabled = context.knobs.boolean(label: 'Ícone Esquerda', initialValue: false);
                    final rightIconEnabled = context.knobs.boolean(label: 'Ícone Direita', initialValue: false);

                    final controller = TextEditingController();

                    return Center(
                      child: SizedBox(
                        width: 320,
                        child: FBTextField(
                          controller: controller,
                          hintText: hintText,
                          bordaVisivel: bordaVisivel,
                          iconeEsqueda: leftIconEnabled ? Icons.person : null,
                          iconeDireita: rightIconEnabled ? Icons.visibility : null,
                          obscureText: obscureText,
                          readOnly: readOnly,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            // Shimmer
            WidgetbookComponent(
              name: 'Shimmer',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) {
                    final isLoading = context.knobs.boolean(label: 'Loading', initialValue: true);
                    final durationMs = context.knobs.double.slider(label: 'Duration (ms)', initialValue: 2000, min: 500, max: 5000);
                    final contentIsCard = context.knobs.boolean(label: 'Modo Card', initialValue: true);

                    final Widget content = contentIsCard
                        ? Container(
                            width: 200,
                            height: 120,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(12),
                            ),
                          )
                        : Container(
                            width: 120,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(8),
                            ),
                          );

                    return Center(
                      child: Shimmer(
                        isLoading: isLoading,
                        duration: Duration(milliseconds: durationMs.round()),
                        child: content,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
