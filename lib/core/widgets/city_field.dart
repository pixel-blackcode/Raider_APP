import 'package:flutter/material.dart';

import '../geo/drc_cities.dart';

/// Champ « Ville » avec suggestions des villes de la RDC pendant la saisie.
/// Une ville hors liste reste possible ; le serveur rattache les variantes
/// (« Kin » → « Kinshasa »).
class CityField extends StatefulWidget {
  const CityField({
    super.key,
    required this.controller,
    required this.decoration,
    this.fieldKey,
    this.validator,
    this.maxLength = 80,
  });

  final TextEditingController controller;
  final InputDecoration decoration;
  final Key? fieldKey;
  final FormFieldValidator<String>? validator;
  final int? maxLength;

  @override
  State<CityField> createState() => _CityFieldState();
}

class _CityFieldState extends State<CityField> {
  final _focus = FocusNode();

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<String>(
      textEditingController: widget.controller,
      focusNode: _focus,
      optionsBuilder: (value) {
        final text = value.text.trim();
        if (text.isEmpty) return const Iterable<String>.empty();
        final hits = citySuggestions(text);
        // Saisie déjà exacte : rien à proposer.
        if (hits.length == 1 && hits.first == text) {
          return const Iterable<String>.empty();
        }
        return hits.take(6);
      },
      fieldViewBuilder: (context, controller, focusNode, onSubmit) =>
          TextFormField(
            key: widget.fieldKey,
            controller: controller,
            focusNode: focusNode,
            maxLength: widget.maxLength,
            textCapitalization: TextCapitalization.words,
            decoration: widget.decoration,
            validator: widget.validator,
            onFieldSubmitted: (_) => onSubmit(),
          ),
      optionsViewBuilder: (context, onSelected, options) => Align(
        alignment: Alignment.topLeft,
        child: Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(14),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 260, maxWidth: 360),
            child: ListView(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              children: [
                for (final city in options)
                  ListTile(
                    key: Key('city-option-$city'),
                    leading: const Icon(Icons.place_outlined),
                    title: Text(city),
                    onTap: () => onSelected(city),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
