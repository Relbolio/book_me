import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum Sector {
  hotellerie('hotellerie'),
  restauration('restauration'),
  medical('medical'),
  beaute('beaute'),
  sport('sport'),
  formation('formation'),
  conseil('conseil'),
  servicesDomicile('services_domicile'),
  tourisme('tourisme');

  const Sector(this.value);
  final String value;
}
