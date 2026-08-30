// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $PerfilesNegocioTable extends PerfilesNegocio
    with TableInfo<$PerfilesNegocioTable, PerfilNegocioRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PerfilesNegocioTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreNegocioMeta = const VerificationMeta(
    'nombreNegocio',
  );
  @override
  late final GeneratedColumn<String> nombreNegocio = GeneratedColumn<String>(
    'nombre_negocio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombreNegocio,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'perfiles_negocio';
  @override
  VerificationContext validateIntegrity(
    Insertable<PerfilNegocioRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nombre_negocio')) {
      context.handle(
        _nombreNegocioMeta,
        nombreNegocio.isAcceptableOrUnknown(
          data['nombre_negocio']!,
          _nombreNegocioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreNegocioMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PerfilNegocioRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PerfilNegocioRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nombreNegocio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_negocio'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $PerfilesNegocioTable createAlias(String alias) {
    return $PerfilesNegocioTable(attachedDatabase, alias);
  }
}

class PerfilNegocioRow extends DataClass
    implements Insertable<PerfilNegocioRow> {
  final String id;
  final String nombreNegocio;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const PerfilNegocioRow({
    required this.id,
    required this.nombreNegocio,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nombre_negocio'] = Variable<String>(nombreNegocio);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  PerfilesNegocioCompanion toCompanion(bool nullToAbsent) {
    return PerfilesNegocioCompanion(
      id: Value(id),
      nombreNegocio: Value(nombreNegocio),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory PerfilNegocioRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PerfilNegocioRow(
      id: serializer.fromJson<String>(json['id']),
      nombreNegocio: serializer.fromJson<String>(json['nombreNegocio']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nombreNegocio': serializer.toJson<String>(nombreNegocio),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  PerfilNegocioRow copyWith({
    String? id,
    String? nombreNegocio,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => PerfilNegocioRow(
    id: id ?? this.id,
    nombreNegocio: nombreNegocio ?? this.nombreNegocio,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  PerfilNegocioRow copyWithCompanion(PerfilesNegocioCompanion data) {
    return PerfilNegocioRow(
      id: data.id.present ? data.id.value : this.id,
      nombreNegocio: data.nombreNegocio.present
          ? data.nombreNegocio.value
          : this.nombreNegocio,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PerfilNegocioRow(')
          ..write('id: $id, ')
          ..write('nombreNegocio: $nombreNegocio, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombreNegocio, creadoEn, actualizadoEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PerfilNegocioRow &&
          other.id == this.id &&
          other.nombreNegocio == this.nombreNegocio &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class PerfilesNegocioCompanion extends UpdateCompanion<PerfilNegocioRow> {
  final Value<String> id;
  final Value<String> nombreNegocio;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<int> rowid;
  const PerfilesNegocioCompanion({
    this.id = const Value.absent(),
    this.nombreNegocio = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PerfilesNegocioCompanion.insert({
    required String id,
    required String nombreNegocio,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombreNegocio = Value(nombreNegocio);
  static Insertable<PerfilNegocioRow> custom({
    Expression<String>? id,
    Expression<String>? nombreNegocio,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombreNegocio != null) 'nombre_negocio': nombreNegocio,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PerfilesNegocioCompanion copyWith({
    Value<String>? id,
    Value<String>? nombreNegocio,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<int>? rowid,
  }) {
    return PerfilesNegocioCompanion(
      id: id ?? this.id,
      nombreNegocio: nombreNegocio ?? this.nombreNegocio,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nombreNegocio.present) {
      map['nombre_negocio'] = Variable<String>(nombreNegocio.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PerfilesNegocioCompanion(')
          ..write('id: $id, ')
          ..write('nombreNegocio: $nombreNegocio, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SectoresTable extends Sectores
    with TableInfo<$SectoresTable, SectorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SectoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sectores';
  @override
  VerificationContext validateIntegrity(
    Insertable<SectorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SectorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SectorRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $SectoresTable createAlias(String alias) {
    return $SectoresTable(attachedDatabase, alias);
  }
}

class SectorRow extends DataClass implements Insertable<SectorRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String nombre;
  final bool activo;
  const SectorRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.nombre,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['nombre'] = Variable<String>(nombre);
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  SectoresCompanion toCompanion(bool nullToAbsent) {
    return SectoresCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      nombre: Value(nombre),
      activo: Value(activo),
    );
  }

  factory SectorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SectorRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'nombre': serializer.toJson<String>(nombre),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  SectorRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? nombre,
    bool? activo,
  }) => SectorRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    nombre: nombre ?? this.nombre,
    activo: activo ?? this.activo,
  );
  SectorRow copyWithCompanion(SectoresCompanion data) {
    return SectorRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SectorRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SectorRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.nombre == this.nombre &&
          other.activo == this.activo);
}

class SectoresCompanion extends UpdateCompanion<SectorRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> nombre;
  final Value<bool> activo;
  final Value<int> rowid;
  const SectoresCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SectoresCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String nombre,
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       nombre = Value(nombre);
  static Insertable<SectorRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? nombre,
    Expression<bool>? activo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (nombre != null) 'nombre': nombre,
      if (activo != null) 'activo': activo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SectoresCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? nombre,
    Value<bool>? activo,
    Value<int>? rowid,
  }) {
    return SectoresCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      nombre: nombre ?? this.nombre,
      activo: activo ?? this.activo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SectoresCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('activo: $activo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CultivosTable extends Cultivos
    with TableInfo<$CultivosTable, CultivoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CultivosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cultivos';
  @override
  VerificationContext validateIntegrity(
    Insertable<CultivoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CultivoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CultivoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $CultivosTable createAlias(String alias) {
    return $CultivosTable(attachedDatabase, alias);
  }
}

class CultivoRow extends DataClass implements Insertable<CultivoRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String nombre;
  final bool activo;
  const CultivoRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.nombre,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['nombre'] = Variable<String>(nombre);
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  CultivosCompanion toCompanion(bool nullToAbsent) {
    return CultivosCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      nombre: Value(nombre),
      activo: Value(activo),
    );
  }

  factory CultivoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CultivoRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'nombre': serializer.toJson<String>(nombre),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  CultivoRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? nombre,
    bool? activo,
  }) => CultivoRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    nombre: nombre ?? this.nombre,
    activo: activo ?? this.activo,
  );
  CultivoRow copyWithCompanion(CultivosCompanion data) {
    return CultivoRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CultivoRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CultivoRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.nombre == this.nombre &&
          other.activo == this.activo);
}

class CultivosCompanion extends UpdateCompanion<CultivoRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> nombre;
  final Value<bool> activo;
  final Value<int> rowid;
  const CultivosCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CultivosCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String nombre,
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       nombre = Value(nombre);
  static Insertable<CultivoRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? nombre,
    Expression<bool>? activo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (nombre != null) 'nombre': nombre,
      if (activo != null) 'activo': activo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CultivosCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? nombre,
    Value<bool>? activo,
    Value<int>? rowid,
  }) {
    return CultivosCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      nombre: nombre ?? this.nombre,
      activo: activo ?? this.activo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CultivosCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('activo: $activo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClasificacionesTable extends Clasificaciones
    with TableInfo<$ClasificacionesTable, ClasificacionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClasificacionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectorIdMeta = const VerificationMeta(
    'sectorId',
  );
  @override
  late final GeneratedColumn<String> sectorId = GeneratedColumn<String>(
    'sector_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sectores (id)',
    ),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    tipo,
    sectorId,
    orden,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clasificaciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClasificacionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('sector_id')) {
      context.handle(
        _sectorIdMeta,
        sectorId.isAcceptableOrUnknown(data['sector_id']!, _sectorIdMeta),
      );
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClasificacionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClasificacionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      sectorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sector_id'],
      ),
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $ClasificacionesTable createAlias(String alias) {
    return $ClasificacionesTable(attachedDatabase, alias);
  }
}

class ClasificacionRow extends DataClass
    implements Insertable<ClasificacionRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String nombre;
  final String tipo;
  final String? sectorId;
  final int orden;
  final bool activo;
  const ClasificacionRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.nombre,
    required this.tipo,
    this.sectorId,
    required this.orden,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['nombre'] = Variable<String>(nombre);
    map['tipo'] = Variable<String>(tipo);
    if (!nullToAbsent || sectorId != null) {
      map['sector_id'] = Variable<String>(sectorId);
    }
    map['orden'] = Variable<int>(orden);
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  ClasificacionesCompanion toCompanion(bool nullToAbsent) {
    return ClasificacionesCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      nombre: Value(nombre),
      tipo: Value(tipo),
      sectorId: sectorId == null && nullToAbsent
          ? const Value.absent()
          : Value(sectorId),
      orden: Value(orden),
      activo: Value(activo),
    );
  }

  factory ClasificacionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClasificacionRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: serializer.fromJson<String>(json['tipo']),
      sectorId: serializer.fromJson<String?>(json['sectorId']),
      orden: serializer.fromJson<int>(json['orden']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'nombre': serializer.toJson<String>(nombre),
      'tipo': serializer.toJson<String>(tipo),
      'sectorId': serializer.toJson<String?>(sectorId),
      'orden': serializer.toJson<int>(orden),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  ClasificacionRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? nombre,
    String? tipo,
    Value<String?> sectorId = const Value.absent(),
    int? orden,
    bool? activo,
  }) => ClasificacionRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    nombre: nombre ?? this.nombre,
    tipo: tipo ?? this.tipo,
    sectorId: sectorId.present ? sectorId.value : this.sectorId,
    orden: orden ?? this.orden,
    activo: activo ?? this.activo,
  );
  ClasificacionRow copyWithCompanion(ClasificacionesCompanion data) {
    return ClasificacionRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      sectorId: data.sectorId.present ? data.sectorId.value : this.sectorId,
      orden: data.orden.present ? data.orden.value : this.orden,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClasificacionRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('sectorId: $sectorId, ')
          ..write('orden: $orden, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    tipo,
    sectorId,
    orden,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClasificacionRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.sectorId == this.sectorId &&
          other.orden == this.orden &&
          other.activo == this.activo);
}

class ClasificacionesCompanion extends UpdateCompanion<ClasificacionRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> nombre;
  final Value<String> tipo;
  final Value<String?> sectorId;
  final Value<int> orden;
  final Value<bool> activo;
  final Value<int> rowid;
  const ClasificacionesCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.sectorId = const Value.absent(),
    this.orden = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClasificacionesCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String nombre,
    required String tipo,
    this.sectorId = const Value.absent(),
    this.orden = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       nombre = Value(nombre),
       tipo = Value(tipo);
  static Insertable<ClasificacionRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? nombre,
    Expression<String>? tipo,
    Expression<String>? sectorId,
    Expression<int>? orden,
    Expression<bool>? activo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (sectorId != null) 'sector_id': sectorId,
      if (orden != null) 'orden': orden,
      if (activo != null) 'activo': activo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClasificacionesCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? nombre,
    Value<String>? tipo,
    Value<String?>? sectorId,
    Value<int>? orden,
    Value<bool>? activo,
    Value<int>? rowid,
  }) {
    return ClasificacionesCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      sectorId: sectorId ?? this.sectorId,
      orden: orden ?? this.orden,
      activo: activo ?? this.activo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (sectorId.present) {
      map['sector_id'] = Variable<String>(sectorId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClasificacionesCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('sectorId: $sectorId, ')
          ..write('orden: $orden, ')
          ..write('activo: $activo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrabajadoresTable extends Trabajadores
    with TableInfo<$TrabajadoresTable, TrabajadorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrabajadoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _identificacionMeta = const VerificationMeta(
    'identificacion',
  );
  @override
  late final GeneratedColumn<String> identificacion = GeneratedColumn<String>(
    'identificacion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telefonoMeta = const VerificationMeta(
    'telefono',
  );
  @override
  late final GeneratedColumn<String> telefono = GeneratedColumn<String>(
    'telefono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    identificacion,
    telefono,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trabajadores';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrabajadorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('identificacion')) {
      context.handle(
        _identificacionMeta,
        identificacion.isAcceptableOrUnknown(
          data['identificacion']!,
          _identificacionMeta,
        ),
      );
    }
    if (data.containsKey('telefono')) {
      context.handle(
        _telefonoMeta,
        telefono.isAcceptableOrUnknown(data['telefono']!, _telefonoMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrabajadorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrabajadorRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      identificacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}identificacion'],
      ),
      telefono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $TrabajadoresTable createAlias(String alias) {
    return $TrabajadoresTable(attachedDatabase, alias);
  }
}

class TrabajadorRow extends DataClass implements Insertable<TrabajadorRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String nombre;
  final String? identificacion;
  final String? telefono;
  final bool activo;
  const TrabajadorRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.nombre,
    this.identificacion,
    this.telefono,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || identificacion != null) {
      map['identificacion'] = Variable<String>(identificacion);
    }
    if (!nullToAbsent || telefono != null) {
      map['telefono'] = Variable<String>(telefono);
    }
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  TrabajadoresCompanion toCompanion(bool nullToAbsent) {
    return TrabajadoresCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      nombre: Value(nombre),
      identificacion: identificacion == null && nullToAbsent
          ? const Value.absent()
          : Value(identificacion),
      telefono: telefono == null && nullToAbsent
          ? const Value.absent()
          : Value(telefono),
      activo: Value(activo),
    );
  }

  factory TrabajadorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrabajadorRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      identificacion: serializer.fromJson<String?>(json['identificacion']),
      telefono: serializer.fromJson<String?>(json['telefono']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'nombre': serializer.toJson<String>(nombre),
      'identificacion': serializer.toJson<String?>(identificacion),
      'telefono': serializer.toJson<String?>(telefono),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  TrabajadorRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? nombre,
    Value<String?> identificacion = const Value.absent(),
    Value<String?> telefono = const Value.absent(),
    bool? activo,
  }) => TrabajadorRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    nombre: nombre ?? this.nombre,
    identificacion: identificacion.present
        ? identificacion.value
        : this.identificacion,
    telefono: telefono.present ? telefono.value : this.telefono,
    activo: activo ?? this.activo,
  );
  TrabajadorRow copyWithCompanion(TrabajadoresCompanion data) {
    return TrabajadorRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      identificacion: data.identificacion.present
          ? data.identificacion.value
          : this.identificacion,
      telefono: data.telefono.present ? data.telefono.value : this.telefono,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrabajadorRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('identificacion: $identificacion, ')
          ..write('telefono: $telefono, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    identificacion,
    telefono,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrabajadorRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.nombre == this.nombre &&
          other.identificacion == this.identificacion &&
          other.telefono == this.telefono &&
          other.activo == this.activo);
}

class TrabajadoresCompanion extends UpdateCompanion<TrabajadorRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> nombre;
  final Value<String?> identificacion;
  final Value<String?> telefono;
  final Value<bool> activo;
  final Value<int> rowid;
  const TrabajadoresCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.identificacion = const Value.absent(),
    this.telefono = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrabajadoresCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String nombre,
    this.identificacion = const Value.absent(),
    this.telefono = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       nombre = Value(nombre);
  static Insertable<TrabajadorRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? nombre,
    Expression<String>? identificacion,
    Expression<String>? telefono,
    Expression<bool>? activo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (nombre != null) 'nombre': nombre,
      if (identificacion != null) 'identificacion': identificacion,
      if (telefono != null) 'telefono': telefono,
      if (activo != null) 'activo': activo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrabajadoresCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? nombre,
    Value<String?>? identificacion,
    Value<String?>? telefono,
    Value<bool>? activo,
    Value<int>? rowid,
  }) {
    return TrabajadoresCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      nombre: nombre ?? this.nombre,
      identificacion: identificacion ?? this.identificacion,
      telefono: telefono ?? this.telefono,
      activo: activo ?? this.activo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (identificacion.present) {
      map['identificacion'] = Variable<String>(identificacion.value);
    }
    if (telefono.present) {
      map['telefono'] = Variable<String>(telefono.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrabajadoresCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('identificacion: $identificacion, ')
          ..write('telefono: $telefono, ')
          ..write('activo: $activo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActividadesTable extends Actividades
    with TableInfo<$ActividadesTable, ActividadRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActividadesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _esPersonalizadaMeta = const VerificationMeta(
    'esPersonalizada',
  );
  @override
  late final GeneratedColumn<bool> esPersonalizada = GeneratedColumn<bool>(
    'es_personalizada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_personalizada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    esPersonalizada,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'actividades';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActividadRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('es_personalizada')) {
      context.handle(
        _esPersonalizadaMeta,
        esPersonalizada.isAcceptableOrUnknown(
          data['es_personalizada']!,
          _esPersonalizadaMeta,
        ),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActividadRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActividadRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      esPersonalizada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_personalizada'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $ActividadesTable createAlias(String alias) {
    return $ActividadesTable(attachedDatabase, alias);
  }
}

class ActividadRow extends DataClass implements Insertable<ActividadRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String nombre;
  final bool esPersonalizada;
  final bool activo;
  const ActividadRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.nombre,
    required this.esPersonalizada,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['nombre'] = Variable<String>(nombre);
    map['es_personalizada'] = Variable<bool>(esPersonalizada);
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  ActividadesCompanion toCompanion(bool nullToAbsent) {
    return ActividadesCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      nombre: Value(nombre),
      esPersonalizada: Value(esPersonalizada),
      activo: Value(activo),
    );
  }

  factory ActividadRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActividadRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      esPersonalizada: serializer.fromJson<bool>(json['esPersonalizada']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'nombre': serializer.toJson<String>(nombre),
      'esPersonalizada': serializer.toJson<bool>(esPersonalizada),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  ActividadRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? nombre,
    bool? esPersonalizada,
    bool? activo,
  }) => ActividadRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    nombre: nombre ?? this.nombre,
    esPersonalizada: esPersonalizada ?? this.esPersonalizada,
    activo: activo ?? this.activo,
  );
  ActividadRow copyWithCompanion(ActividadesCompanion data) {
    return ActividadRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      esPersonalizada: data.esPersonalizada.present
          ? data.esPersonalizada.value
          : this.esPersonalizada,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActividadRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('esPersonalizada: $esPersonalizada, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    esPersonalizada,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActividadRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.nombre == this.nombre &&
          other.esPersonalizada == this.esPersonalizada &&
          other.activo == this.activo);
}

class ActividadesCompanion extends UpdateCompanion<ActividadRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> nombre;
  final Value<bool> esPersonalizada;
  final Value<bool> activo;
  final Value<int> rowid;
  const ActividadesCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.esPersonalizada = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActividadesCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String nombre,
    this.esPersonalizada = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       nombre = Value(nombre);
  static Insertable<ActividadRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? nombre,
    Expression<bool>? esPersonalizada,
    Expression<bool>? activo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (nombre != null) 'nombre': nombre,
      if (esPersonalizada != null) 'es_personalizada': esPersonalizada,
      if (activo != null) 'activo': activo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActividadesCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? nombre,
    Value<bool>? esPersonalizada,
    Value<bool>? activo,
    Value<int>? rowid,
  }) {
    return ActividadesCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      nombre: nombre ?? this.nombre,
      esPersonalizada: esPersonalizada ?? this.esPersonalizada,
      activo: activo ?? this.activo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (esPersonalizada.present) {
      map['es_personalizada'] = Variable<bool>(esPersonalizada.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActividadesCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('esPersonalizada: $esPersonalizada, ')
          ..write('activo: $activo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriasGastoTable extends CategoriasGasto
    with TableInfo<$CategoriasGastoTable, CategoriaGastoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriasGastoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias_gasto';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoriaGastoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoriaGastoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoriaGastoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $CategoriasGastoTable createAlias(String alias) {
    return $CategoriasGastoTable(attachedDatabase, alias);
  }
}

class CategoriaGastoRow extends DataClass
    implements Insertable<CategoriaGastoRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String nombre;
  final bool activo;
  const CategoriaGastoRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.nombre,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['nombre'] = Variable<String>(nombre);
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  CategoriasGastoCompanion toCompanion(bool nullToAbsent) {
    return CategoriasGastoCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      nombre: Value(nombre),
      activo: Value(activo),
    );
  }

  factory CategoriaGastoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoriaGastoRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'nombre': serializer.toJson<String>(nombre),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  CategoriaGastoRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? nombre,
    bool? activo,
  }) => CategoriaGastoRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    nombre: nombre ?? this.nombre,
    activo: activo ?? this.activo,
  );
  CategoriaGastoRow copyWithCompanion(CategoriasGastoCompanion data) {
    return CategoriaGastoRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoriaGastoRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoriaGastoRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.nombre == this.nombre &&
          other.activo == this.activo);
}

class CategoriasGastoCompanion extends UpdateCompanion<CategoriaGastoRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> nombre;
  final Value<bool> activo;
  final Value<int> rowid;
  const CategoriasGastoCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriasGastoCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String nombre,
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       nombre = Value(nombre);
  static Insertable<CategoriaGastoRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? nombre,
    Expression<bool>? activo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (nombre != null) 'nombre': nombre,
      if (activo != null) 'activo': activo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriasGastoCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? nombre,
    Value<bool>? activo,
    Value<int>? rowid,
  }) {
    return CategoriasGastoCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      nombre: nombre ?? this.nombre,
      activo: activo ?? this.activo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasGastoCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('activo: $activo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClientesTable extends Clientes
    with TableInfo<$ClientesTable, ClienteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactoMeta = const VerificationMeta(
    'contacto',
  );
  @override
  late final GeneratedColumn<String> contacto = GeneratedColumn<String>(
    'contacto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    contacto,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clientes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClienteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('contacto')) {
      context.handle(
        _contactoMeta,
        contacto.isAcceptableOrUnknown(data['contacto']!, _contactoMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClienteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClienteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      contacto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contacto'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $ClientesTable createAlias(String alias) {
    return $ClientesTable(attachedDatabase, alias);
  }
}

class ClienteRow extends DataClass implements Insertable<ClienteRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String nombre;
  final String? contacto;
  final bool activo;
  const ClienteRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.nombre,
    this.contacto,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || contacto != null) {
      map['contacto'] = Variable<String>(contacto);
    }
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  ClientesCompanion toCompanion(bool nullToAbsent) {
    return ClientesCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      nombre: Value(nombre),
      contacto: contacto == null && nullToAbsent
          ? const Value.absent()
          : Value(contacto),
      activo: Value(activo),
    );
  }

  factory ClienteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClienteRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      contacto: serializer.fromJson<String?>(json['contacto']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'nombre': serializer.toJson<String>(nombre),
      'contacto': serializer.toJson<String?>(contacto),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  ClienteRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? nombre,
    Value<String?> contacto = const Value.absent(),
    bool? activo,
  }) => ClienteRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    nombre: nombre ?? this.nombre,
    contacto: contacto.present ? contacto.value : this.contacto,
    activo: activo ?? this.activo,
  );
  ClienteRow copyWithCompanion(ClientesCompanion data) {
    return ClienteRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      contacto: data.contacto.present ? data.contacto.value : this.contacto,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClienteRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('contacto: $contacto, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    nombre,
    contacto,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClienteRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.nombre == this.nombre &&
          other.contacto == this.contacto &&
          other.activo == this.activo);
}

class ClientesCompanion extends UpdateCompanion<ClienteRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> nombre;
  final Value<String?> contacto;
  final Value<bool> activo;
  final Value<int> rowid;
  const ClientesCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.contacto = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientesCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String nombre,
    this.contacto = const Value.absent(),
    this.activo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       nombre = Value(nombre);
  static Insertable<ClienteRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? nombre,
    Expression<String>? contacto,
    Expression<bool>? activo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (nombre != null) 'nombre': nombre,
      if (contacto != null) 'contacto': contacto,
      if (activo != null) 'activo': activo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientesCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? nombre,
    Value<String?>? contacto,
    Value<bool>? activo,
    Value<int>? rowid,
  }) {
    return ClientesCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      nombre: nombre ?? this.nombre,
      contacto: contacto ?? this.contacto,
      activo: activo ?? this.activo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (contacto.present) {
      map['contacto'] = Variable<String>(contacto.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientesCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('nombre: $nombre, ')
          ..write('contacto: $contacto, ')
          ..write('activo: $activo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LotesTable extends Lotes with TableInfo<$LotesTable, LoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cultivoIdMeta = const VerificationMeta(
    'cultivoId',
  );
  @override
  late final GeneratedColumn<String> cultivoId = GeneratedColumn<String>(
    'cultivo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cultivos (id)',
    ),
  );
  static const VerificationMeta _sectorIdMeta = const VerificationMeta(
    'sectorId',
  );
  @override
  late final GeneratedColumn<String> sectorId = GeneratedColumn<String>(
    'sector_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sectores (id)',
    ),
  );
  static const VerificationMeta _fechaCosechaMeta = const VerificationMeta(
    'fechaCosecha',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCosecha = GeneratedColumn<DateTime>(
    'fecha_cosecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('abierto'),
  );
  static const VerificationMeta _cajasCosechadasTotalMeta =
      const VerificationMeta('cajasCosechadasTotal');
  @override
  late final GeneratedColumn<int> cajasCosechadasTotal = GeneratedColumn<int>(
    'cajas_cosechadas_total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    cultivoId,
    sectorId,
    fechaCosecha,
    estado,
    cajasCosechadasTotal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lotes';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('cultivo_id')) {
      context.handle(
        _cultivoIdMeta,
        cultivoId.isAcceptableOrUnknown(data['cultivo_id']!, _cultivoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cultivoIdMeta);
    }
    if (data.containsKey('sector_id')) {
      context.handle(
        _sectorIdMeta,
        sectorId.isAcceptableOrUnknown(data['sector_id']!, _sectorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sectorIdMeta);
    }
    if (data.containsKey('fecha_cosecha')) {
      context.handle(
        _fechaCosechaMeta,
        fechaCosecha.isAcceptableOrUnknown(
          data['fecha_cosecha']!,
          _fechaCosechaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaCosechaMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('cajas_cosechadas_total')) {
      context.handle(
        _cajasCosechadasTotalMeta,
        cajasCosechadasTotal.isAcceptableOrUnknown(
          data['cajas_cosechadas_total']!,
          _cajasCosechadasTotalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      cultivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cultivo_id'],
      )!,
      sectorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sector_id'],
      )!,
      fechaCosecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_cosecha'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      cajasCosechadasTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cajas_cosechadas_total'],
      )!,
    );
  }

  @override
  $LotesTable createAlias(String alias) {
    return $LotesTable(attachedDatabase, alias);
  }
}

class LoteRow extends DataClass implements Insertable<LoteRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String cultivoId;
  final String sectorId;
  final DateTime fechaCosecha;
  final String estado;
  final int cajasCosechadasTotal;
  const LoteRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.cultivoId,
    required this.sectorId,
    required this.fechaCosecha,
    required this.estado,
    required this.cajasCosechadasTotal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['cultivo_id'] = Variable<String>(cultivoId);
    map['sector_id'] = Variable<String>(sectorId);
    map['fecha_cosecha'] = Variable<DateTime>(fechaCosecha);
    map['estado'] = Variable<String>(estado);
    map['cajas_cosechadas_total'] = Variable<int>(cajasCosechadasTotal);
    return map;
  }

  LotesCompanion toCompanion(bool nullToAbsent) {
    return LotesCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      cultivoId: Value(cultivoId),
      sectorId: Value(sectorId),
      fechaCosecha: Value(fechaCosecha),
      estado: Value(estado),
      cajasCosechadasTotal: Value(cajasCosechadasTotal),
    );
  }

  factory LoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoteRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      cultivoId: serializer.fromJson<String>(json['cultivoId']),
      sectorId: serializer.fromJson<String>(json['sectorId']),
      fechaCosecha: serializer.fromJson<DateTime>(json['fechaCosecha']),
      estado: serializer.fromJson<String>(json['estado']),
      cajasCosechadasTotal: serializer.fromJson<int>(
        json['cajasCosechadasTotal'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'cultivoId': serializer.toJson<String>(cultivoId),
      'sectorId': serializer.toJson<String>(sectorId),
      'fechaCosecha': serializer.toJson<DateTime>(fechaCosecha),
      'estado': serializer.toJson<String>(estado),
      'cajasCosechadasTotal': serializer.toJson<int>(cajasCosechadasTotal),
    };
  }

  LoteRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? cultivoId,
    String? sectorId,
    DateTime? fechaCosecha,
    String? estado,
    int? cajasCosechadasTotal,
  }) => LoteRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    cultivoId: cultivoId ?? this.cultivoId,
    sectorId: sectorId ?? this.sectorId,
    fechaCosecha: fechaCosecha ?? this.fechaCosecha,
    estado: estado ?? this.estado,
    cajasCosechadasTotal: cajasCosechadasTotal ?? this.cajasCosechadasTotal,
  );
  LoteRow copyWithCompanion(LotesCompanion data) {
    return LoteRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      cultivoId: data.cultivoId.present ? data.cultivoId.value : this.cultivoId,
      sectorId: data.sectorId.present ? data.sectorId.value : this.sectorId,
      fechaCosecha: data.fechaCosecha.present
          ? data.fechaCosecha.value
          : this.fechaCosecha,
      estado: data.estado.present ? data.estado.value : this.estado,
      cajasCosechadasTotal: data.cajasCosechadasTotal.present
          ? data.cajasCosechadasTotal.value
          : this.cajasCosechadasTotal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoteRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('cultivoId: $cultivoId, ')
          ..write('sectorId: $sectorId, ')
          ..write('fechaCosecha: $fechaCosecha, ')
          ..write('estado: $estado, ')
          ..write('cajasCosechadasTotal: $cajasCosechadasTotal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    cultivoId,
    sectorId,
    fechaCosecha,
    estado,
    cajasCosechadasTotal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoteRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.cultivoId == this.cultivoId &&
          other.sectorId == this.sectorId &&
          other.fechaCosecha == this.fechaCosecha &&
          other.estado == this.estado &&
          other.cajasCosechadasTotal == this.cajasCosechadasTotal);
}

class LotesCompanion extends UpdateCompanion<LoteRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> cultivoId;
  final Value<String> sectorId;
  final Value<DateTime> fechaCosecha;
  final Value<String> estado;
  final Value<int> cajasCosechadasTotal;
  final Value<int> rowid;
  const LotesCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.cultivoId = const Value.absent(),
    this.sectorId = const Value.absent(),
    this.fechaCosecha = const Value.absent(),
    this.estado = const Value.absent(),
    this.cajasCosechadasTotal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LotesCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String cultivoId,
    required String sectorId,
    required DateTime fechaCosecha,
    this.estado = const Value.absent(),
    this.cajasCosechadasTotal = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       cultivoId = Value(cultivoId),
       sectorId = Value(sectorId),
       fechaCosecha = Value(fechaCosecha);
  static Insertable<LoteRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? cultivoId,
    Expression<String>? sectorId,
    Expression<DateTime>? fechaCosecha,
    Expression<String>? estado,
    Expression<int>? cajasCosechadasTotal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (cultivoId != null) 'cultivo_id': cultivoId,
      if (sectorId != null) 'sector_id': sectorId,
      if (fechaCosecha != null) 'fecha_cosecha': fechaCosecha,
      if (estado != null) 'estado': estado,
      if (cajasCosechadasTotal != null)
        'cajas_cosechadas_total': cajasCosechadasTotal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LotesCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? cultivoId,
    Value<String>? sectorId,
    Value<DateTime>? fechaCosecha,
    Value<String>? estado,
    Value<int>? cajasCosechadasTotal,
    Value<int>? rowid,
  }) {
    return LotesCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      cultivoId: cultivoId ?? this.cultivoId,
      sectorId: sectorId ?? this.sectorId,
      fechaCosecha: fechaCosecha ?? this.fechaCosecha,
      estado: estado ?? this.estado,
      cajasCosechadasTotal: cajasCosechadasTotal ?? this.cajasCosechadasTotal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (cultivoId.present) {
      map['cultivo_id'] = Variable<String>(cultivoId.value);
    }
    if (sectorId.present) {
      map['sector_id'] = Variable<String>(sectorId.value);
    }
    if (fechaCosecha.present) {
      map['fecha_cosecha'] = Variable<DateTime>(fechaCosecha.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (cajasCosechadasTotal.present) {
      map['cajas_cosechadas_total'] = Variable<int>(cajasCosechadasTotal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LotesCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('cultivoId: $cultivoId, ')
          ..write('sectorId: $sectorId, ')
          ..write('fechaCosecha: $fechaCosecha, ')
          ..write('estado: $estado, ')
          ..write('cajasCosechadasTotal: $cajasCosechadasTotal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoteClasificacionesTable extends LoteClasificaciones
    with TableInfo<$LoteClasificacionesTable, LoteClasificacionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoteClasificacionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loteIdMeta = const VerificationMeta('loteId');
  @override
  late final GeneratedColumn<String> loteId = GeneratedColumn<String>(
    'lote_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes (id)',
    ),
  );
  static const VerificationMeta _clasificacionIdMeta = const VerificationMeta(
    'clasificacionId',
  );
  @override
  late final GeneratedColumn<String> clasificacionId = GeneratedColumn<String>(
    'clasificacion_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clasificaciones (id)',
    ),
  );
  static const VerificationMeta _cantidadCajasMeta = const VerificationMeta(
    'cantidadCajas',
  );
  @override
  late final GeneratedColumn<int> cantidadCajas = GeneratedColumn<int>(
    'cantidad_cajas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    loteId,
    clasificacionId,
    cantidadCajas,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lote_clasificaciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoteClasificacionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('lote_id')) {
      context.handle(
        _loteIdMeta,
        loteId.isAcceptableOrUnknown(data['lote_id']!, _loteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loteIdMeta);
    }
    if (data.containsKey('clasificacion_id')) {
      context.handle(
        _clasificacionIdMeta,
        clasificacionId.isAcceptableOrUnknown(
          data['clasificacion_id']!,
          _clasificacionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clasificacionIdMeta);
    }
    if (data.containsKey('cantidad_cajas')) {
      context.handle(
        _cantidadCajasMeta,
        cantidadCajas.isAcceptableOrUnknown(
          data['cantidad_cajas']!,
          _cantidadCajasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cantidadCajasMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoteClasificacionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoteClasificacionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      loteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_id'],
      )!,
      clasificacionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clasificacion_id'],
      )!,
      cantidadCajas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad_cajas'],
      )!,
    );
  }

  @override
  $LoteClasificacionesTable createAlias(String alias) {
    return $LoteClasificacionesTable(attachedDatabase, alias);
  }
}

class LoteClasificacionRow extends DataClass
    implements Insertable<LoteClasificacionRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String loteId;
  final String clasificacionId;
  final int cantidadCajas;
  const LoteClasificacionRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.loteId,
    required this.clasificacionId,
    required this.cantidadCajas,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['lote_id'] = Variable<String>(loteId);
    map['clasificacion_id'] = Variable<String>(clasificacionId);
    map['cantidad_cajas'] = Variable<int>(cantidadCajas);
    return map;
  }

  LoteClasificacionesCompanion toCompanion(bool nullToAbsent) {
    return LoteClasificacionesCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      loteId: Value(loteId),
      clasificacionId: Value(clasificacionId),
      cantidadCajas: Value(cantidadCajas),
    );
  }

  factory LoteClasificacionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoteClasificacionRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      loteId: serializer.fromJson<String>(json['loteId']),
      clasificacionId: serializer.fromJson<String>(json['clasificacionId']),
      cantidadCajas: serializer.fromJson<int>(json['cantidadCajas']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'loteId': serializer.toJson<String>(loteId),
      'clasificacionId': serializer.toJson<String>(clasificacionId),
      'cantidadCajas': serializer.toJson<int>(cantidadCajas),
    };
  }

  LoteClasificacionRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? loteId,
    String? clasificacionId,
    int? cantidadCajas,
  }) => LoteClasificacionRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    loteId: loteId ?? this.loteId,
    clasificacionId: clasificacionId ?? this.clasificacionId,
    cantidadCajas: cantidadCajas ?? this.cantidadCajas,
  );
  LoteClasificacionRow copyWithCompanion(LoteClasificacionesCompanion data) {
    return LoteClasificacionRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      loteId: data.loteId.present ? data.loteId.value : this.loteId,
      clasificacionId: data.clasificacionId.present
          ? data.clasificacionId.value
          : this.clasificacionId,
      cantidadCajas: data.cantidadCajas.present
          ? data.cantidadCajas.value
          : this.cantidadCajas,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoteClasificacionRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('loteId: $loteId, ')
          ..write('clasificacionId: $clasificacionId, ')
          ..write('cantidadCajas: $cantidadCajas')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    loteId,
    clasificacionId,
    cantidadCajas,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoteClasificacionRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.loteId == this.loteId &&
          other.clasificacionId == this.clasificacionId &&
          other.cantidadCajas == this.cantidadCajas);
}

class LoteClasificacionesCompanion
    extends UpdateCompanion<LoteClasificacionRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> loteId;
  final Value<String> clasificacionId;
  final Value<int> cantidadCajas;
  final Value<int> rowid;
  const LoteClasificacionesCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.loteId = const Value.absent(),
    this.clasificacionId = const Value.absent(),
    this.cantidadCajas = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LoteClasificacionesCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String loteId,
    required String clasificacionId,
    required int cantidadCajas,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       loteId = Value(loteId),
       clasificacionId = Value(clasificacionId),
       cantidadCajas = Value(cantidadCajas);
  static Insertable<LoteClasificacionRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? loteId,
    Expression<String>? clasificacionId,
    Expression<int>? cantidadCajas,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (loteId != null) 'lote_id': loteId,
      if (clasificacionId != null) 'clasificacion_id': clasificacionId,
      if (cantidadCajas != null) 'cantidad_cajas': cantidadCajas,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LoteClasificacionesCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? loteId,
    Value<String>? clasificacionId,
    Value<int>? cantidadCajas,
    Value<int>? rowid,
  }) {
    return LoteClasificacionesCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      loteId: loteId ?? this.loteId,
      clasificacionId: clasificacionId ?? this.clasificacionId,
      cantidadCajas: cantidadCajas ?? this.cantidadCajas,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (loteId.present) {
      map['lote_id'] = Variable<String>(loteId.value);
    }
    if (clasificacionId.present) {
      map['clasificacion_id'] = Variable<String>(clasificacionId.value);
    }
    if (cantidadCajas.present) {
      map['cantidad_cajas'] = Variable<int>(cantidadCajas.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoteClasificacionesCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('loteId: $loteId, ')
          ..write('clasificacionId: $clasificacionId, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VentasTable extends Ventas with TableInfo<$VentasTable, VentaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VentasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loteIdMeta = const VerificationMeta('loteId');
  @override
  late final GeneratedColumn<String> loteId = GeneratedColumn<String>(
    'lote_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes (id)',
    ),
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta(
    'clienteId',
  );
  @override
  late final GeneratedColumn<String> clienteId = GeneratedColumn<String>(
    'cliente_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clientes (id)',
    ),
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    loteId,
    clienteId,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ventas';
  @override
  VerificationContext validateIntegrity(
    Insertable<VentaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('lote_id')) {
      context.handle(
        _loteIdMeta,
        loteId.isAcceptableOrUnknown(data['lote_id']!, _loteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loteIdMeta);
    }
    if (data.containsKey('cliente_id')) {
      context.handle(
        _clienteIdMeta,
        clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VentaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VentaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      loteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_id'],
      )!,
      clienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cliente_id'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $VentasTable createAlias(String alias) {
    return $VentasTable(attachedDatabase, alias);
  }
}

class VentaRow extends DataClass implements Insertable<VentaRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String loteId;
  final String? clienteId;
  final DateTime fecha;
  const VentaRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.loteId,
    this.clienteId,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['lote_id'] = Variable<String>(loteId);
    if (!nullToAbsent || clienteId != null) {
      map['cliente_id'] = Variable<String>(clienteId);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  VentasCompanion toCompanion(bool nullToAbsent) {
    return VentasCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      loteId: Value(loteId),
      clienteId: clienteId == null && nullToAbsent
          ? const Value.absent()
          : Value(clienteId),
      fecha: Value(fecha),
    );
  }

  factory VentaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VentaRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      loteId: serializer.fromJson<String>(json['loteId']),
      clienteId: serializer.fromJson<String?>(json['clienteId']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'loteId': serializer.toJson<String>(loteId),
      'clienteId': serializer.toJson<String?>(clienteId),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  VentaRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? loteId,
    Value<String?> clienteId = const Value.absent(),
    DateTime? fecha,
  }) => VentaRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    loteId: loteId ?? this.loteId,
    clienteId: clienteId.present ? clienteId.value : this.clienteId,
    fecha: fecha ?? this.fecha,
  );
  VentaRow copyWithCompanion(VentasCompanion data) {
    return VentaRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      loteId: data.loteId.present ? data.loteId.value : this.loteId,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VentaRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('loteId: $loteId, ')
          ..write('clienteId: $clienteId, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    loteId,
    clienteId,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VentaRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.loteId == this.loteId &&
          other.clienteId == this.clienteId &&
          other.fecha == this.fecha);
}

class VentasCompanion extends UpdateCompanion<VentaRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> loteId;
  final Value<String?> clienteId;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const VentasCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.loteId = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VentasCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String loteId,
    this.clienteId = const Value.absent(),
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       loteId = Value(loteId),
       fecha = Value(fecha);
  static Insertable<VentaRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? loteId,
    Expression<String>? clienteId,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (loteId != null) 'lote_id': loteId,
      if (clienteId != null) 'cliente_id': clienteId,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VentasCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? loteId,
    Value<String?>? clienteId,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return VentasCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      loteId: loteId ?? this.loteId,
      clienteId: clienteId ?? this.clienteId,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (loteId.present) {
      map['lote_id'] = Variable<String>(loteId.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<String>(clienteId.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VentasCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('loteId: $loteId, ')
          ..write('clienteId: $clienteId, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnulacionesVentaTable extends AnulacionesVenta
    with TableInfo<$AnulacionesVentaTable, AnulacionVentaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnulacionesVentaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ventaIdMeta = const VerificationMeta(
    'ventaId',
  );
  @override
  late final GeneratedColumn<String> ventaId = GeneratedColumn<String>(
    'venta_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ventas (id)',
    ),
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    ventaId,
    motivo,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anulaciones_venta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnulacionVentaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('venta_id')) {
      context.handle(
        _ventaIdMeta,
        ventaId.isAcceptableOrUnknown(data['venta_id']!, _ventaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ventaIdMeta);
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnulacionVentaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnulacionVentaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      ventaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}venta_id'],
      )!,
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $AnulacionesVentaTable createAlias(String alias) {
    return $AnulacionesVentaTable(attachedDatabase, alias);
  }
}

class AnulacionVentaRow extends DataClass
    implements Insertable<AnulacionVentaRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String ventaId;
  final String? motivo;
  final DateTime fecha;
  const AnulacionVentaRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.ventaId,
    this.motivo,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['venta_id'] = Variable<String>(ventaId);
    if (!nullToAbsent || motivo != null) {
      map['motivo'] = Variable<String>(motivo);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  AnulacionesVentaCompanion toCompanion(bool nullToAbsent) {
    return AnulacionesVentaCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      ventaId: Value(ventaId),
      motivo: motivo == null && nullToAbsent
          ? const Value.absent()
          : Value(motivo),
      fecha: Value(fecha),
    );
  }

  factory AnulacionVentaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnulacionVentaRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      ventaId: serializer.fromJson<String>(json['ventaId']),
      motivo: serializer.fromJson<String?>(json['motivo']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'ventaId': serializer.toJson<String>(ventaId),
      'motivo': serializer.toJson<String?>(motivo),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  AnulacionVentaRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? ventaId,
    Value<String?> motivo = const Value.absent(),
    DateTime? fecha,
  }) => AnulacionVentaRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    ventaId: ventaId ?? this.ventaId,
    motivo: motivo.present ? motivo.value : this.motivo,
    fecha: fecha ?? this.fecha,
  );
  AnulacionVentaRow copyWithCompanion(AnulacionesVentaCompanion data) {
    return AnulacionVentaRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      ventaId: data.ventaId.present ? data.ventaId.value : this.ventaId,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnulacionVentaRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('ventaId: $ventaId, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    ventaId,
    motivo,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnulacionVentaRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.ventaId == this.ventaId &&
          other.motivo == this.motivo &&
          other.fecha == this.fecha);
}

class AnulacionesVentaCompanion extends UpdateCompanion<AnulacionVentaRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> ventaId;
  final Value<String?> motivo;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const AnulacionesVentaCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.ventaId = const Value.absent(),
    this.motivo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnulacionesVentaCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String ventaId,
    this.motivo = const Value.absent(),
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       ventaId = Value(ventaId),
       fecha = Value(fecha);
  static Insertable<AnulacionVentaRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? ventaId,
    Expression<String>? motivo,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (ventaId != null) 'venta_id': ventaId,
      if (motivo != null) 'motivo': motivo,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnulacionesVentaCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? ventaId,
    Value<String?>? motivo,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return AnulacionesVentaCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      ventaId: ventaId ?? this.ventaId,
      motivo: motivo ?? this.motivo,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (ventaId.present) {
      map['venta_id'] = Variable<String>(ventaId.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnulacionesVentaCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('ventaId: $ventaId, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VentaDetallesTable extends VentaDetalles
    with TableInfo<$VentaDetallesTable, VentaDetalleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VentaDetallesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ventaIdMeta = const VerificationMeta(
    'ventaId',
  );
  @override
  late final GeneratedColumn<String> ventaId = GeneratedColumn<String>(
    'venta_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ventas (id)',
    ),
  );
  static const VerificationMeta _clasificacionIdMeta = const VerificationMeta(
    'clasificacionId',
  );
  @override
  late final GeneratedColumn<String> clasificacionId = GeneratedColumn<String>(
    'clasificacion_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clasificaciones (id)',
    ),
  );
  static const VerificationMeta _cantidadCajasMeta = const VerificationMeta(
    'cantidadCajas',
  );
  @override
  late final GeneratedColumn<int> cantidadCajas = GeneratedColumn<int>(
    'cantidad_cajas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioUnitarioCentavosMeta =
      const VerificationMeta('precioUnitarioCentavos');
  @override
  late final GeneratedColumn<int> precioUnitarioCentavos = GeneratedColumn<int>(
    'precio_unitario_centavos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtotalCentavosMeta = const VerificationMeta(
    'subtotalCentavos',
  );
  @override
  late final GeneratedColumn<int> subtotalCentavos = GeneratedColumn<int>(
    'subtotal_centavos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    ventaId,
    clasificacionId,
    cantidadCajas,
    precioUnitarioCentavos,
    subtotalCentavos,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'venta_detalles';
  @override
  VerificationContext validateIntegrity(
    Insertable<VentaDetalleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('venta_id')) {
      context.handle(
        _ventaIdMeta,
        ventaId.isAcceptableOrUnknown(data['venta_id']!, _ventaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ventaIdMeta);
    }
    if (data.containsKey('clasificacion_id')) {
      context.handle(
        _clasificacionIdMeta,
        clasificacionId.isAcceptableOrUnknown(
          data['clasificacion_id']!,
          _clasificacionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clasificacionIdMeta);
    }
    if (data.containsKey('cantidad_cajas')) {
      context.handle(
        _cantidadCajasMeta,
        cantidadCajas.isAcceptableOrUnknown(
          data['cantidad_cajas']!,
          _cantidadCajasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cantidadCajasMeta);
    }
    if (data.containsKey('precio_unitario_centavos')) {
      context.handle(
        _precioUnitarioCentavosMeta,
        precioUnitarioCentavos.isAcceptableOrUnknown(
          data['precio_unitario_centavos']!,
          _precioUnitarioCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_precioUnitarioCentavosMeta);
    }
    if (data.containsKey('subtotal_centavos')) {
      context.handle(
        _subtotalCentavosMeta,
        subtotalCentavos.isAcceptableOrUnknown(
          data['subtotal_centavos']!,
          _subtotalCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_subtotalCentavosMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VentaDetalleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VentaDetalleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      ventaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}venta_id'],
      )!,
      clasificacionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clasificacion_id'],
      )!,
      cantidadCajas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad_cajas'],
      )!,
      precioUnitarioCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio_unitario_centavos'],
      )!,
      subtotalCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal_centavos'],
      )!,
    );
  }

  @override
  $VentaDetallesTable createAlias(String alias) {
    return $VentaDetallesTable(attachedDatabase, alias);
  }
}

class VentaDetalleRow extends DataClass implements Insertable<VentaDetalleRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String ventaId;
  final String clasificacionId;
  final int cantidadCajas;
  final int precioUnitarioCentavos;
  final int subtotalCentavos;
  const VentaDetalleRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.ventaId,
    required this.clasificacionId,
    required this.cantidadCajas,
    required this.precioUnitarioCentavos,
    required this.subtotalCentavos,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['venta_id'] = Variable<String>(ventaId);
    map['clasificacion_id'] = Variable<String>(clasificacionId);
    map['cantidad_cajas'] = Variable<int>(cantidadCajas);
    map['precio_unitario_centavos'] = Variable<int>(precioUnitarioCentavos);
    map['subtotal_centavos'] = Variable<int>(subtotalCentavos);
    return map;
  }

  VentaDetallesCompanion toCompanion(bool nullToAbsent) {
    return VentaDetallesCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      ventaId: Value(ventaId),
      clasificacionId: Value(clasificacionId),
      cantidadCajas: Value(cantidadCajas),
      precioUnitarioCentavos: Value(precioUnitarioCentavos),
      subtotalCentavos: Value(subtotalCentavos),
    );
  }

  factory VentaDetalleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VentaDetalleRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      ventaId: serializer.fromJson<String>(json['ventaId']),
      clasificacionId: serializer.fromJson<String>(json['clasificacionId']),
      cantidadCajas: serializer.fromJson<int>(json['cantidadCajas']),
      precioUnitarioCentavos: serializer.fromJson<int>(
        json['precioUnitarioCentavos'],
      ),
      subtotalCentavos: serializer.fromJson<int>(json['subtotalCentavos']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'ventaId': serializer.toJson<String>(ventaId),
      'clasificacionId': serializer.toJson<String>(clasificacionId),
      'cantidadCajas': serializer.toJson<int>(cantidadCajas),
      'precioUnitarioCentavos': serializer.toJson<int>(precioUnitarioCentavos),
      'subtotalCentavos': serializer.toJson<int>(subtotalCentavos),
    };
  }

  VentaDetalleRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? ventaId,
    String? clasificacionId,
    int? cantidadCajas,
    int? precioUnitarioCentavos,
    int? subtotalCentavos,
  }) => VentaDetalleRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    ventaId: ventaId ?? this.ventaId,
    clasificacionId: clasificacionId ?? this.clasificacionId,
    cantidadCajas: cantidadCajas ?? this.cantidadCajas,
    precioUnitarioCentavos:
        precioUnitarioCentavos ?? this.precioUnitarioCentavos,
    subtotalCentavos: subtotalCentavos ?? this.subtotalCentavos,
  );
  VentaDetalleRow copyWithCompanion(VentaDetallesCompanion data) {
    return VentaDetalleRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      ventaId: data.ventaId.present ? data.ventaId.value : this.ventaId,
      clasificacionId: data.clasificacionId.present
          ? data.clasificacionId.value
          : this.clasificacionId,
      cantidadCajas: data.cantidadCajas.present
          ? data.cantidadCajas.value
          : this.cantidadCajas,
      precioUnitarioCentavos: data.precioUnitarioCentavos.present
          ? data.precioUnitarioCentavos.value
          : this.precioUnitarioCentavos,
      subtotalCentavos: data.subtotalCentavos.present
          ? data.subtotalCentavos.value
          : this.subtotalCentavos,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VentaDetalleRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('ventaId: $ventaId, ')
          ..write('clasificacionId: $clasificacionId, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('precioUnitarioCentavos: $precioUnitarioCentavos, ')
          ..write('subtotalCentavos: $subtotalCentavos')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    ventaId,
    clasificacionId,
    cantidadCajas,
    precioUnitarioCentavos,
    subtotalCentavos,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VentaDetalleRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.ventaId == this.ventaId &&
          other.clasificacionId == this.clasificacionId &&
          other.cantidadCajas == this.cantidadCajas &&
          other.precioUnitarioCentavos == this.precioUnitarioCentavos &&
          other.subtotalCentavos == this.subtotalCentavos);
}

class VentaDetallesCompanion extends UpdateCompanion<VentaDetalleRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> ventaId;
  final Value<String> clasificacionId;
  final Value<int> cantidadCajas;
  final Value<int> precioUnitarioCentavos;
  final Value<int> subtotalCentavos;
  final Value<int> rowid;
  const VentaDetallesCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.ventaId = const Value.absent(),
    this.clasificacionId = const Value.absent(),
    this.cantidadCajas = const Value.absent(),
    this.precioUnitarioCentavos = const Value.absent(),
    this.subtotalCentavos = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VentaDetallesCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String ventaId,
    required String clasificacionId,
    required int cantidadCajas,
    required int precioUnitarioCentavos,
    required int subtotalCentavos,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       ventaId = Value(ventaId),
       clasificacionId = Value(clasificacionId),
       cantidadCajas = Value(cantidadCajas),
       precioUnitarioCentavos = Value(precioUnitarioCentavos),
       subtotalCentavos = Value(subtotalCentavos);
  static Insertable<VentaDetalleRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? ventaId,
    Expression<String>? clasificacionId,
    Expression<int>? cantidadCajas,
    Expression<int>? precioUnitarioCentavos,
    Expression<int>? subtotalCentavos,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (ventaId != null) 'venta_id': ventaId,
      if (clasificacionId != null) 'clasificacion_id': clasificacionId,
      if (cantidadCajas != null) 'cantidad_cajas': cantidadCajas,
      if (precioUnitarioCentavos != null)
        'precio_unitario_centavos': precioUnitarioCentavos,
      if (subtotalCentavos != null) 'subtotal_centavos': subtotalCentavos,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VentaDetallesCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? ventaId,
    Value<String>? clasificacionId,
    Value<int>? cantidadCajas,
    Value<int>? precioUnitarioCentavos,
    Value<int>? subtotalCentavos,
    Value<int>? rowid,
  }) {
    return VentaDetallesCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      ventaId: ventaId ?? this.ventaId,
      clasificacionId: clasificacionId ?? this.clasificacionId,
      cantidadCajas: cantidadCajas ?? this.cantidadCajas,
      precioUnitarioCentavos:
          precioUnitarioCentavos ?? this.precioUnitarioCentavos,
      subtotalCentavos: subtotalCentavos ?? this.subtotalCentavos,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (ventaId.present) {
      map['venta_id'] = Variable<String>(ventaId.value);
    }
    if (clasificacionId.present) {
      map['clasificacion_id'] = Variable<String>(clasificacionId.value);
    }
    if (cantidadCajas.present) {
      map['cantidad_cajas'] = Variable<int>(cantidadCajas.value);
    }
    if (precioUnitarioCentavos.present) {
      map['precio_unitario_centavos'] = Variable<int>(
        precioUnitarioCentavos.value,
      );
    }
    if (subtotalCentavos.present) {
      map['subtotal_centavos'] = Variable<int>(subtotalCentavos.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VentaDetallesCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('ventaId: $ventaId, ')
          ..write('clasificacionId: $clasificacionId, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('precioUnitarioCentavos: $precioUnitarioCentavos, ')
          ..write('subtotalCentavos: $subtotalCentavos, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MermasTable extends Mermas with TableInfo<$MermasTable, MermaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MermasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loteIdMeta = const VerificationMeta('loteId');
  @override
  late final GeneratedColumn<String> loteId = GeneratedColumn<String>(
    'lote_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes (id)',
    ),
  );
  static const VerificationMeta _clasificacionIdMeta = const VerificationMeta(
    'clasificacionId',
  );
  @override
  late final GeneratedColumn<String> clasificacionId = GeneratedColumn<String>(
    'clasificacion_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clasificaciones (id)',
    ),
  );
  static const VerificationMeta _cantidadCajasMeta = const VerificationMeta(
    'cantidadCajas',
  );
  @override
  late final GeneratedColumn<int> cantidadCajas = GeneratedColumn<int>(
    'cantidad_cajas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    loteId,
    clasificacionId,
    cantidadCajas,
    motivo,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mermas';
  @override
  VerificationContext validateIntegrity(
    Insertable<MermaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('lote_id')) {
      context.handle(
        _loteIdMeta,
        loteId.isAcceptableOrUnknown(data['lote_id']!, _loteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loteIdMeta);
    }
    if (data.containsKey('clasificacion_id')) {
      context.handle(
        _clasificacionIdMeta,
        clasificacionId.isAcceptableOrUnknown(
          data['clasificacion_id']!,
          _clasificacionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clasificacionIdMeta);
    }
    if (data.containsKey('cantidad_cajas')) {
      context.handle(
        _cantidadCajasMeta,
        cantidadCajas.isAcceptableOrUnknown(
          data['cantidad_cajas']!,
          _cantidadCajasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cantidadCajasMeta);
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MermaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MermaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      loteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_id'],
      )!,
      clasificacionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clasificacion_id'],
      )!,
      cantidadCajas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad_cajas'],
      )!,
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $MermasTable createAlias(String alias) {
    return $MermasTable(attachedDatabase, alias);
  }
}

class MermaRow extends DataClass implements Insertable<MermaRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String loteId;
  final String clasificacionId;
  final int cantidadCajas;
  final String? motivo;
  final DateTime fecha;
  const MermaRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.loteId,
    required this.clasificacionId,
    required this.cantidadCajas,
    this.motivo,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['lote_id'] = Variable<String>(loteId);
    map['clasificacion_id'] = Variable<String>(clasificacionId);
    map['cantidad_cajas'] = Variable<int>(cantidadCajas);
    if (!nullToAbsent || motivo != null) {
      map['motivo'] = Variable<String>(motivo);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  MermasCompanion toCompanion(bool nullToAbsent) {
    return MermasCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      loteId: Value(loteId),
      clasificacionId: Value(clasificacionId),
      cantidadCajas: Value(cantidadCajas),
      motivo: motivo == null && nullToAbsent
          ? const Value.absent()
          : Value(motivo),
      fecha: Value(fecha),
    );
  }

  factory MermaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MermaRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      loteId: serializer.fromJson<String>(json['loteId']),
      clasificacionId: serializer.fromJson<String>(json['clasificacionId']),
      cantidadCajas: serializer.fromJson<int>(json['cantidadCajas']),
      motivo: serializer.fromJson<String?>(json['motivo']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'loteId': serializer.toJson<String>(loteId),
      'clasificacionId': serializer.toJson<String>(clasificacionId),
      'cantidadCajas': serializer.toJson<int>(cantidadCajas),
      'motivo': serializer.toJson<String?>(motivo),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  MermaRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? loteId,
    String? clasificacionId,
    int? cantidadCajas,
    Value<String?> motivo = const Value.absent(),
    DateTime? fecha,
  }) => MermaRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    loteId: loteId ?? this.loteId,
    clasificacionId: clasificacionId ?? this.clasificacionId,
    cantidadCajas: cantidadCajas ?? this.cantidadCajas,
    motivo: motivo.present ? motivo.value : this.motivo,
    fecha: fecha ?? this.fecha,
  );
  MermaRow copyWithCompanion(MermasCompanion data) {
    return MermaRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      loteId: data.loteId.present ? data.loteId.value : this.loteId,
      clasificacionId: data.clasificacionId.present
          ? data.clasificacionId.value
          : this.clasificacionId,
      cantidadCajas: data.cantidadCajas.present
          ? data.cantidadCajas.value
          : this.cantidadCajas,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MermaRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('loteId: $loteId, ')
          ..write('clasificacionId: $clasificacionId, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    loteId,
    clasificacionId,
    cantidadCajas,
    motivo,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MermaRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.loteId == this.loteId &&
          other.clasificacionId == this.clasificacionId &&
          other.cantidadCajas == this.cantidadCajas &&
          other.motivo == this.motivo &&
          other.fecha == this.fecha);
}

class MermasCompanion extends UpdateCompanion<MermaRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> loteId;
  final Value<String> clasificacionId;
  final Value<int> cantidadCajas;
  final Value<String?> motivo;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const MermasCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.loteId = const Value.absent(),
    this.clasificacionId = const Value.absent(),
    this.cantidadCajas = const Value.absent(),
    this.motivo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MermasCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String loteId,
    required String clasificacionId,
    required int cantidadCajas,
    this.motivo = const Value.absent(),
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       loteId = Value(loteId),
       clasificacionId = Value(clasificacionId),
       cantidadCajas = Value(cantidadCajas),
       fecha = Value(fecha);
  static Insertable<MermaRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? loteId,
    Expression<String>? clasificacionId,
    Expression<int>? cantidadCajas,
    Expression<String>? motivo,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (loteId != null) 'lote_id': loteId,
      if (clasificacionId != null) 'clasificacion_id': clasificacionId,
      if (cantidadCajas != null) 'cantidad_cajas': cantidadCajas,
      if (motivo != null) 'motivo': motivo,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MermasCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? loteId,
    Value<String>? clasificacionId,
    Value<int>? cantidadCajas,
    Value<String?>? motivo,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return MermasCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      loteId: loteId ?? this.loteId,
      clasificacionId: clasificacionId ?? this.clasificacionId,
      cantidadCajas: cantidadCajas ?? this.cantidadCajas,
      motivo: motivo ?? this.motivo,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (loteId.present) {
      map['lote_id'] = Variable<String>(loteId.value);
    }
    if (clasificacionId.present) {
      map['clasificacion_id'] = Variable<String>(clasificacionId.value);
    }
    if (cantidadCajas.present) {
      map['cantidad_cajas'] = Variable<int>(cantidadCajas.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MermasCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('loteId: $loteId, ')
          ..write('clasificacionId: $clasificacionId, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovimientosCajaTable extends MovimientosCaja
    with TableInfo<$MovimientosCajaTable, MovimientoCajaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovimientosCajaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoMovimientoMeta = const VerificationMeta(
    'tipoMovimiento',
  );
  @override
  late final GeneratedColumn<String> tipoMovimiento = GeneratedColumn<String>(
    'tipo_movimiento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<int> cantidad = GeneratedColumn<int>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenciaTipoMeta = const VerificationMeta(
    'referenciaTipo',
  );
  @override
  late final GeneratedColumn<String> referenciaTipo = GeneratedColumn<String>(
    'referencia_tipo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenciaIdMeta = const VerificationMeta(
    'referenciaId',
  );
  @override
  late final GeneratedColumn<String> referenciaId = GeneratedColumn<String>(
    'referencia_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    tipoMovimiento,
    cantidad,
    fecha,
    referenciaTipo,
    referenciaId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movimientos_caja';
  @override
  VerificationContext validateIntegrity(
    Insertable<MovimientoCajaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('tipo_movimiento')) {
      context.handle(
        _tipoMovimientoMeta,
        tipoMovimiento.isAcceptableOrUnknown(
          data['tipo_movimiento']!,
          _tipoMovimientoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoMovimientoMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('referencia_tipo')) {
      context.handle(
        _referenciaTipoMeta,
        referenciaTipo.isAcceptableOrUnknown(
          data['referencia_tipo']!,
          _referenciaTipoMeta,
        ),
      );
    }
    if (data.containsKey('referencia_id')) {
      context.handle(
        _referenciaIdMeta,
        referenciaId.isAcceptableOrUnknown(
          data['referencia_id']!,
          _referenciaIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MovimientoCajaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovimientoCajaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      tipoMovimiento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_movimiento'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      referenciaTipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}referencia_tipo'],
      ),
      referenciaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}referencia_id'],
      ),
    );
  }

  @override
  $MovimientosCajaTable createAlias(String alias) {
    return $MovimientosCajaTable(attachedDatabase, alias);
  }
}

class MovimientoCajaRow extends DataClass
    implements Insertable<MovimientoCajaRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String tipoMovimiento;
  final int cantidad;
  final DateTime fecha;
  final String? referenciaTipo;
  final String? referenciaId;
  const MovimientoCajaRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.tipoMovimiento,
    required this.cantidad,
    required this.fecha,
    this.referenciaTipo,
    this.referenciaId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['tipo_movimiento'] = Variable<String>(tipoMovimiento);
    map['cantidad'] = Variable<int>(cantidad);
    map['fecha'] = Variable<DateTime>(fecha);
    if (!nullToAbsent || referenciaTipo != null) {
      map['referencia_tipo'] = Variable<String>(referenciaTipo);
    }
    if (!nullToAbsent || referenciaId != null) {
      map['referencia_id'] = Variable<String>(referenciaId);
    }
    return map;
  }

  MovimientosCajaCompanion toCompanion(bool nullToAbsent) {
    return MovimientosCajaCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      tipoMovimiento: Value(tipoMovimiento),
      cantidad: Value(cantidad),
      fecha: Value(fecha),
      referenciaTipo: referenciaTipo == null && nullToAbsent
          ? const Value.absent()
          : Value(referenciaTipo),
      referenciaId: referenciaId == null && nullToAbsent
          ? const Value.absent()
          : Value(referenciaId),
    );
  }

  factory MovimientoCajaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovimientoCajaRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      tipoMovimiento: serializer.fromJson<String>(json['tipoMovimiento']),
      cantidad: serializer.fromJson<int>(json['cantidad']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      referenciaTipo: serializer.fromJson<String?>(json['referenciaTipo']),
      referenciaId: serializer.fromJson<String?>(json['referenciaId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'tipoMovimiento': serializer.toJson<String>(tipoMovimiento),
      'cantidad': serializer.toJson<int>(cantidad),
      'fecha': serializer.toJson<DateTime>(fecha),
      'referenciaTipo': serializer.toJson<String?>(referenciaTipo),
      'referenciaId': serializer.toJson<String?>(referenciaId),
    };
  }

  MovimientoCajaRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? tipoMovimiento,
    int? cantidad,
    DateTime? fecha,
    Value<String?> referenciaTipo = const Value.absent(),
    Value<String?> referenciaId = const Value.absent(),
  }) => MovimientoCajaRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    tipoMovimiento: tipoMovimiento ?? this.tipoMovimiento,
    cantidad: cantidad ?? this.cantidad,
    fecha: fecha ?? this.fecha,
    referenciaTipo: referenciaTipo.present
        ? referenciaTipo.value
        : this.referenciaTipo,
    referenciaId: referenciaId.present ? referenciaId.value : this.referenciaId,
  );
  MovimientoCajaRow copyWithCompanion(MovimientosCajaCompanion data) {
    return MovimientoCajaRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      tipoMovimiento: data.tipoMovimiento.present
          ? data.tipoMovimiento.value
          : this.tipoMovimiento,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      referenciaTipo: data.referenciaTipo.present
          ? data.referenciaTipo.value
          : this.referenciaTipo,
      referenciaId: data.referenciaId.present
          ? data.referenciaId.value
          : this.referenciaId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovimientoCajaRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('tipoMovimiento: $tipoMovimiento, ')
          ..write('cantidad: $cantidad, ')
          ..write('fecha: $fecha, ')
          ..write('referenciaTipo: $referenciaTipo, ')
          ..write('referenciaId: $referenciaId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    tipoMovimiento,
    cantidad,
    fecha,
    referenciaTipo,
    referenciaId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovimientoCajaRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.tipoMovimiento == this.tipoMovimiento &&
          other.cantidad == this.cantidad &&
          other.fecha == this.fecha &&
          other.referenciaTipo == this.referenciaTipo &&
          other.referenciaId == this.referenciaId);
}

class MovimientosCajaCompanion extends UpdateCompanion<MovimientoCajaRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> tipoMovimiento;
  final Value<int> cantidad;
  final Value<DateTime> fecha;
  final Value<String?> referenciaTipo;
  final Value<String?> referenciaId;
  final Value<int> rowid;
  const MovimientosCajaCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.tipoMovimiento = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.fecha = const Value.absent(),
    this.referenciaTipo = const Value.absent(),
    this.referenciaId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovimientosCajaCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String tipoMovimiento,
    required int cantidad,
    required DateTime fecha,
    this.referenciaTipo = const Value.absent(),
    this.referenciaId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       tipoMovimiento = Value(tipoMovimiento),
       cantidad = Value(cantidad),
       fecha = Value(fecha);
  static Insertable<MovimientoCajaRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? tipoMovimiento,
    Expression<int>? cantidad,
    Expression<DateTime>? fecha,
    Expression<String>? referenciaTipo,
    Expression<String>? referenciaId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (tipoMovimiento != null) 'tipo_movimiento': tipoMovimiento,
      if (cantidad != null) 'cantidad': cantidad,
      if (fecha != null) 'fecha': fecha,
      if (referenciaTipo != null) 'referencia_tipo': referenciaTipo,
      if (referenciaId != null) 'referencia_id': referenciaId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovimientosCajaCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? tipoMovimiento,
    Value<int>? cantidad,
    Value<DateTime>? fecha,
    Value<String?>? referenciaTipo,
    Value<String?>? referenciaId,
    Value<int>? rowid,
  }) {
    return MovimientosCajaCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      tipoMovimiento: tipoMovimiento ?? this.tipoMovimiento,
      cantidad: cantidad ?? this.cantidad,
      fecha: fecha ?? this.fecha,
      referenciaTipo: referenciaTipo ?? this.referenciaTipo,
      referenciaId: referenciaId ?? this.referenciaId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (tipoMovimiento.present) {
      map['tipo_movimiento'] = Variable<String>(tipoMovimiento.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<int>(cantidad.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (referenciaTipo.present) {
      map['referencia_tipo'] = Variable<String>(referenciaTipo.value);
    }
    if (referenciaId.present) {
      map['referencia_id'] = Variable<String>(referenciaId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovimientosCajaCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('tipoMovimiento: $tipoMovimiento, ')
          ..write('cantidad: $cantidad, ')
          ..write('fecha: $fecha, ')
          ..write('referenciaTipo: $referenciaTipo, ')
          ..write('referenciaId: $referenciaId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GastosTable extends Gastos with TableInfo<$GastosTable, GastoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GastosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<String> categoriaId = GeneratedColumn<String>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias_gasto (id)',
    ),
  );
  static const VerificationMeta _sectorIdMeta = const VerificationMeta(
    'sectorId',
  );
  @override
  late final GeneratedColumn<String> sectorId = GeneratedColumn<String>(
    'sector_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sectores (id)',
    ),
  );
  static const VerificationMeta _loteIdMeta = const VerificationMeta('loteId');
  @override
  late final GeneratedColumn<String> loteId = GeneratedColumn<String>(
    'lote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes (id)',
    ),
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _montoCentavosMeta = const VerificationMeta(
    'montoCentavos',
  );
  @override
  late final GeneratedColumn<int> montoCentavos = GeneratedColumn<int>(
    'monto_centavos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    categoriaId,
    sectorId,
    loteId,
    descripcion,
    montoCentavos,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gastos';
  @override
  VerificationContext validateIntegrity(
    Insertable<GastoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('sector_id')) {
      context.handle(
        _sectorIdMeta,
        sectorId.isAcceptableOrUnknown(data['sector_id']!, _sectorIdMeta),
      );
    }
    if (data.containsKey('lote_id')) {
      context.handle(
        _loteIdMeta,
        loteId.isAcceptableOrUnknown(data['lote_id']!, _loteIdMeta),
      );
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('monto_centavos')) {
      context.handle(
        _montoCentavosMeta,
        montoCentavos.isAcceptableOrUnknown(
          data['monto_centavos']!,
          _montoCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoCentavosMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GastoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GastoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria_id'],
      )!,
      sectorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sector_id'],
      ),
      loteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_id'],
      ),
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      ),
      montoCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_centavos'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $GastosTable createAlias(String alias) {
    return $GastosTable(attachedDatabase, alias);
  }
}

class GastoRow extends DataClass implements Insertable<GastoRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String categoriaId;
  final String? sectorId;
  final String? loteId;
  final String? descripcion;
  final int montoCentavos;
  final DateTime fecha;
  const GastoRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.categoriaId,
    this.sectorId,
    this.loteId,
    this.descripcion,
    required this.montoCentavos,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['categoria_id'] = Variable<String>(categoriaId);
    if (!nullToAbsent || sectorId != null) {
      map['sector_id'] = Variable<String>(sectorId);
    }
    if (!nullToAbsent || loteId != null) {
      map['lote_id'] = Variable<String>(loteId);
    }
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    map['monto_centavos'] = Variable<int>(montoCentavos);
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  GastosCompanion toCompanion(bool nullToAbsent) {
    return GastosCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      categoriaId: Value(categoriaId),
      sectorId: sectorId == null && nullToAbsent
          ? const Value.absent()
          : Value(sectorId),
      loteId: loteId == null && nullToAbsent
          ? const Value.absent()
          : Value(loteId),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      montoCentavos: Value(montoCentavos),
      fecha: Value(fecha),
    );
  }

  factory GastoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GastoRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      categoriaId: serializer.fromJson<String>(json['categoriaId']),
      sectorId: serializer.fromJson<String?>(json['sectorId']),
      loteId: serializer.fromJson<String?>(json['loteId']),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      montoCentavos: serializer.fromJson<int>(json['montoCentavos']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'categoriaId': serializer.toJson<String>(categoriaId),
      'sectorId': serializer.toJson<String?>(sectorId),
      'loteId': serializer.toJson<String?>(loteId),
      'descripcion': serializer.toJson<String?>(descripcion),
      'montoCentavos': serializer.toJson<int>(montoCentavos),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  GastoRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? categoriaId,
    Value<String?> sectorId = const Value.absent(),
    Value<String?> loteId = const Value.absent(),
    Value<String?> descripcion = const Value.absent(),
    int? montoCentavos,
    DateTime? fecha,
  }) => GastoRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    categoriaId: categoriaId ?? this.categoriaId,
    sectorId: sectorId.present ? sectorId.value : this.sectorId,
    loteId: loteId.present ? loteId.value : this.loteId,
    descripcion: descripcion.present ? descripcion.value : this.descripcion,
    montoCentavos: montoCentavos ?? this.montoCentavos,
    fecha: fecha ?? this.fecha,
  );
  GastoRow copyWithCompanion(GastosCompanion data) {
    return GastoRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      sectorId: data.sectorId.present ? data.sectorId.value : this.sectorId,
      loteId: data.loteId.present ? data.loteId.value : this.loteId,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      montoCentavos: data.montoCentavos.present
          ? data.montoCentavos.value
          : this.montoCentavos,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GastoRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('sectorId: $sectorId, ')
          ..write('loteId: $loteId, ')
          ..write('descripcion: $descripcion, ')
          ..write('montoCentavos: $montoCentavos, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    categoriaId,
    sectorId,
    loteId,
    descripcion,
    montoCentavos,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GastoRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.categoriaId == this.categoriaId &&
          other.sectorId == this.sectorId &&
          other.loteId == this.loteId &&
          other.descripcion == this.descripcion &&
          other.montoCentavos == this.montoCentavos &&
          other.fecha == this.fecha);
}

class GastosCompanion extends UpdateCompanion<GastoRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> categoriaId;
  final Value<String?> sectorId;
  final Value<String?> loteId;
  final Value<String?> descripcion;
  final Value<int> montoCentavos;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const GastosCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.sectorId = const Value.absent(),
    this.loteId = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.montoCentavos = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GastosCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String categoriaId,
    this.sectorId = const Value.absent(),
    this.loteId = const Value.absent(),
    this.descripcion = const Value.absent(),
    required int montoCentavos,
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       categoriaId = Value(categoriaId),
       montoCentavos = Value(montoCentavos),
       fecha = Value(fecha);
  static Insertable<GastoRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? categoriaId,
    Expression<String>? sectorId,
    Expression<String>? loteId,
    Expression<String>? descripcion,
    Expression<int>? montoCentavos,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (sectorId != null) 'sector_id': sectorId,
      if (loteId != null) 'lote_id': loteId,
      if (descripcion != null) 'descripcion': descripcion,
      if (montoCentavos != null) 'monto_centavos': montoCentavos,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GastosCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? categoriaId,
    Value<String?>? sectorId,
    Value<String?>? loteId,
    Value<String?>? descripcion,
    Value<int>? montoCentavos,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return GastosCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      categoriaId: categoriaId ?? this.categoriaId,
      sectorId: sectorId ?? this.sectorId,
      loteId: loteId ?? this.loteId,
      descripcion: descripcion ?? this.descripcion,
      montoCentavos: montoCentavos ?? this.montoCentavos,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<String>(categoriaId.value);
    }
    if (sectorId.present) {
      map['sector_id'] = Variable<String>(sectorId.value);
    }
    if (loteId.present) {
      map['lote_id'] = Variable<String>(loteId.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (montoCentavos.present) {
      map['monto_centavos'] = Variable<int>(montoCentavos.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GastosCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('sectorId: $sectorId, ')
          ..write('loteId: $loteId, ')
          ..write('descripcion: $descripcion, ')
          ..write('montoCentavos: $montoCentavos, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnulacionesGastoTable extends AnulacionesGasto
    with TableInfo<$AnulacionesGastoTable, AnulacionGastoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnulacionesGastoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gastoIdMeta = const VerificationMeta(
    'gastoId',
  );
  @override
  late final GeneratedColumn<String> gastoId = GeneratedColumn<String>(
    'gasto_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES gastos (id)',
    ),
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    gastoId,
    motivo,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anulaciones_gasto';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnulacionGastoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('gasto_id')) {
      context.handle(
        _gastoIdMeta,
        gastoId.isAcceptableOrUnknown(data['gasto_id']!, _gastoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gastoIdMeta);
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnulacionGastoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnulacionGastoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      gastoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gasto_id'],
      )!,
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $AnulacionesGastoTable createAlias(String alias) {
    return $AnulacionesGastoTable(attachedDatabase, alias);
  }
}

class AnulacionGastoRow extends DataClass
    implements Insertable<AnulacionGastoRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String gastoId;
  final String? motivo;
  final DateTime fecha;
  const AnulacionGastoRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.gastoId,
    this.motivo,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['gasto_id'] = Variable<String>(gastoId);
    if (!nullToAbsent || motivo != null) {
      map['motivo'] = Variable<String>(motivo);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  AnulacionesGastoCompanion toCompanion(bool nullToAbsent) {
    return AnulacionesGastoCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      gastoId: Value(gastoId),
      motivo: motivo == null && nullToAbsent
          ? const Value.absent()
          : Value(motivo),
      fecha: Value(fecha),
    );
  }

  factory AnulacionGastoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnulacionGastoRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      gastoId: serializer.fromJson<String>(json['gastoId']),
      motivo: serializer.fromJson<String?>(json['motivo']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'gastoId': serializer.toJson<String>(gastoId),
      'motivo': serializer.toJson<String?>(motivo),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  AnulacionGastoRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? gastoId,
    Value<String?> motivo = const Value.absent(),
    DateTime? fecha,
  }) => AnulacionGastoRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    gastoId: gastoId ?? this.gastoId,
    motivo: motivo.present ? motivo.value : this.motivo,
    fecha: fecha ?? this.fecha,
  );
  AnulacionGastoRow copyWithCompanion(AnulacionesGastoCompanion data) {
    return AnulacionGastoRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      gastoId: data.gastoId.present ? data.gastoId.value : this.gastoId,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnulacionGastoRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('gastoId: $gastoId, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    gastoId,
    motivo,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnulacionGastoRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.gastoId == this.gastoId &&
          other.motivo == this.motivo &&
          other.fecha == this.fecha);
}

class AnulacionesGastoCompanion extends UpdateCompanion<AnulacionGastoRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> gastoId;
  final Value<String?> motivo;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const AnulacionesGastoCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.gastoId = const Value.absent(),
    this.motivo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnulacionesGastoCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String gastoId,
    this.motivo = const Value.absent(),
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       gastoId = Value(gastoId),
       fecha = Value(fecha);
  static Insertable<AnulacionGastoRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? gastoId,
    Expression<String>? motivo,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (gastoId != null) 'gasto_id': gastoId,
      if (motivo != null) 'motivo': motivo,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnulacionesGastoCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? gastoId,
    Value<String?>? motivo,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return AnulacionesGastoCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      gastoId: gastoId ?? this.gastoId,
      motivo: motivo ?? this.motivo,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (gastoId.present) {
      map['gasto_id'] = Variable<String>(gastoId.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnulacionesGastoCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('gastoId: $gastoId, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PagosManoObraTable extends PagosManoObra
    with TableInfo<$PagosManoObraTable, PagoManoObraRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PagosManoObraTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trabajadorIdMeta = const VerificationMeta(
    'trabajadorId',
  );
  @override
  late final GeneratedColumn<String> trabajadorId = GeneratedColumn<String>(
    'trabajador_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trabajadores (id)',
    ),
  );
  static const VerificationMeta _actividadIdMeta = const VerificationMeta(
    'actividadId',
  );
  @override
  late final GeneratedColumn<String> actividadId = GeneratedColumn<String>(
    'actividad_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES actividades (id)',
    ),
  );
  static const VerificationMeta _sectorIdMeta = const VerificationMeta(
    'sectorId',
  );
  @override
  late final GeneratedColumn<String> sectorId = GeneratedColumn<String>(
    'sector_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sectores (id)',
    ),
  );
  static const VerificationMeta _loteIdMeta = const VerificationMeta('loteId');
  @override
  late final GeneratedColumn<String> loteId = GeneratedColumn<String>(
    'lote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes (id)',
    ),
  );
  static const VerificationMeta _modalidadMeta = const VerificationMeta(
    'modalidad',
  );
  @override
  late final GeneratedColumn<String> modalidad = GeneratedColumn<String>(
    'modalidad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<double> cantidad = GeneratedColumn<double>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorUnitarioCentavosMeta =
      const VerificationMeta('valorUnitarioCentavos');
  @override
  late final GeneratedColumn<int> valorUnitarioCentavos = GeneratedColumn<int>(
    'valor_unitario_centavos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoTotalCentavosMeta =
      const VerificationMeta('montoTotalCentavos');
  @override
  late final GeneratedColumn<int> montoTotalCentavos = GeneratedColumn<int>(
    'monto_total_centavos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    trabajadorId,
    actividadId,
    sectorId,
    loteId,
    modalidad,
    cantidad,
    valorUnitarioCentavos,
    montoTotalCentavos,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pagos_mano_obra';
  @override
  VerificationContext validateIntegrity(
    Insertable<PagoManoObraRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('trabajador_id')) {
      context.handle(
        _trabajadorIdMeta,
        trabajadorId.isAcceptableOrUnknown(
          data['trabajador_id']!,
          _trabajadorIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trabajadorIdMeta);
    }
    if (data.containsKey('actividad_id')) {
      context.handle(
        _actividadIdMeta,
        actividadId.isAcceptableOrUnknown(
          data['actividad_id']!,
          _actividadIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actividadIdMeta);
    }
    if (data.containsKey('sector_id')) {
      context.handle(
        _sectorIdMeta,
        sectorId.isAcceptableOrUnknown(data['sector_id']!, _sectorIdMeta),
      );
    }
    if (data.containsKey('lote_id')) {
      context.handle(
        _loteIdMeta,
        loteId.isAcceptableOrUnknown(data['lote_id']!, _loteIdMeta),
      );
    }
    if (data.containsKey('modalidad')) {
      context.handle(
        _modalidadMeta,
        modalidad.isAcceptableOrUnknown(data['modalidad']!, _modalidadMeta),
      );
    } else if (isInserting) {
      context.missing(_modalidadMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('valor_unitario_centavos')) {
      context.handle(
        _valorUnitarioCentavosMeta,
        valorUnitarioCentavos.isAcceptableOrUnknown(
          data['valor_unitario_centavos']!,
          _valorUnitarioCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_valorUnitarioCentavosMeta);
    }
    if (data.containsKey('monto_total_centavos')) {
      context.handle(
        _montoTotalCentavosMeta,
        montoTotalCentavos.isAcceptableOrUnknown(
          data['monto_total_centavos']!,
          _montoTotalCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoTotalCentavosMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PagoManoObraRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PagoManoObraRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      trabajadorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trabajador_id'],
      )!,
      actividadId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actividad_id'],
      )!,
      sectorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sector_id'],
      ),
      loteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_id'],
      ),
      modalidad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modalidad'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cantidad'],
      )!,
      valorUnitarioCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}valor_unitario_centavos'],
      )!,
      montoTotalCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_total_centavos'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $PagosManoObraTable createAlias(String alias) {
    return $PagosManoObraTable(attachedDatabase, alias);
  }
}

class PagoManoObraRow extends DataClass implements Insertable<PagoManoObraRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String trabajadorId;
  final String actividadId;
  final String? sectorId;
  final String? loteId;
  final String modalidad;
  final double cantidad;
  final int valorUnitarioCentavos;
  final int montoTotalCentavos;
  final DateTime fecha;
  const PagoManoObraRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.trabajadorId,
    required this.actividadId,
    this.sectorId,
    this.loteId,
    required this.modalidad,
    required this.cantidad,
    required this.valorUnitarioCentavos,
    required this.montoTotalCentavos,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['trabajador_id'] = Variable<String>(trabajadorId);
    map['actividad_id'] = Variable<String>(actividadId);
    if (!nullToAbsent || sectorId != null) {
      map['sector_id'] = Variable<String>(sectorId);
    }
    if (!nullToAbsent || loteId != null) {
      map['lote_id'] = Variable<String>(loteId);
    }
    map['modalidad'] = Variable<String>(modalidad);
    map['cantidad'] = Variable<double>(cantidad);
    map['valor_unitario_centavos'] = Variable<int>(valorUnitarioCentavos);
    map['monto_total_centavos'] = Variable<int>(montoTotalCentavos);
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  PagosManoObraCompanion toCompanion(bool nullToAbsent) {
    return PagosManoObraCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      trabajadorId: Value(trabajadorId),
      actividadId: Value(actividadId),
      sectorId: sectorId == null && nullToAbsent
          ? const Value.absent()
          : Value(sectorId),
      loteId: loteId == null && nullToAbsent
          ? const Value.absent()
          : Value(loteId),
      modalidad: Value(modalidad),
      cantidad: Value(cantidad),
      valorUnitarioCentavos: Value(valorUnitarioCentavos),
      montoTotalCentavos: Value(montoTotalCentavos),
      fecha: Value(fecha),
    );
  }

  factory PagoManoObraRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PagoManoObraRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      trabajadorId: serializer.fromJson<String>(json['trabajadorId']),
      actividadId: serializer.fromJson<String>(json['actividadId']),
      sectorId: serializer.fromJson<String?>(json['sectorId']),
      loteId: serializer.fromJson<String?>(json['loteId']),
      modalidad: serializer.fromJson<String>(json['modalidad']),
      cantidad: serializer.fromJson<double>(json['cantidad']),
      valorUnitarioCentavos: serializer.fromJson<int>(
        json['valorUnitarioCentavos'],
      ),
      montoTotalCentavos: serializer.fromJson<int>(json['montoTotalCentavos']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'trabajadorId': serializer.toJson<String>(trabajadorId),
      'actividadId': serializer.toJson<String>(actividadId),
      'sectorId': serializer.toJson<String?>(sectorId),
      'loteId': serializer.toJson<String?>(loteId),
      'modalidad': serializer.toJson<String>(modalidad),
      'cantidad': serializer.toJson<double>(cantidad),
      'valorUnitarioCentavos': serializer.toJson<int>(valorUnitarioCentavos),
      'montoTotalCentavos': serializer.toJson<int>(montoTotalCentavos),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  PagoManoObraRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? trabajadorId,
    String? actividadId,
    Value<String?> sectorId = const Value.absent(),
    Value<String?> loteId = const Value.absent(),
    String? modalidad,
    double? cantidad,
    int? valorUnitarioCentavos,
    int? montoTotalCentavos,
    DateTime? fecha,
  }) => PagoManoObraRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    trabajadorId: trabajadorId ?? this.trabajadorId,
    actividadId: actividadId ?? this.actividadId,
    sectorId: sectorId.present ? sectorId.value : this.sectorId,
    loteId: loteId.present ? loteId.value : this.loteId,
    modalidad: modalidad ?? this.modalidad,
    cantidad: cantidad ?? this.cantidad,
    valorUnitarioCentavos: valorUnitarioCentavos ?? this.valorUnitarioCentavos,
    montoTotalCentavos: montoTotalCentavos ?? this.montoTotalCentavos,
    fecha: fecha ?? this.fecha,
  );
  PagoManoObraRow copyWithCompanion(PagosManoObraCompanion data) {
    return PagoManoObraRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      trabajadorId: data.trabajadorId.present
          ? data.trabajadorId.value
          : this.trabajadorId,
      actividadId: data.actividadId.present
          ? data.actividadId.value
          : this.actividadId,
      sectorId: data.sectorId.present ? data.sectorId.value : this.sectorId,
      loteId: data.loteId.present ? data.loteId.value : this.loteId,
      modalidad: data.modalidad.present ? data.modalidad.value : this.modalidad,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      valorUnitarioCentavos: data.valorUnitarioCentavos.present
          ? data.valorUnitarioCentavos.value
          : this.valorUnitarioCentavos,
      montoTotalCentavos: data.montoTotalCentavos.present
          ? data.montoTotalCentavos.value
          : this.montoTotalCentavos,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PagoManoObraRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('trabajadorId: $trabajadorId, ')
          ..write('actividadId: $actividadId, ')
          ..write('sectorId: $sectorId, ')
          ..write('loteId: $loteId, ')
          ..write('modalidad: $modalidad, ')
          ..write('cantidad: $cantidad, ')
          ..write('valorUnitarioCentavos: $valorUnitarioCentavos, ')
          ..write('montoTotalCentavos: $montoTotalCentavos, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    trabajadorId,
    actividadId,
    sectorId,
    loteId,
    modalidad,
    cantidad,
    valorUnitarioCentavos,
    montoTotalCentavos,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PagoManoObraRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.trabajadorId == this.trabajadorId &&
          other.actividadId == this.actividadId &&
          other.sectorId == this.sectorId &&
          other.loteId == this.loteId &&
          other.modalidad == this.modalidad &&
          other.cantidad == this.cantidad &&
          other.valorUnitarioCentavos == this.valorUnitarioCentavos &&
          other.montoTotalCentavos == this.montoTotalCentavos &&
          other.fecha == this.fecha);
}

class PagosManoObraCompanion extends UpdateCompanion<PagoManoObraRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> trabajadorId;
  final Value<String> actividadId;
  final Value<String?> sectorId;
  final Value<String?> loteId;
  final Value<String> modalidad;
  final Value<double> cantidad;
  final Value<int> valorUnitarioCentavos;
  final Value<int> montoTotalCentavos;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const PagosManoObraCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.trabajadorId = const Value.absent(),
    this.actividadId = const Value.absent(),
    this.sectorId = const Value.absent(),
    this.loteId = const Value.absent(),
    this.modalidad = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.valorUnitarioCentavos = const Value.absent(),
    this.montoTotalCentavos = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PagosManoObraCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String trabajadorId,
    required String actividadId,
    this.sectorId = const Value.absent(),
    this.loteId = const Value.absent(),
    required String modalidad,
    required double cantidad,
    required int valorUnitarioCentavos,
    required int montoTotalCentavos,
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       trabajadorId = Value(trabajadorId),
       actividadId = Value(actividadId),
       modalidad = Value(modalidad),
       cantidad = Value(cantidad),
       valorUnitarioCentavos = Value(valorUnitarioCentavos),
       montoTotalCentavos = Value(montoTotalCentavos),
       fecha = Value(fecha);
  static Insertable<PagoManoObraRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? trabajadorId,
    Expression<String>? actividadId,
    Expression<String>? sectorId,
    Expression<String>? loteId,
    Expression<String>? modalidad,
    Expression<double>? cantidad,
    Expression<int>? valorUnitarioCentavos,
    Expression<int>? montoTotalCentavos,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (trabajadorId != null) 'trabajador_id': trabajadorId,
      if (actividadId != null) 'actividad_id': actividadId,
      if (sectorId != null) 'sector_id': sectorId,
      if (loteId != null) 'lote_id': loteId,
      if (modalidad != null) 'modalidad': modalidad,
      if (cantidad != null) 'cantidad': cantidad,
      if (valorUnitarioCentavos != null)
        'valor_unitario_centavos': valorUnitarioCentavos,
      if (montoTotalCentavos != null)
        'monto_total_centavos': montoTotalCentavos,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PagosManoObraCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? trabajadorId,
    Value<String>? actividadId,
    Value<String?>? sectorId,
    Value<String?>? loteId,
    Value<String>? modalidad,
    Value<double>? cantidad,
    Value<int>? valorUnitarioCentavos,
    Value<int>? montoTotalCentavos,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return PagosManoObraCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      trabajadorId: trabajadorId ?? this.trabajadorId,
      actividadId: actividadId ?? this.actividadId,
      sectorId: sectorId ?? this.sectorId,
      loteId: loteId ?? this.loteId,
      modalidad: modalidad ?? this.modalidad,
      cantidad: cantidad ?? this.cantidad,
      valorUnitarioCentavos:
          valorUnitarioCentavos ?? this.valorUnitarioCentavos,
      montoTotalCentavos: montoTotalCentavos ?? this.montoTotalCentavos,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (trabajadorId.present) {
      map['trabajador_id'] = Variable<String>(trabajadorId.value);
    }
    if (actividadId.present) {
      map['actividad_id'] = Variable<String>(actividadId.value);
    }
    if (sectorId.present) {
      map['sector_id'] = Variable<String>(sectorId.value);
    }
    if (loteId.present) {
      map['lote_id'] = Variable<String>(loteId.value);
    }
    if (modalidad.present) {
      map['modalidad'] = Variable<String>(modalidad.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<double>(cantidad.value);
    }
    if (valorUnitarioCentavos.present) {
      map['valor_unitario_centavos'] = Variable<int>(
        valorUnitarioCentavos.value,
      );
    }
    if (montoTotalCentavos.present) {
      map['monto_total_centavos'] = Variable<int>(montoTotalCentavos.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PagosManoObraCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('trabajadorId: $trabajadorId, ')
          ..write('actividadId: $actividadId, ')
          ..write('sectorId: $sectorId, ')
          ..write('loteId: $loteId, ')
          ..write('modalidad: $modalidad, ')
          ..write('cantidad: $cantidad, ')
          ..write('valorUnitarioCentavos: $valorUnitarioCentavos, ')
          ..write('montoTotalCentavos: $montoTotalCentavos, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnulacionesPagoManoObraTable extends AnulacionesPagoManoObra
    with TableInfo<$AnulacionesPagoManoObraTable, AnulacionPagoManoObraRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnulacionesPagoManoObraTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pagoIdMeta = const VerificationMeta('pagoId');
  @override
  late final GeneratedColumn<String> pagoId = GeneratedColumn<String>(
    'pago_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pagos_mano_obra (id)',
    ),
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    pagoId,
    motivo,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anulaciones_pago_mano_obra';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnulacionPagoManoObraRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('pago_id')) {
      context.handle(
        _pagoIdMeta,
        pagoId.isAcceptableOrUnknown(data['pago_id']!, _pagoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pagoIdMeta);
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnulacionPagoManoObraRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnulacionPagoManoObraRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      pagoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pago_id'],
      )!,
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $AnulacionesPagoManoObraTable createAlias(String alias) {
    return $AnulacionesPagoManoObraTable(attachedDatabase, alias);
  }
}

class AnulacionPagoManoObraRow extends DataClass
    implements Insertable<AnulacionPagoManoObraRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String pagoId;
  final String? motivo;
  final DateTime fecha;
  const AnulacionPagoManoObraRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.pagoId,
    this.motivo,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['pago_id'] = Variable<String>(pagoId);
    if (!nullToAbsent || motivo != null) {
      map['motivo'] = Variable<String>(motivo);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  AnulacionesPagoManoObraCompanion toCompanion(bool nullToAbsent) {
    return AnulacionesPagoManoObraCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      pagoId: Value(pagoId),
      motivo: motivo == null && nullToAbsent
          ? const Value.absent()
          : Value(motivo),
      fecha: Value(fecha),
    );
  }

  factory AnulacionPagoManoObraRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnulacionPagoManoObraRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      pagoId: serializer.fromJson<String>(json['pagoId']),
      motivo: serializer.fromJson<String?>(json['motivo']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'pagoId': serializer.toJson<String>(pagoId),
      'motivo': serializer.toJson<String?>(motivo),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  AnulacionPagoManoObraRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? pagoId,
    Value<String?> motivo = const Value.absent(),
    DateTime? fecha,
  }) => AnulacionPagoManoObraRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    pagoId: pagoId ?? this.pagoId,
    motivo: motivo.present ? motivo.value : this.motivo,
    fecha: fecha ?? this.fecha,
  );
  AnulacionPagoManoObraRow copyWithCompanion(
    AnulacionesPagoManoObraCompanion data,
  ) {
    return AnulacionPagoManoObraRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      pagoId: data.pagoId.present ? data.pagoId.value : this.pagoId,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnulacionPagoManoObraRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('pagoId: $pagoId, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    pagoId,
    motivo,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnulacionPagoManoObraRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.pagoId == this.pagoId &&
          other.motivo == this.motivo &&
          other.fecha == this.fecha);
}

class AnulacionesPagoManoObraCompanion
    extends UpdateCompanion<AnulacionPagoManoObraRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> pagoId;
  final Value<String?> motivo;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const AnulacionesPagoManoObraCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.pagoId = const Value.absent(),
    this.motivo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnulacionesPagoManoObraCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String pagoId,
    this.motivo = const Value.absent(),
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       pagoId = Value(pagoId),
       fecha = Value(fecha);
  static Insertable<AnulacionPagoManoObraRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? pagoId,
    Expression<String>? motivo,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (pagoId != null) 'pago_id': pagoId,
      if (motivo != null) 'motivo': motivo,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnulacionesPagoManoObraCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? pagoId,
    Value<String?>? motivo,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return AnulacionesPagoManoObraCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      pagoId: pagoId ?? this.pagoId,
      motivo: motivo ?? this.motivo,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (pagoId.present) {
      map['pago_id'] = Variable<String>(pagoId.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnulacionesPagoManoObraCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('pagoId: $pagoId, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxSyncTable extends OutboxSync
    with TableInfo<$OutboxSyncTable, OutboxSyncRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxSyncTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tablaMeta = const VerificationMeta('tabla');
  @override
  late final GeneratedColumn<String> tabla = GeneratedColumn<String>(
    'tabla',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _registroIdMeta = const VerificationMeta(
    'registroId',
  );
  @override
  late final GeneratedColumn<String> registroId = GeneratedColumn<String>(
    'registro_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operacionMeta = const VerificationMeta(
    'operacion',
  );
  @override
  late final GeneratedColumn<String> operacion = GeneratedColumn<String>(
    'operacion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _intentosMeta = const VerificationMeta(
    'intentos',
  );
  @override
  late final GeneratedColumn<int> intentos = GeneratedColumn<int>(
    'intentos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ultimoErrorMeta = const VerificationMeta(
    'ultimoError',
  );
  @override
  late final GeneratedColumn<String> ultimoError = GeneratedColumn<String>(
    'ultimo_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tabla,
    registroId,
    operacion,
    payloadJson,
    creadoEn,
    intentos,
    ultimoError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox_sync';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxSyncRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tabla')) {
      context.handle(
        _tablaMeta,
        tabla.isAcceptableOrUnknown(data['tabla']!, _tablaMeta),
      );
    } else if (isInserting) {
      context.missing(_tablaMeta);
    }
    if (data.containsKey('registro_id')) {
      context.handle(
        _registroIdMeta,
        registroId.isAcceptableOrUnknown(data['registro_id']!, _registroIdMeta),
      );
    } else if (isInserting) {
      context.missing(_registroIdMeta);
    }
    if (data.containsKey('operacion')) {
      context.handle(
        _operacionMeta,
        operacion.isAcceptableOrUnknown(data['operacion']!, _operacionMeta),
      );
    } else if (isInserting) {
      context.missing(_operacionMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('intentos')) {
      context.handle(
        _intentosMeta,
        intentos.isAcceptableOrUnknown(data['intentos']!, _intentosMeta),
      );
    }
    if (data.containsKey('ultimo_error')) {
      context.handle(
        _ultimoErrorMeta,
        ultimoError.isAcceptableOrUnknown(
          data['ultimo_error']!,
          _ultimoErrorMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutboxSyncRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxSyncRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tabla: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tabla'],
      )!,
      registroId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registro_id'],
      )!,
      operacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operacion'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      intentos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intentos'],
      )!,
      ultimoError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ultimo_error'],
      ),
    );
  }

  @override
  $OutboxSyncTable createAlias(String alias) {
    return $OutboxSyncTable(attachedDatabase, alias);
  }
}

class OutboxSyncRow extends DataClass implements Insertable<OutboxSyncRow> {
  final String id;
  final String tabla;
  final String registroId;
  final String operacion;
  final String payloadJson;
  final DateTime creadoEn;
  final int intentos;
  final String? ultimoError;
  const OutboxSyncRow({
    required this.id,
    required this.tabla,
    required this.registroId,
    required this.operacion,
    required this.payloadJson,
    required this.creadoEn,
    required this.intentos,
    this.ultimoError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tabla'] = Variable<String>(tabla);
    map['registro_id'] = Variable<String>(registroId);
    map['operacion'] = Variable<String>(operacion);
    map['payload_json'] = Variable<String>(payloadJson);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['intentos'] = Variable<int>(intentos);
    if (!nullToAbsent || ultimoError != null) {
      map['ultimo_error'] = Variable<String>(ultimoError);
    }
    return map;
  }

  OutboxSyncCompanion toCompanion(bool nullToAbsent) {
    return OutboxSyncCompanion(
      id: Value(id),
      tabla: Value(tabla),
      registroId: Value(registroId),
      operacion: Value(operacion),
      payloadJson: Value(payloadJson),
      creadoEn: Value(creadoEn),
      intentos: Value(intentos),
      ultimoError: ultimoError == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimoError),
    );
  }

  factory OutboxSyncRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxSyncRow(
      id: serializer.fromJson<String>(json['id']),
      tabla: serializer.fromJson<String>(json['tabla']),
      registroId: serializer.fromJson<String>(json['registroId']),
      operacion: serializer.fromJson<String>(json['operacion']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      intentos: serializer.fromJson<int>(json['intentos']),
      ultimoError: serializer.fromJson<String?>(json['ultimoError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tabla': serializer.toJson<String>(tabla),
      'registroId': serializer.toJson<String>(registroId),
      'operacion': serializer.toJson<String>(operacion),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'intentos': serializer.toJson<int>(intentos),
      'ultimoError': serializer.toJson<String?>(ultimoError),
    };
  }

  OutboxSyncRow copyWith({
    String? id,
    String? tabla,
    String? registroId,
    String? operacion,
    String? payloadJson,
    DateTime? creadoEn,
    int? intentos,
    Value<String?> ultimoError = const Value.absent(),
  }) => OutboxSyncRow(
    id: id ?? this.id,
    tabla: tabla ?? this.tabla,
    registroId: registroId ?? this.registroId,
    operacion: operacion ?? this.operacion,
    payloadJson: payloadJson ?? this.payloadJson,
    creadoEn: creadoEn ?? this.creadoEn,
    intentos: intentos ?? this.intentos,
    ultimoError: ultimoError.present ? ultimoError.value : this.ultimoError,
  );
  OutboxSyncRow copyWithCompanion(OutboxSyncCompanion data) {
    return OutboxSyncRow(
      id: data.id.present ? data.id.value : this.id,
      tabla: data.tabla.present ? data.tabla.value : this.tabla,
      registroId: data.registroId.present
          ? data.registroId.value
          : this.registroId,
      operacion: data.operacion.present ? data.operacion.value : this.operacion,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      intentos: data.intentos.present ? data.intentos.value : this.intentos,
      ultimoError: data.ultimoError.present
          ? data.ultimoError.value
          : this.ultimoError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxSyncRow(')
          ..write('id: $id, ')
          ..write('tabla: $tabla, ')
          ..write('registroId: $registroId, ')
          ..write('operacion: $operacion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('intentos: $intentos, ')
          ..write('ultimoError: $ultimoError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tabla,
    registroId,
    operacion,
    payloadJson,
    creadoEn,
    intentos,
    ultimoError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxSyncRow &&
          other.id == this.id &&
          other.tabla == this.tabla &&
          other.registroId == this.registroId &&
          other.operacion == this.operacion &&
          other.payloadJson == this.payloadJson &&
          other.creadoEn == this.creadoEn &&
          other.intentos == this.intentos &&
          other.ultimoError == this.ultimoError);
}

class OutboxSyncCompanion extends UpdateCompanion<OutboxSyncRow> {
  final Value<String> id;
  final Value<String> tabla;
  final Value<String> registroId;
  final Value<String> operacion;
  final Value<String> payloadJson;
  final Value<DateTime> creadoEn;
  final Value<int> intentos;
  final Value<String?> ultimoError;
  final Value<int> rowid;
  const OutboxSyncCompanion({
    this.id = const Value.absent(),
    this.tabla = const Value.absent(),
    this.registroId = const Value.absent(),
    this.operacion = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.intentos = const Value.absent(),
    this.ultimoError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutboxSyncCompanion.insert({
    required String id,
    required String tabla,
    required String registroId,
    required String operacion,
    required String payloadJson,
    this.creadoEn = const Value.absent(),
    this.intentos = const Value.absent(),
    this.ultimoError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tabla = Value(tabla),
       registroId = Value(registroId),
       operacion = Value(operacion),
       payloadJson = Value(payloadJson);
  static Insertable<OutboxSyncRow> custom({
    Expression<String>? id,
    Expression<String>? tabla,
    Expression<String>? registroId,
    Expression<String>? operacion,
    Expression<String>? payloadJson,
    Expression<DateTime>? creadoEn,
    Expression<int>? intentos,
    Expression<String>? ultimoError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tabla != null) 'tabla': tabla,
      if (registroId != null) 'registro_id': registroId,
      if (operacion != null) 'operacion': operacion,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (intentos != null) 'intentos': intentos,
      if (ultimoError != null) 'ultimo_error': ultimoError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutboxSyncCompanion copyWith({
    Value<String>? id,
    Value<String>? tabla,
    Value<String>? registroId,
    Value<String>? operacion,
    Value<String>? payloadJson,
    Value<DateTime>? creadoEn,
    Value<int>? intentos,
    Value<String?>? ultimoError,
    Value<int>? rowid,
  }) {
    return OutboxSyncCompanion(
      id: id ?? this.id,
      tabla: tabla ?? this.tabla,
      registroId: registroId ?? this.registroId,
      operacion: operacion ?? this.operacion,
      payloadJson: payloadJson ?? this.payloadJson,
      creadoEn: creadoEn ?? this.creadoEn,
      intentos: intentos ?? this.intentos,
      ultimoError: ultimoError ?? this.ultimoError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tabla.present) {
      map['tabla'] = Variable<String>(tabla.value);
    }
    if (registroId.present) {
      map['registro_id'] = Variable<String>(registroId.value);
    }
    if (operacion.present) {
      map['operacion'] = Variable<String>(operacion.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (intentos.present) {
      map['intentos'] = Variable<int>(intentos.value);
    }
    if (ultimoError.present) {
      map['ultimo_error'] = Variable<String>(ultimoError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxSyncCompanion(')
          ..write('id: $id, ')
          ..write('tabla: $tabla, ')
          ..write('registroId: $registroId, ')
          ..write('operacion: $operacion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('intentos: $intentos, ')
          ..write('ultimoError: $ultimoError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncCursorsTable extends SyncCursors
    with TableInfo<$SyncCursorsTable, SyncCursorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCursorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tablaMeta = const VerificationMeta('tabla');
  @override
  late final GeneratedColumn<String> tabla = GeneratedColumn<String>(
    'tabla',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ultimaSincronizacionMeta =
      const VerificationMeta('ultimaSincronizacion');
  @override
  late final GeneratedColumn<DateTime> ultimaSincronizacion =
      GeneratedColumn<DateTime>(
        'ultima_sincronizacion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [tabla, ultimaSincronizacion];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_cursors';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCursorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('tabla')) {
      context.handle(
        _tablaMeta,
        tabla.isAcceptableOrUnknown(data['tabla']!, _tablaMeta),
      );
    } else if (isInserting) {
      context.missing(_tablaMeta);
    }
    if (data.containsKey('ultima_sincronizacion')) {
      context.handle(
        _ultimaSincronizacionMeta,
        ultimaSincronizacion.isAcceptableOrUnknown(
          data['ultima_sincronizacion']!,
          _ultimaSincronizacionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ultimaSincronizacionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tabla};
  @override
  SyncCursorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCursorRow(
      tabla: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tabla'],
      )!,
      ultimaSincronizacion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ultima_sincronizacion'],
      )!,
    );
  }

  @override
  $SyncCursorsTable createAlias(String alias) {
    return $SyncCursorsTable(attachedDatabase, alias);
  }
}

class SyncCursorRow extends DataClass implements Insertable<SyncCursorRow> {
  final String tabla;
  final DateTime ultimaSincronizacion;
  const SyncCursorRow({
    required this.tabla,
    required this.ultimaSincronizacion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['tabla'] = Variable<String>(tabla);
    map['ultima_sincronizacion'] = Variable<DateTime>(ultimaSincronizacion);
    return map;
  }

  SyncCursorsCompanion toCompanion(bool nullToAbsent) {
    return SyncCursorsCompanion(
      tabla: Value(tabla),
      ultimaSincronizacion: Value(ultimaSincronizacion),
    );
  }

  factory SyncCursorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCursorRow(
      tabla: serializer.fromJson<String>(json['tabla']),
      ultimaSincronizacion: serializer.fromJson<DateTime>(
        json['ultimaSincronizacion'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tabla': serializer.toJson<String>(tabla),
      'ultimaSincronizacion': serializer.toJson<DateTime>(ultimaSincronizacion),
    };
  }

  SyncCursorRow copyWith({String? tabla, DateTime? ultimaSincronizacion}) =>
      SyncCursorRow(
        tabla: tabla ?? this.tabla,
        ultimaSincronizacion: ultimaSincronizacion ?? this.ultimaSincronizacion,
      );
  SyncCursorRow copyWithCompanion(SyncCursorsCompanion data) {
    return SyncCursorRow(
      tabla: data.tabla.present ? data.tabla.value : this.tabla,
      ultimaSincronizacion: data.ultimaSincronizacion.present
          ? data.ultimaSincronizacion.value
          : this.ultimaSincronizacion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorRow(')
          ..write('tabla: $tabla, ')
          ..write('ultimaSincronizacion: $ultimaSincronizacion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(tabla, ultimaSincronizacion);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCursorRow &&
          other.tabla == this.tabla &&
          other.ultimaSincronizacion == this.ultimaSincronizacion);
}

class SyncCursorsCompanion extends UpdateCompanion<SyncCursorRow> {
  final Value<String> tabla;
  final Value<DateTime> ultimaSincronizacion;
  final Value<int> rowid;
  const SyncCursorsCompanion({
    this.tabla = const Value.absent(),
    this.ultimaSincronizacion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncCursorsCompanion.insert({
    required String tabla,
    required DateTime ultimaSincronizacion,
    this.rowid = const Value.absent(),
  }) : tabla = Value(tabla),
       ultimaSincronizacion = Value(ultimaSincronizacion);
  static Insertable<SyncCursorRow> custom({
    Expression<String>? tabla,
    Expression<DateTime>? ultimaSincronizacion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tabla != null) 'tabla': tabla,
      if (ultimaSincronizacion != null)
        'ultima_sincronizacion': ultimaSincronizacion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncCursorsCompanion copyWith({
    Value<String>? tabla,
    Value<DateTime>? ultimaSincronizacion,
    Value<int>? rowid,
  }) {
    return SyncCursorsCompanion(
      tabla: tabla ?? this.tabla,
      ultimaSincronizacion: ultimaSincronizacion ?? this.ultimaSincronizacion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tabla.present) {
      map['tabla'] = Variable<String>(tabla.value);
    }
    if (ultimaSincronizacion.present) {
      map['ultima_sincronizacion'] = Variable<DateTime>(
        ultimaSincronizacion.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorsCompanion(')
          ..write('tabla: $tabla, ')
          ..write('ultimaSincronizacion: $ultimaSincronizacion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComprasCajasTable extends ComprasCajas
    with TableInfo<$ComprasCajasTable, CompraCajasRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComprasCajasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cantidadCajasMeta = const VerificationMeta(
    'cantidadCajas',
  );
  @override
  late final GeneratedColumn<int> cantidadCajas = GeneratedColumn<int>(
    'cantidad_cajas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoCajaMeta = const VerificationMeta(
    'tipoCaja',
  );
  @override
  late final GeneratedColumn<String> tipoCaja = GeneratedColumn<String>(
    'tipo_caja',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoTotalCentavosMeta =
      const VerificationMeta('montoTotalCentavos');
  @override
  late final GeneratedColumn<int> montoTotalCentavos = GeneratedColumn<int>(
    'monto_total_centavos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    cantidadCajas,
    tipoCaja,
    montoTotalCentavos,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'compras_cajas';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompraCajasRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('cantidad_cajas')) {
      context.handle(
        _cantidadCajasMeta,
        cantidadCajas.isAcceptableOrUnknown(
          data['cantidad_cajas']!,
          _cantidadCajasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cantidadCajasMeta);
    }
    if (data.containsKey('tipo_caja')) {
      context.handle(
        _tipoCajaMeta,
        tipoCaja.isAcceptableOrUnknown(data['tipo_caja']!, _tipoCajaMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoCajaMeta);
    }
    if (data.containsKey('monto_total_centavos')) {
      context.handle(
        _montoTotalCentavosMeta,
        montoTotalCentavos.isAcceptableOrUnknown(
          data['monto_total_centavos']!,
          _montoTotalCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoTotalCentavosMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompraCajasRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompraCajasRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      cantidadCajas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad_cajas'],
      )!,
      tipoCaja: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_caja'],
      )!,
      montoTotalCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_total_centavos'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $ComprasCajasTable createAlias(String alias) {
    return $ComprasCajasTable(attachedDatabase, alias);
  }
}

class CompraCajasRow extends DataClass implements Insertable<CompraCajasRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final int cantidadCajas;
  final String tipoCaja;
  final int montoTotalCentavos;
  final DateTime fecha;
  const CompraCajasRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.cantidadCajas,
    required this.tipoCaja,
    required this.montoTotalCentavos,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['cantidad_cajas'] = Variable<int>(cantidadCajas);
    map['tipo_caja'] = Variable<String>(tipoCaja);
    map['monto_total_centavos'] = Variable<int>(montoTotalCentavos);
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  ComprasCajasCompanion toCompanion(bool nullToAbsent) {
    return ComprasCajasCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      cantidadCajas: Value(cantidadCajas),
      tipoCaja: Value(tipoCaja),
      montoTotalCentavos: Value(montoTotalCentavos),
      fecha: Value(fecha),
    );
  }

  factory CompraCajasRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompraCajasRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      cantidadCajas: serializer.fromJson<int>(json['cantidadCajas']),
      tipoCaja: serializer.fromJson<String>(json['tipoCaja']),
      montoTotalCentavos: serializer.fromJson<int>(json['montoTotalCentavos']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'cantidadCajas': serializer.toJson<int>(cantidadCajas),
      'tipoCaja': serializer.toJson<String>(tipoCaja),
      'montoTotalCentavos': serializer.toJson<int>(montoTotalCentavos),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  CompraCajasRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    int? cantidadCajas,
    String? tipoCaja,
    int? montoTotalCentavos,
    DateTime? fecha,
  }) => CompraCajasRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    cantidadCajas: cantidadCajas ?? this.cantidadCajas,
    tipoCaja: tipoCaja ?? this.tipoCaja,
    montoTotalCentavos: montoTotalCentavos ?? this.montoTotalCentavos,
    fecha: fecha ?? this.fecha,
  );
  CompraCajasRow copyWithCompanion(ComprasCajasCompanion data) {
    return CompraCajasRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      cantidadCajas: data.cantidadCajas.present
          ? data.cantidadCajas.value
          : this.cantidadCajas,
      tipoCaja: data.tipoCaja.present ? data.tipoCaja.value : this.tipoCaja,
      montoTotalCentavos: data.montoTotalCentavos.present
          ? data.montoTotalCentavos.value
          : this.montoTotalCentavos,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompraCajasRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('tipoCaja: $tipoCaja, ')
          ..write('montoTotalCentavos: $montoTotalCentavos, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    cantidadCajas,
    tipoCaja,
    montoTotalCentavos,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompraCajasRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.cantidadCajas == this.cantidadCajas &&
          other.tipoCaja == this.tipoCaja &&
          other.montoTotalCentavos == this.montoTotalCentavos &&
          other.fecha == this.fecha);
}

class ComprasCajasCompanion extends UpdateCompanion<CompraCajasRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<int> cantidadCajas;
  final Value<String> tipoCaja;
  final Value<int> montoTotalCentavos;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const ComprasCajasCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.cantidadCajas = const Value.absent(),
    this.tipoCaja = const Value.absent(),
    this.montoTotalCentavos = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ComprasCajasCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required int cantidadCajas,
    required String tipoCaja,
    required int montoTotalCentavos,
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       cantidadCajas = Value(cantidadCajas),
       tipoCaja = Value(tipoCaja),
       montoTotalCentavos = Value(montoTotalCentavos),
       fecha = Value(fecha);
  static Insertable<CompraCajasRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<int>? cantidadCajas,
    Expression<String>? tipoCaja,
    Expression<int>? montoTotalCentavos,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (cantidadCajas != null) 'cantidad_cajas': cantidadCajas,
      if (tipoCaja != null) 'tipo_caja': tipoCaja,
      if (montoTotalCentavos != null)
        'monto_total_centavos': montoTotalCentavos,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ComprasCajasCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<int>? cantidadCajas,
    Value<String>? tipoCaja,
    Value<int>? montoTotalCentavos,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return ComprasCajasCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      cantidadCajas: cantidadCajas ?? this.cantidadCajas,
      tipoCaja: tipoCaja ?? this.tipoCaja,
      montoTotalCentavos: montoTotalCentavos ?? this.montoTotalCentavos,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (cantidadCajas.present) {
      map['cantidad_cajas'] = Variable<int>(cantidadCajas.value);
    }
    if (tipoCaja.present) {
      map['tipo_caja'] = Variable<String>(tipoCaja.value);
    }
    if (montoTotalCentavos.present) {
      map['monto_total_centavos'] = Variable<int>(montoTotalCentavos.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComprasCajasCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('tipoCaja: $tipoCaja, ')
          ..write('montoTotalCentavos: $montoTotalCentavos, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AbonosCompraCajasTable extends AbonosCompraCajas
    with TableInfo<$AbonosCompraCajasTable, AbonoCompraCajasRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AbonosCompraCajasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _compraCajasIdMeta = const VerificationMeta(
    'compraCajasId',
  );
  @override
  late final GeneratedColumn<String> compraCajasId = GeneratedColumn<String>(
    'compra_cajas_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES compras_cajas (id)',
    ),
  );
  static const VerificationMeta _montoCentavosMeta = const VerificationMeta(
    'montoCentavos',
  );
  @override
  late final GeneratedColumn<int> montoCentavos = GeneratedColumn<int>(
    'monto_centavos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<String> nota = GeneratedColumn<String>(
    'nota',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    compraCajasId,
    montoCentavos,
    fecha,
    nota,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'abonos_compra_cajas';
  @override
  VerificationContext validateIntegrity(
    Insertable<AbonoCompraCajasRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('compra_cajas_id')) {
      context.handle(
        _compraCajasIdMeta,
        compraCajasId.isAcceptableOrUnknown(
          data['compra_cajas_id']!,
          _compraCajasIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_compraCajasIdMeta);
    }
    if (data.containsKey('monto_centavos')) {
      context.handle(
        _montoCentavosMeta,
        montoCentavos.isAcceptableOrUnknown(
          data['monto_centavos']!,
          _montoCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoCentavosMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('nota')) {
      context.handle(
        _notaMeta,
        nota.isAcceptableOrUnknown(data['nota']!, _notaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AbonoCompraCajasRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AbonoCompraCajasRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      compraCajasId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}compra_cajas_id'],
      )!,
      montoCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_centavos'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      nota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nota'],
      ),
    );
  }

  @override
  $AbonosCompraCajasTable createAlias(String alias) {
    return $AbonosCompraCajasTable(attachedDatabase, alias);
  }
}

class AbonoCompraCajasRow extends DataClass
    implements Insertable<AbonoCompraCajasRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String compraCajasId;
  final int montoCentavos;
  final DateTime fecha;
  final String? nota;
  const AbonoCompraCajasRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.compraCajasId,
    required this.montoCentavos,
    required this.fecha,
    this.nota,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['compra_cajas_id'] = Variable<String>(compraCajasId);
    map['monto_centavos'] = Variable<int>(montoCentavos);
    map['fecha'] = Variable<DateTime>(fecha);
    if (!nullToAbsent || nota != null) {
      map['nota'] = Variable<String>(nota);
    }
    return map;
  }

  AbonosCompraCajasCompanion toCompanion(bool nullToAbsent) {
    return AbonosCompraCajasCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      compraCajasId: Value(compraCajasId),
      montoCentavos: Value(montoCentavos),
      fecha: Value(fecha),
      nota: nota == null && nullToAbsent ? const Value.absent() : Value(nota),
    );
  }

  factory AbonoCompraCajasRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AbonoCompraCajasRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      compraCajasId: serializer.fromJson<String>(json['compraCajasId']),
      montoCentavos: serializer.fromJson<int>(json['montoCentavos']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      nota: serializer.fromJson<String?>(json['nota']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'compraCajasId': serializer.toJson<String>(compraCajasId),
      'montoCentavos': serializer.toJson<int>(montoCentavos),
      'fecha': serializer.toJson<DateTime>(fecha),
      'nota': serializer.toJson<String?>(nota),
    };
  }

  AbonoCompraCajasRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? compraCajasId,
    int? montoCentavos,
    DateTime? fecha,
    Value<String?> nota = const Value.absent(),
  }) => AbonoCompraCajasRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    compraCajasId: compraCajasId ?? this.compraCajasId,
    montoCentavos: montoCentavos ?? this.montoCentavos,
    fecha: fecha ?? this.fecha,
    nota: nota.present ? nota.value : this.nota,
  );
  AbonoCompraCajasRow copyWithCompanion(AbonosCompraCajasCompanion data) {
    return AbonoCompraCajasRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      compraCajasId: data.compraCajasId.present
          ? data.compraCajasId.value
          : this.compraCajasId,
      montoCentavos: data.montoCentavos.present
          ? data.montoCentavos.value
          : this.montoCentavos,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      nota: data.nota.present ? data.nota.value : this.nota,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AbonoCompraCajasRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('compraCajasId: $compraCajasId, ')
          ..write('montoCentavos: $montoCentavos, ')
          ..write('fecha: $fecha, ')
          ..write('nota: $nota')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    compraCajasId,
    montoCentavos,
    fecha,
    nota,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AbonoCompraCajasRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.compraCajasId == this.compraCajasId &&
          other.montoCentavos == this.montoCentavos &&
          other.fecha == this.fecha &&
          other.nota == this.nota);
}

class AbonosCompraCajasCompanion extends UpdateCompanion<AbonoCompraCajasRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> compraCajasId;
  final Value<int> montoCentavos;
  final Value<DateTime> fecha;
  final Value<String?> nota;
  final Value<int> rowid;
  const AbonosCompraCajasCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.compraCajasId = const Value.absent(),
    this.montoCentavos = const Value.absent(),
    this.fecha = const Value.absent(),
    this.nota = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AbonosCompraCajasCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String compraCajasId,
    required int montoCentavos,
    required DateTime fecha,
    this.nota = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       compraCajasId = Value(compraCajasId),
       montoCentavos = Value(montoCentavos),
       fecha = Value(fecha);
  static Insertable<AbonoCompraCajasRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? compraCajasId,
    Expression<int>? montoCentavos,
    Expression<DateTime>? fecha,
    Expression<String>? nota,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (compraCajasId != null) 'compra_cajas_id': compraCajasId,
      if (montoCentavos != null) 'monto_centavos': montoCentavos,
      if (fecha != null) 'fecha': fecha,
      if (nota != null) 'nota': nota,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AbonosCompraCajasCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? compraCajasId,
    Value<int>? montoCentavos,
    Value<DateTime>? fecha,
    Value<String?>? nota,
    Value<int>? rowid,
  }) {
    return AbonosCompraCajasCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      compraCajasId: compraCajasId ?? this.compraCajasId,
      montoCentavos: montoCentavos ?? this.montoCentavos,
      fecha: fecha ?? this.fecha,
      nota: nota ?? this.nota,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (compraCajasId.present) {
      map['compra_cajas_id'] = Variable<String>(compraCajasId.value);
    }
    if (montoCentavos.present) {
      map['monto_centavos'] = Variable<int>(montoCentavos.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (nota.present) {
      map['nota'] = Variable<String>(nota.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AbonosCompraCajasCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('compraCajasId: $compraCajasId, ')
          ..write('montoCentavos: $montoCentavos, ')
          ..write('fecha: $fecha, ')
          ..write('nota: $nota, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AjustesCosechaTable extends AjustesCosecha
    with TableInfo<$AjustesCosechaTable, AjusteCosechaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AjustesCosechaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenantIdMeta = const VerificationMeta(
    'tenantId',
  );
  @override
  late final GeneratedColumn<String> tenantId = GeneratedColumn<String>(
    'tenant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _eliminadoMeta = const VerificationMeta(
    'eliminado',
  );
  @override
  late final GeneratedColumn<bool> eliminado = GeneratedColumn<bool>(
    'eliminado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eliminado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dispositivoIdMeta = const VerificationMeta(
    'dispositivoId',
  );
  @override
  late final GeneratedColumn<String> dispositivoId = GeneratedColumn<String>(
    'dispositivo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loteIdMeta = const VerificationMeta('loteId');
  @override
  late final GeneratedColumn<String> loteId = GeneratedColumn<String>(
    'lote_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes (id)',
    ),
  );
  static const VerificationMeta _clasificacionIdMeta = const VerificationMeta(
    'clasificacionId',
  );
  @override
  late final GeneratedColumn<String> clasificacionId = GeneratedColumn<String>(
    'clasificacion_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clasificaciones (id)',
    ),
  );
  static const VerificationMeta _diferenciaCajasMeta = const VerificationMeta(
    'diferenciaCajas',
  );
  @override
  late final GeneratedColumn<int> diferenciaCajas = GeneratedColumn<int>(
    'diferencia_cajas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    loteId,
    clasificacionId,
    diferenciaCajas,
    motivo,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ajustes_cosecha';
  @override
  VerificationContext validateIntegrity(
    Insertable<AjusteCosechaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tenant_id')) {
      context.handle(
        _tenantIdMeta,
        tenantId.isAcceptableOrUnknown(data['tenant_id']!, _tenantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tenantIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado')) {
      context.handle(
        _eliminadoMeta,
        eliminado.isAcceptableOrUnknown(data['eliminado']!, _eliminadoMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    }
    if (data.containsKey('dispositivo_id')) {
      context.handle(
        _dispositivoIdMeta,
        dispositivoId.isAcceptableOrUnknown(
          data['dispositivo_id']!,
          _dispositivoIdMeta,
        ),
      );
    }
    if (data.containsKey('lote_id')) {
      context.handle(
        _loteIdMeta,
        loteId.isAcceptableOrUnknown(data['lote_id']!, _loteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loteIdMeta);
    }
    if (data.containsKey('clasificacion_id')) {
      context.handle(
        _clasificacionIdMeta,
        clasificacionId.isAcceptableOrUnknown(
          data['clasificacion_id']!,
          _clasificacionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clasificacionIdMeta);
    }
    if (data.containsKey('diferencia_cajas')) {
      context.handle(
        _diferenciaCajasMeta,
        diferenciaCajas.isAcceptableOrUnknown(
          data['diferencia_cajas']!,
          _diferenciaCajasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_diferenciaCajasMeta);
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AjusteCosechaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AjusteCosechaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tenantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenant_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
      eliminado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eliminado'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
      dispositivoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dispositivo_id'],
      ),
      loteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_id'],
      )!,
      clasificacionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clasificacion_id'],
      )!,
      diferenciaCajas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diferencia_cajas'],
      )!,
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $AjustesCosechaTable createAlias(String alias) {
    return $AjustesCosechaTable(attachedDatabase, alias);
  }
}

class AjusteCosechaRow extends DataClass
    implements Insertable<AjusteCosechaRow> {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;
  final String loteId;
  final String clasificacionId;

  /// Positivo o negativo, nunca cero (validado en el caso de uso).
  final int diferenciaCajas;
  final String? motivo;
  final DateTime fecha;
  const AjusteCosechaRow({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    required this.eliminado,
    required this.version,
    required this.sincronizado,
    this.dispositivoId,
    required this.loteId,
    required this.clasificacionId,
    required this.diferenciaCajas,
    this.motivo,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tenant_id'] = Variable<String>(tenantId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    map['eliminado'] = Variable<bool>(eliminado);
    map['version'] = Variable<int>(version);
    map['sincronizado'] = Variable<bool>(sincronizado);
    if (!nullToAbsent || dispositivoId != null) {
      map['dispositivo_id'] = Variable<String>(dispositivoId);
    }
    map['lote_id'] = Variable<String>(loteId);
    map['clasificacion_id'] = Variable<String>(clasificacionId);
    map['diferencia_cajas'] = Variable<int>(diferenciaCajas);
    if (!nullToAbsent || motivo != null) {
      map['motivo'] = Variable<String>(motivo);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  AjustesCosechaCompanion toCompanion(bool nullToAbsent) {
    return AjustesCosechaCompanion(
      id: Value(id),
      tenantId: Value(tenantId),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminado: Value(eliminado),
      version: Value(version),
      sincronizado: Value(sincronizado),
      dispositivoId: dispositivoId == null && nullToAbsent
          ? const Value.absent()
          : Value(dispositivoId),
      loteId: Value(loteId),
      clasificacionId: Value(clasificacionId),
      diferenciaCajas: Value(diferenciaCajas),
      motivo: motivo == null && nullToAbsent
          ? const Value.absent()
          : Value(motivo),
      fecha: Value(fecha),
    );
  }

  factory AjusteCosechaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AjusteCosechaRow(
      id: serializer.fromJson<String>(json['id']),
      tenantId: serializer.fromJson<String>(json['tenantId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
      eliminado: serializer.fromJson<bool>(json['eliminado']),
      version: serializer.fromJson<int>(json['version']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      dispositivoId: serializer.fromJson<String?>(json['dispositivoId']),
      loteId: serializer.fromJson<String>(json['loteId']),
      clasificacionId: serializer.fromJson<String>(json['clasificacionId']),
      diferenciaCajas: serializer.fromJson<int>(json['diferenciaCajas']),
      motivo: serializer.fromJson<String?>(json['motivo']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tenantId': serializer.toJson<String>(tenantId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
      'eliminado': serializer.toJson<bool>(eliminado),
      'version': serializer.toJson<int>(version),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'dispositivoId': serializer.toJson<String?>(dispositivoId),
      'loteId': serializer.toJson<String>(loteId),
      'clasificacionId': serializer.toJson<String>(clasificacionId),
      'diferenciaCajas': serializer.toJson<int>(diferenciaCajas),
      'motivo': serializer.toJson<String?>(motivo),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  AjusteCosechaRow copyWith({
    String? id,
    String? tenantId,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
    bool? eliminado,
    int? version,
    bool? sincronizado,
    Value<String?> dispositivoId = const Value.absent(),
    String? loteId,
    String? clasificacionId,
    int? diferenciaCajas,
    Value<String?> motivo = const Value.absent(),
    DateTime? fecha,
  }) => AjusteCosechaRow(
    id: id ?? this.id,
    tenantId: tenantId ?? this.tenantId,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    eliminado: eliminado ?? this.eliminado,
    version: version ?? this.version,
    sincronizado: sincronizado ?? this.sincronizado,
    dispositivoId: dispositivoId.present
        ? dispositivoId.value
        : this.dispositivoId,
    loteId: loteId ?? this.loteId,
    clasificacionId: clasificacionId ?? this.clasificacionId,
    diferenciaCajas: diferenciaCajas ?? this.diferenciaCajas,
    motivo: motivo.present ? motivo.value : this.motivo,
    fecha: fecha ?? this.fecha,
  );
  AjusteCosechaRow copyWithCompanion(AjustesCosechaCompanion data) {
    return AjusteCosechaRow(
      id: data.id.present ? data.id.value : this.id,
      tenantId: data.tenantId.present ? data.tenantId.value : this.tenantId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminado: data.eliminado.present ? data.eliminado.value : this.eliminado,
      version: data.version.present ? data.version.value : this.version,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      dispositivoId: data.dispositivoId.present
          ? data.dispositivoId.value
          : this.dispositivoId,
      loteId: data.loteId.present ? data.loteId.value : this.loteId,
      clasificacionId: data.clasificacionId.present
          ? data.clasificacionId.value
          : this.clasificacionId,
      diferenciaCajas: data.diferenciaCajas.present
          ? data.diferenciaCajas.value
          : this.diferenciaCajas,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AjusteCosechaRow(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('loteId: $loteId, ')
          ..write('clasificacionId: $clasificacionId, ')
          ..write('diferenciaCajas: $diferenciaCajas, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tenantId,
    creadoEn,
    actualizadoEn,
    eliminado,
    version,
    sincronizado,
    dispositivoId,
    loteId,
    clasificacionId,
    diferenciaCajas,
    motivo,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AjusteCosechaRow &&
          other.id == this.id &&
          other.tenantId == this.tenantId &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminado == this.eliminado &&
          other.version == this.version &&
          other.sincronizado == this.sincronizado &&
          other.dispositivoId == this.dispositivoId &&
          other.loteId == this.loteId &&
          other.clasificacionId == this.clasificacionId &&
          other.diferenciaCajas == this.diferenciaCajas &&
          other.motivo == this.motivo &&
          other.fecha == this.fecha);
}

class AjustesCosechaCompanion extends UpdateCompanion<AjusteCosechaRow> {
  final Value<String> id;
  final Value<String> tenantId;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  final Value<bool> eliminado;
  final Value<int> version;
  final Value<bool> sincronizado;
  final Value<String?> dispositivoId;
  final Value<String> loteId;
  final Value<String> clasificacionId;
  final Value<int> diferenciaCajas;
  final Value<String?> motivo;
  final Value<DateTime> fecha;
  final Value<int> rowid;
  const AjustesCosechaCompanion({
    this.id = const Value.absent(),
    this.tenantId = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    this.loteId = const Value.absent(),
    this.clasificacionId = const Value.absent(),
    this.diferenciaCajas = const Value.absent(),
    this.motivo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AjustesCosechaCompanion.insert({
    required String id,
    required String tenantId,
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminado = const Value.absent(),
    this.version = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.dispositivoId = const Value.absent(),
    required String loteId,
    required String clasificacionId,
    required int diferenciaCajas,
    this.motivo = const Value.absent(),
    required DateTime fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tenantId = Value(tenantId),
       loteId = Value(loteId),
       clasificacionId = Value(clasificacionId),
       diferenciaCajas = Value(diferenciaCajas),
       fecha = Value(fecha);
  static Insertable<AjusteCosechaRow> custom({
    Expression<String>? id,
    Expression<String>? tenantId,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
    Expression<bool>? eliminado,
    Expression<int>? version,
    Expression<bool>? sincronizado,
    Expression<String>? dispositivoId,
    Expression<String>? loteId,
    Expression<String>? clasificacionId,
    Expression<int>? diferenciaCajas,
    Expression<String>? motivo,
    Expression<DateTime>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tenantId != null) 'tenant_id': tenantId,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminado != null) 'eliminado': eliminado,
      if (version != null) 'version': version,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (dispositivoId != null) 'dispositivo_id': dispositivoId,
      if (loteId != null) 'lote_id': loteId,
      if (clasificacionId != null) 'clasificacion_id': clasificacionId,
      if (diferenciaCajas != null) 'diferencia_cajas': diferenciaCajas,
      if (motivo != null) 'motivo': motivo,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AjustesCosechaCompanion copyWith({
    Value<String>? id,
    Value<String>? tenantId,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
    Value<bool>? eliminado,
    Value<int>? version,
    Value<bool>? sincronizado,
    Value<String?>? dispositivoId,
    Value<String>? loteId,
    Value<String>? clasificacionId,
    Value<int>? diferenciaCajas,
    Value<String?>? motivo,
    Value<DateTime>? fecha,
    Value<int>? rowid,
  }) {
    return AjustesCosechaCompanion(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminado: eliminado ?? this.eliminado,
      version: version ?? this.version,
      sincronizado: sincronizado ?? this.sincronizado,
      dispositivoId: dispositivoId ?? this.dispositivoId,
      loteId: loteId ?? this.loteId,
      clasificacionId: clasificacionId ?? this.clasificacionId,
      diferenciaCajas: diferenciaCajas ?? this.diferenciaCajas,
      motivo: motivo ?? this.motivo,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tenantId.present) {
      map['tenant_id'] = Variable<String>(tenantId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (eliminado.present) {
      map['eliminado'] = Variable<bool>(eliminado.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (dispositivoId.present) {
      map['dispositivo_id'] = Variable<String>(dispositivoId.value);
    }
    if (loteId.present) {
      map['lote_id'] = Variable<String>(loteId.value);
    }
    if (clasificacionId.present) {
      map['clasificacion_id'] = Variable<String>(clasificacionId.value);
    }
    if (diferenciaCajas.present) {
      map['diferencia_cajas'] = Variable<int>(diferenciaCajas.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AjustesCosechaCompanion(')
          ..write('id: $id, ')
          ..write('tenantId: $tenantId, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminado: $eliminado, ')
          ..write('version: $version, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('dispositivoId: $dispositivoId, ')
          ..write('loteId: $loteId, ')
          ..write('clasificacionId: $clasificacionId, ')
          ..write('diferenciaCajas: $diferenciaCajas, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PerfilesNegocioTable perfilesNegocio = $PerfilesNegocioTable(
    this,
  );
  late final $SectoresTable sectores = $SectoresTable(this);
  late final $CultivosTable cultivos = $CultivosTable(this);
  late final $ClasificacionesTable clasificaciones = $ClasificacionesTable(
    this,
  );
  late final $TrabajadoresTable trabajadores = $TrabajadoresTable(this);
  late final $ActividadesTable actividades = $ActividadesTable(this);
  late final $CategoriasGastoTable categoriasGasto = $CategoriasGastoTable(
    this,
  );
  late final $ClientesTable clientes = $ClientesTable(this);
  late final $LotesTable lotes = $LotesTable(this);
  late final $LoteClasificacionesTable loteClasificaciones =
      $LoteClasificacionesTable(this);
  late final $VentasTable ventas = $VentasTable(this);
  late final $AnulacionesVentaTable anulacionesVenta = $AnulacionesVentaTable(
    this,
  );
  late final $VentaDetallesTable ventaDetalles = $VentaDetallesTable(this);
  late final $MermasTable mermas = $MermasTable(this);
  late final $MovimientosCajaTable movimientosCaja = $MovimientosCajaTable(
    this,
  );
  late final $GastosTable gastos = $GastosTable(this);
  late final $AnulacionesGastoTable anulacionesGasto = $AnulacionesGastoTable(
    this,
  );
  late final $PagosManoObraTable pagosManoObra = $PagosManoObraTable(this);
  late final $AnulacionesPagoManoObraTable anulacionesPagoManoObra =
      $AnulacionesPagoManoObraTable(this);
  late final $OutboxSyncTable outboxSync = $OutboxSyncTable(this);
  late final $SyncCursorsTable syncCursors = $SyncCursorsTable(this);
  late final $ComprasCajasTable comprasCajas = $ComprasCajasTable(this);
  late final $AbonosCompraCajasTable abonosCompraCajas =
      $AbonosCompraCajasTable(this);
  late final $AjustesCosechaTable ajustesCosecha = $AjustesCosechaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    perfilesNegocio,
    sectores,
    cultivos,
    clasificaciones,
    trabajadores,
    actividades,
    categoriasGasto,
    clientes,
    lotes,
    loteClasificaciones,
    ventas,
    anulacionesVenta,
    ventaDetalles,
    mermas,
    movimientosCaja,
    gastos,
    anulacionesGasto,
    pagosManoObra,
    anulacionesPagoManoObra,
    outboxSync,
    syncCursors,
    comprasCajas,
    abonosCompraCajas,
    ajustesCosecha,
  ];
}

typedef $$PerfilesNegocioTableCreateCompanionBuilder =
    PerfilesNegocioCompanion Function({
      required String id,
      required String nombreNegocio,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<int> rowid,
    });
typedef $$PerfilesNegocioTableUpdateCompanionBuilder =
    PerfilesNegocioCompanion Function({
      Value<String> id,
      Value<String> nombreNegocio,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<int> rowid,
    });

class $$PerfilesNegocioTableFilterComposer
    extends Composer<_$AppDatabase, $PerfilesNegocioTable> {
  $$PerfilesNegocioTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreNegocio => $composableBuilder(
    column: $table.nombreNegocio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PerfilesNegocioTableOrderingComposer
    extends Composer<_$AppDatabase, $PerfilesNegocioTable> {
  $$PerfilesNegocioTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreNegocio => $composableBuilder(
    column: $table.nombreNegocio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PerfilesNegocioTableAnnotationComposer
    extends Composer<_$AppDatabase, $PerfilesNegocioTable> {
  $$PerfilesNegocioTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombreNegocio => $composableBuilder(
    column: $table.nombreNegocio,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );
}

class $$PerfilesNegocioTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PerfilesNegocioTable,
          PerfilNegocioRow,
          $$PerfilesNegocioTableFilterComposer,
          $$PerfilesNegocioTableOrderingComposer,
          $$PerfilesNegocioTableAnnotationComposer,
          $$PerfilesNegocioTableCreateCompanionBuilder,
          $$PerfilesNegocioTableUpdateCompanionBuilder,
          (
            PerfilNegocioRow,
            BaseReferences<
              _$AppDatabase,
              $PerfilesNegocioTable,
              PerfilNegocioRow
            >,
          ),
          PerfilNegocioRow,
          PrefetchHooks Function()
        > {
  $$PerfilesNegocioTableTableManager(
    _$AppDatabase db,
    $PerfilesNegocioTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PerfilesNegocioTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PerfilesNegocioTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PerfilesNegocioTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nombreNegocio = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PerfilesNegocioCompanion(
                id: id,
                nombreNegocio: nombreNegocio,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nombreNegocio,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PerfilesNegocioCompanion.insert(
                id: id,
                nombreNegocio: nombreNegocio,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PerfilesNegocioTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PerfilesNegocioTable,
      PerfilNegocioRow,
      $$PerfilesNegocioTableFilterComposer,
      $$PerfilesNegocioTableOrderingComposer,
      $$PerfilesNegocioTableAnnotationComposer,
      $$PerfilesNegocioTableCreateCompanionBuilder,
      $$PerfilesNegocioTableUpdateCompanionBuilder,
      (
        PerfilNegocioRow,
        BaseReferences<_$AppDatabase, $PerfilesNegocioTable, PerfilNegocioRow>,
      ),
      PerfilNegocioRow,
      PrefetchHooks Function()
    >;
typedef $$SectoresTableCreateCompanionBuilder =
    SectoresCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String nombre,
      Value<bool> activo,
      Value<int> rowid,
    });
typedef $$SectoresTableUpdateCompanionBuilder =
    SectoresCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> nombre,
      Value<bool> activo,
      Value<int> rowid,
    });

final class $$SectoresTableReferences
    extends BaseReferences<_$AppDatabase, $SectoresTable, SectorRow> {
  $$SectoresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ClasificacionesTable, List<ClasificacionRow>>
  _clasificacionesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.clasificaciones,
    aliasName: $_aliasNameGenerator(
      db.sectores.id,
      db.clasificaciones.sectorId,
    ),
  );

  $$ClasificacionesTableProcessedTableManager get clasificacionesRefs {
    final manager = $$ClasificacionesTableTableManager(
      $_db,
      $_db.clasificaciones,
    ).filter((f) => f.sectorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _clasificacionesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LotesTable, List<LoteRow>> _lotesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.lotes,
    aliasName: $_aliasNameGenerator(db.sectores.id, db.lotes.sectorId),
  );

  $$LotesTableProcessedTableManager get lotesRefs {
    final manager = $$LotesTableTableManager(
      $_db,
      $_db.lotes,
    ).filter((f) => f.sectorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GastosTable, List<GastoRow>> _gastosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.gastos,
    aliasName: $_aliasNameGenerator(db.sectores.id, db.gastos.sectorId),
  );

  $$GastosTableProcessedTableManager get gastosRefs {
    final manager = $$GastosTableTableManager(
      $_db,
      $_db.gastos,
    ).filter((f) => f.sectorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_gastosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagosManoObraTable, List<PagoManoObraRow>>
  _pagosManoObraRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagosManoObra,
    aliasName: $_aliasNameGenerator(db.sectores.id, db.pagosManoObra.sectorId),
  );

  $$PagosManoObraTableProcessedTableManager get pagosManoObraRefs {
    final manager = $$PagosManoObraTableTableManager(
      $_db,
      $_db.pagosManoObra,
    ).filter((f) => f.sectorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagosManoObraRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SectoresTableFilterComposer
    extends Composer<_$AppDatabase, $SectoresTable> {
  $$SectoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> clasificacionesRefs(
    Expression<bool> Function($$ClasificacionesTableFilterComposer f) f,
  ) {
    final $$ClasificacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.sectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableFilterComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lotesRefs(
    Expression<bool> Function($$LotesTableFilterComposer f) f,
  ) {
    final $$LotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.sectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableFilterComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> gastosRefs(
    Expression<bool> Function($$GastosTableFilterComposer f) f,
  ) {
    final $$GastosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.sectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableFilterComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagosManoObraRefs(
    Expression<bool> Function($$PagosManoObraTableFilterComposer f) f,
  ) {
    final $$PagosManoObraTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.sectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableFilterComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SectoresTableOrderingComposer
    extends Composer<_$AppDatabase, $SectoresTable> {
  $$SectoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SectoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $SectoresTable> {
  $$SectoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> clasificacionesRefs<T extends Object>(
    Expression<T> Function($$ClasificacionesTableAnnotationComposer a) f,
  ) {
    final $$ClasificacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.sectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lotesRefs<T extends Object>(
    Expression<T> Function($$LotesTableAnnotationComposer a) f,
  ) {
    final $$LotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.sectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> gastosRefs<T extends Object>(
    Expression<T> Function($$GastosTableAnnotationComposer a) f,
  ) {
    final $$GastosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.sectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableAnnotationComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagosManoObraRefs<T extends Object>(
    Expression<T> Function($$PagosManoObraTableAnnotationComposer a) f,
  ) {
    final $$PagosManoObraTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.sectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableAnnotationComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SectoresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SectoresTable,
          SectorRow,
          $$SectoresTableFilterComposer,
          $$SectoresTableOrderingComposer,
          $$SectoresTableAnnotationComposer,
          $$SectoresTableCreateCompanionBuilder,
          $$SectoresTableUpdateCompanionBuilder,
          (SectorRow, $$SectoresTableReferences),
          SectorRow,
          PrefetchHooks Function({
            bool clasificacionesRefs,
            bool lotesRefs,
            bool gastosRefs,
            bool pagosManoObraRefs,
          })
        > {
  $$SectoresTableTableManager(_$AppDatabase db, $SectoresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SectoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SectoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SectoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SectoresCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                activo: activo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String nombre,
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SectoresCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                activo: activo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SectoresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                clasificacionesRefs = false,
                lotesRefs = false,
                gastosRefs = false,
                pagosManoObraRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (clasificacionesRefs) db.clasificaciones,
                    if (lotesRefs) db.lotes,
                    if (gastosRefs) db.gastos,
                    if (pagosManoObraRefs) db.pagosManoObra,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (clasificacionesRefs)
                        await $_getPrefetchedData<
                          SectorRow,
                          $SectoresTable,
                          ClasificacionRow
                        >(
                          currentTable: table,
                          referencedTable: $$SectoresTableReferences
                              ._clasificacionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SectoresTableReferences(
                                db,
                                table,
                                p0,
                              ).clasificacionesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sectorId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (lotesRefs)
                        await $_getPrefetchedData<
                          SectorRow,
                          $SectoresTable,
                          LoteRow
                        >(
                          currentTable: table,
                          referencedTable: $$SectoresTableReferences
                              ._lotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SectoresTableReferences(
                                db,
                                table,
                                p0,
                              ).lotesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sectorId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (gastosRefs)
                        await $_getPrefetchedData<
                          SectorRow,
                          $SectoresTable,
                          GastoRow
                        >(
                          currentTable: table,
                          referencedTable: $$SectoresTableReferences
                              ._gastosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SectoresTableReferences(
                                db,
                                table,
                                p0,
                              ).gastosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sectorId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pagosManoObraRefs)
                        await $_getPrefetchedData<
                          SectorRow,
                          $SectoresTable,
                          PagoManoObraRow
                        >(
                          currentTable: table,
                          referencedTable: $$SectoresTableReferences
                              ._pagosManoObraRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SectoresTableReferences(
                                db,
                                table,
                                p0,
                              ).pagosManoObraRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sectorId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SectoresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SectoresTable,
      SectorRow,
      $$SectoresTableFilterComposer,
      $$SectoresTableOrderingComposer,
      $$SectoresTableAnnotationComposer,
      $$SectoresTableCreateCompanionBuilder,
      $$SectoresTableUpdateCompanionBuilder,
      (SectorRow, $$SectoresTableReferences),
      SectorRow,
      PrefetchHooks Function({
        bool clasificacionesRefs,
        bool lotesRefs,
        bool gastosRefs,
        bool pagosManoObraRefs,
      })
    >;
typedef $$CultivosTableCreateCompanionBuilder =
    CultivosCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String nombre,
      Value<bool> activo,
      Value<int> rowid,
    });
typedef $$CultivosTableUpdateCompanionBuilder =
    CultivosCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> nombre,
      Value<bool> activo,
      Value<int> rowid,
    });

final class $$CultivosTableReferences
    extends BaseReferences<_$AppDatabase, $CultivosTable, CultivoRow> {
  $$CultivosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LotesTable, List<LoteRow>> _lotesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.lotes,
    aliasName: $_aliasNameGenerator(db.cultivos.id, db.lotes.cultivoId),
  );

  $$LotesTableProcessedTableManager get lotesRefs {
    final manager = $$LotesTableTableManager(
      $_db,
      $_db.lotes,
    ).filter((f) => f.cultivoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CultivosTableFilterComposer
    extends Composer<_$AppDatabase, $CultivosTable> {
  $$CultivosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> lotesRefs(
    Expression<bool> Function($$LotesTableFilterComposer f) f,
  ) {
    final $$LotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.cultivoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableFilterComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CultivosTableOrderingComposer
    extends Composer<_$AppDatabase, $CultivosTable> {
  $$CultivosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CultivosTableAnnotationComposer
    extends Composer<_$AppDatabase, $CultivosTable> {
  $$CultivosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> lotesRefs<T extends Object>(
    Expression<T> Function($$LotesTableAnnotationComposer a) f,
  ) {
    final $$LotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.cultivoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CultivosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CultivosTable,
          CultivoRow,
          $$CultivosTableFilterComposer,
          $$CultivosTableOrderingComposer,
          $$CultivosTableAnnotationComposer,
          $$CultivosTableCreateCompanionBuilder,
          $$CultivosTableUpdateCompanionBuilder,
          (CultivoRow, $$CultivosTableReferences),
          CultivoRow,
          PrefetchHooks Function({bool lotesRefs})
        > {
  $$CultivosTableTableManager(_$AppDatabase db, $CultivosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CultivosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CultivosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CultivosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CultivosCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                activo: activo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String nombre,
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CultivosCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                activo: activo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CultivosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lotesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lotesRefs) db.lotes],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lotesRefs)
                    await $_getPrefetchedData<
                      CultivoRow,
                      $CultivosTable,
                      LoteRow
                    >(
                      currentTable: table,
                      referencedTable: $$CultivosTableReferences
                          ._lotesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CultivosTableReferences(db, table, p0).lotesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.cultivoId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CultivosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CultivosTable,
      CultivoRow,
      $$CultivosTableFilterComposer,
      $$CultivosTableOrderingComposer,
      $$CultivosTableAnnotationComposer,
      $$CultivosTableCreateCompanionBuilder,
      $$CultivosTableUpdateCompanionBuilder,
      (CultivoRow, $$CultivosTableReferences),
      CultivoRow,
      PrefetchHooks Function({bool lotesRefs})
    >;
typedef $$ClasificacionesTableCreateCompanionBuilder =
    ClasificacionesCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String nombre,
      required String tipo,
      Value<String?> sectorId,
      Value<int> orden,
      Value<bool> activo,
      Value<int> rowid,
    });
typedef $$ClasificacionesTableUpdateCompanionBuilder =
    ClasificacionesCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> nombre,
      Value<String> tipo,
      Value<String?> sectorId,
      Value<int> orden,
      Value<bool> activo,
      Value<int> rowid,
    });

final class $$ClasificacionesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ClasificacionesTable, ClasificacionRow> {
  $$ClasificacionesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SectoresTable _sectorIdTable(_$AppDatabase db) =>
      db.sectores.createAlias(
        $_aliasNameGenerator(db.clasificaciones.sectorId, db.sectores.id),
      );

  $$SectoresTableProcessedTableManager? get sectorId {
    final $_column = $_itemColumn<String>('sector_id');
    if ($_column == null) return null;
    final manager = $$SectoresTableTableManager(
      $_db,
      $_db.sectores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $LoteClasificacionesTable,
    List<LoteClasificacionRow>
  >
  _loteClasificacionesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.loteClasificaciones,
        aliasName: $_aliasNameGenerator(
          db.clasificaciones.id,
          db.loteClasificaciones.clasificacionId,
        ),
      );

  $$LoteClasificacionesTableProcessedTableManager get loteClasificacionesRefs {
    final manager =
        $$LoteClasificacionesTableTableManager(
          $_db,
          $_db.loteClasificaciones,
        ).filter(
          (f) => f.clasificacionId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _loteClasificacionesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VentaDetallesTable, List<VentaDetalleRow>>
  _ventaDetallesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ventaDetalles,
    aliasName: $_aliasNameGenerator(
      db.clasificaciones.id,
      db.ventaDetalles.clasificacionId,
    ),
  );

  $$VentaDetallesTableProcessedTableManager get ventaDetallesRefs {
    final manager = $$VentaDetallesTableTableManager($_db, $_db.ventaDetalles)
        .filter(
          (f) => f.clasificacionId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_ventaDetallesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MermasTable, List<MermaRow>> _mermasRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.mermas,
    aliasName: $_aliasNameGenerator(
      db.clasificaciones.id,
      db.mermas.clasificacionId,
    ),
  );

  $$MermasTableProcessedTableManager get mermasRefs {
    final manager = $$MermasTableTableManager($_db, $_db.mermas).filter(
      (f) => f.clasificacionId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_mermasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AjustesCosechaTable, List<AjusteCosechaRow>>
  _ajustesCosechaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ajustesCosecha,
    aliasName: $_aliasNameGenerator(
      db.clasificaciones.id,
      db.ajustesCosecha.clasificacionId,
    ),
  );

  $$AjustesCosechaTableProcessedTableManager get ajustesCosechaRefs {
    final manager = $$AjustesCosechaTableTableManager($_db, $_db.ajustesCosecha)
        .filter(
          (f) => f.clasificacionId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_ajustesCosechaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClasificacionesTableFilterComposer
    extends Composer<_$AppDatabase, $ClasificacionesTable> {
  $$ClasificacionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  $$SectoresTableFilterComposer get sectorId {
    final $$SectoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableFilterComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> loteClasificacionesRefs(
    Expression<bool> Function($$LoteClasificacionesTableFilterComposer f) f,
  ) {
    final $$LoteClasificacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loteClasificaciones,
      getReferencedColumn: (t) => t.clasificacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoteClasificacionesTableFilterComposer(
            $db: $db,
            $table: $db.loteClasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ventaDetallesRefs(
    Expression<bool> Function($$VentaDetallesTableFilterComposer f) f,
  ) {
    final $$VentaDetallesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ventaDetalles,
      getReferencedColumn: (t) => t.clasificacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentaDetallesTableFilterComposer(
            $db: $db,
            $table: $db.ventaDetalles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mermasRefs(
    Expression<bool> Function($$MermasTableFilterComposer f) f,
  ) {
    final $$MermasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mermas,
      getReferencedColumn: (t) => t.clasificacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MermasTableFilterComposer(
            $db: $db,
            $table: $db.mermas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ajustesCosechaRefs(
    Expression<bool> Function($$AjustesCosechaTableFilterComposer f) f,
  ) {
    final $$AjustesCosechaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ajustesCosecha,
      getReferencedColumn: (t) => t.clasificacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AjustesCosechaTableFilterComposer(
            $db: $db,
            $table: $db.ajustesCosecha,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClasificacionesTableOrderingComposer
    extends Composer<_$AppDatabase, $ClasificacionesTable> {
  $$ClasificacionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );

  $$SectoresTableOrderingComposer get sectorId {
    final $$SectoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableOrderingComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClasificacionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClasificacionesTable> {
  $$ClasificacionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  $$SectoresTableAnnotationComposer get sectorId {
    final $$SectoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableAnnotationComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> loteClasificacionesRefs<T extends Object>(
    Expression<T> Function($$LoteClasificacionesTableAnnotationComposer a) f,
  ) {
    final $$LoteClasificacionesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.loteClasificaciones,
          getReferencedColumn: (t) => t.clasificacionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LoteClasificacionesTableAnnotationComposer(
                $db: $db,
                $table: $db.loteClasificaciones,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> ventaDetallesRefs<T extends Object>(
    Expression<T> Function($$VentaDetallesTableAnnotationComposer a) f,
  ) {
    final $$VentaDetallesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ventaDetalles,
      getReferencedColumn: (t) => t.clasificacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentaDetallesTableAnnotationComposer(
            $db: $db,
            $table: $db.ventaDetalles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mermasRefs<T extends Object>(
    Expression<T> Function($$MermasTableAnnotationComposer a) f,
  ) {
    final $$MermasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mermas,
      getReferencedColumn: (t) => t.clasificacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MermasTableAnnotationComposer(
            $db: $db,
            $table: $db.mermas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ajustesCosechaRefs<T extends Object>(
    Expression<T> Function($$AjustesCosechaTableAnnotationComposer a) f,
  ) {
    final $$AjustesCosechaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ajustesCosecha,
      getReferencedColumn: (t) => t.clasificacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AjustesCosechaTableAnnotationComposer(
            $db: $db,
            $table: $db.ajustesCosecha,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClasificacionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClasificacionesTable,
          ClasificacionRow,
          $$ClasificacionesTableFilterComposer,
          $$ClasificacionesTableOrderingComposer,
          $$ClasificacionesTableAnnotationComposer,
          $$ClasificacionesTableCreateCompanionBuilder,
          $$ClasificacionesTableUpdateCompanionBuilder,
          (ClasificacionRow, $$ClasificacionesTableReferences),
          ClasificacionRow,
          PrefetchHooks Function({
            bool sectorId,
            bool loteClasificacionesRefs,
            bool ventaDetallesRefs,
            bool mermasRefs,
            bool ajustesCosechaRefs,
          })
        > {
  $$ClasificacionesTableTableManager(
    _$AppDatabase db,
    $ClasificacionesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClasificacionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClasificacionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClasificacionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<String?> sectorId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClasificacionesCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                tipo: tipo,
                sectorId: sectorId,
                orden: orden,
                activo: activo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String nombre,
                required String tipo,
                Value<String?> sectorId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClasificacionesCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                tipo: tipo,
                sectorId: sectorId,
                orden: orden,
                activo: activo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ClasificacionesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sectorId = false,
                loteClasificacionesRefs = false,
                ventaDetallesRefs = false,
                mermasRefs = false,
                ajustesCosechaRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (loteClasificacionesRefs) db.loteClasificaciones,
                    if (ventaDetallesRefs) db.ventaDetalles,
                    if (mermasRefs) db.mermas,
                    if (ajustesCosechaRefs) db.ajustesCosecha,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sectorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sectorId,
                                    referencedTable:
                                        $$ClasificacionesTableReferences
                                            ._sectorIdTable(db),
                                    referencedColumn:
                                        $$ClasificacionesTableReferences
                                            ._sectorIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (loteClasificacionesRefs)
                        await $_getPrefetchedData<
                          ClasificacionRow,
                          $ClasificacionesTable,
                          LoteClasificacionRow
                        >(
                          currentTable: table,
                          referencedTable: $$ClasificacionesTableReferences
                              ._loteClasificacionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClasificacionesTableReferences(
                                db,
                                table,
                                p0,
                              ).loteClasificacionesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clasificacionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (ventaDetallesRefs)
                        await $_getPrefetchedData<
                          ClasificacionRow,
                          $ClasificacionesTable,
                          VentaDetalleRow
                        >(
                          currentTable: table,
                          referencedTable: $$ClasificacionesTableReferences
                              ._ventaDetallesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClasificacionesTableReferences(
                                db,
                                table,
                                p0,
                              ).ventaDetallesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clasificacionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (mermasRefs)
                        await $_getPrefetchedData<
                          ClasificacionRow,
                          $ClasificacionesTable,
                          MermaRow
                        >(
                          currentTable: table,
                          referencedTable: $$ClasificacionesTableReferences
                              ._mermasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClasificacionesTableReferences(
                                db,
                                table,
                                p0,
                              ).mermasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clasificacionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (ajustesCosechaRefs)
                        await $_getPrefetchedData<
                          ClasificacionRow,
                          $ClasificacionesTable,
                          AjusteCosechaRow
                        >(
                          currentTable: table,
                          referencedTable: $$ClasificacionesTableReferences
                              ._ajustesCosechaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClasificacionesTableReferences(
                                db,
                                table,
                                p0,
                              ).ajustesCosechaRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clasificacionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClasificacionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClasificacionesTable,
      ClasificacionRow,
      $$ClasificacionesTableFilterComposer,
      $$ClasificacionesTableOrderingComposer,
      $$ClasificacionesTableAnnotationComposer,
      $$ClasificacionesTableCreateCompanionBuilder,
      $$ClasificacionesTableUpdateCompanionBuilder,
      (ClasificacionRow, $$ClasificacionesTableReferences),
      ClasificacionRow,
      PrefetchHooks Function({
        bool sectorId,
        bool loteClasificacionesRefs,
        bool ventaDetallesRefs,
        bool mermasRefs,
        bool ajustesCosechaRefs,
      })
    >;
typedef $$TrabajadoresTableCreateCompanionBuilder =
    TrabajadoresCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String nombre,
      Value<String?> identificacion,
      Value<String?> telefono,
      Value<bool> activo,
      Value<int> rowid,
    });
typedef $$TrabajadoresTableUpdateCompanionBuilder =
    TrabajadoresCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> nombre,
      Value<String?> identificacion,
      Value<String?> telefono,
      Value<bool> activo,
      Value<int> rowid,
    });

final class $$TrabajadoresTableReferences
    extends BaseReferences<_$AppDatabase, $TrabajadoresTable, TrabajadorRow> {
  $$TrabajadoresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PagosManoObraTable, List<PagoManoObraRow>>
  _pagosManoObraRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagosManoObra,
    aliasName: $_aliasNameGenerator(
      db.trabajadores.id,
      db.pagosManoObra.trabajadorId,
    ),
  );

  $$PagosManoObraTableProcessedTableManager get pagosManoObraRefs {
    final manager = $$PagosManoObraTableTableManager(
      $_db,
      $_db.pagosManoObra,
    ).filter((f) => f.trabajadorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagosManoObraRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrabajadoresTableFilterComposer
    extends Composer<_$AppDatabase, $TrabajadoresTable> {
  $$TrabajadoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get identificacion => $composableBuilder(
    column: $table.identificacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pagosManoObraRefs(
    Expression<bool> Function($$PagosManoObraTableFilterComposer f) f,
  ) {
    final $$PagosManoObraTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.trabajadorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableFilterComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrabajadoresTableOrderingComposer
    extends Composer<_$AppDatabase, $TrabajadoresTable> {
  $$TrabajadoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get identificacion => $composableBuilder(
    column: $table.identificacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrabajadoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrabajadoresTable> {
  $$TrabajadoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get identificacion => $composableBuilder(
    column: $table.identificacion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get telefono =>
      $composableBuilder(column: $table.telefono, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> pagosManoObraRefs<T extends Object>(
    Expression<T> Function($$PagosManoObraTableAnnotationComposer a) f,
  ) {
    final $$PagosManoObraTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.trabajadorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableAnnotationComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrabajadoresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrabajadoresTable,
          TrabajadorRow,
          $$TrabajadoresTableFilterComposer,
          $$TrabajadoresTableOrderingComposer,
          $$TrabajadoresTableAnnotationComposer,
          $$TrabajadoresTableCreateCompanionBuilder,
          $$TrabajadoresTableUpdateCompanionBuilder,
          (TrabajadorRow, $$TrabajadoresTableReferences),
          TrabajadorRow,
          PrefetchHooks Function({bool pagosManoObraRefs})
        > {
  $$TrabajadoresTableTableManager(_$AppDatabase db, $TrabajadoresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrabajadoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrabajadoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrabajadoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String?> identificacion = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrabajadoresCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                identificacion: identificacion,
                telefono: telefono,
                activo: activo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String nombre,
                Value<String?> identificacion = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrabajadoresCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                identificacion: identificacion,
                telefono: telefono,
                activo: activo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TrabajadoresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pagosManoObraRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (pagosManoObraRefs) db.pagosManoObra,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pagosManoObraRefs)
                    await $_getPrefetchedData<
                      TrabajadorRow,
                      $TrabajadoresTable,
                      PagoManoObraRow
                    >(
                      currentTable: table,
                      referencedTable: $$TrabajadoresTableReferences
                          ._pagosManoObraRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TrabajadoresTableReferences(
                            db,
                            table,
                            p0,
                          ).pagosManoObraRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.trabajadorId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TrabajadoresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrabajadoresTable,
      TrabajadorRow,
      $$TrabajadoresTableFilterComposer,
      $$TrabajadoresTableOrderingComposer,
      $$TrabajadoresTableAnnotationComposer,
      $$TrabajadoresTableCreateCompanionBuilder,
      $$TrabajadoresTableUpdateCompanionBuilder,
      (TrabajadorRow, $$TrabajadoresTableReferences),
      TrabajadorRow,
      PrefetchHooks Function({bool pagosManoObraRefs})
    >;
typedef $$ActividadesTableCreateCompanionBuilder =
    ActividadesCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String nombre,
      Value<bool> esPersonalizada,
      Value<bool> activo,
      Value<int> rowid,
    });
typedef $$ActividadesTableUpdateCompanionBuilder =
    ActividadesCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> nombre,
      Value<bool> esPersonalizada,
      Value<bool> activo,
      Value<int> rowid,
    });

final class $$ActividadesTableReferences
    extends BaseReferences<_$AppDatabase, $ActividadesTable, ActividadRow> {
  $$ActividadesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PagosManoObraTable, List<PagoManoObraRow>>
  _pagosManoObraRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagosManoObra,
    aliasName: $_aliasNameGenerator(
      db.actividades.id,
      db.pagosManoObra.actividadId,
    ),
  );

  $$PagosManoObraTableProcessedTableManager get pagosManoObraRefs {
    final manager = $$PagosManoObraTableTableManager(
      $_db,
      $_db.pagosManoObra,
    ).filter((f) => f.actividadId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagosManoObraRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ActividadesTableFilterComposer
    extends Composer<_$AppDatabase, $ActividadesTable> {
  $$ActividadesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esPersonalizada => $composableBuilder(
    column: $table.esPersonalizada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pagosManoObraRefs(
    Expression<bool> Function($$PagosManoObraTableFilterComposer f) f,
  ) {
    final $$PagosManoObraTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.actividadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableFilterComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ActividadesTableOrderingComposer
    extends Composer<_$AppDatabase, $ActividadesTable> {
  $$ActividadesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esPersonalizada => $composableBuilder(
    column: $table.esPersonalizada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActividadesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActividadesTable> {
  $$ActividadesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<bool> get esPersonalizada => $composableBuilder(
    column: $table.esPersonalizada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> pagosManoObraRefs<T extends Object>(
    Expression<T> Function($$PagosManoObraTableAnnotationComposer a) f,
  ) {
    final $$PagosManoObraTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.actividadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableAnnotationComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ActividadesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActividadesTable,
          ActividadRow,
          $$ActividadesTableFilterComposer,
          $$ActividadesTableOrderingComposer,
          $$ActividadesTableAnnotationComposer,
          $$ActividadesTableCreateCompanionBuilder,
          $$ActividadesTableUpdateCompanionBuilder,
          (ActividadRow, $$ActividadesTableReferences),
          ActividadRow,
          PrefetchHooks Function({bool pagosManoObraRefs})
        > {
  $$ActividadesTableTableManager(_$AppDatabase db, $ActividadesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActividadesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActividadesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActividadesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<bool> esPersonalizada = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActividadesCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                esPersonalizada: esPersonalizada,
                activo: activo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String nombre,
                Value<bool> esPersonalizada = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActividadesCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                esPersonalizada: esPersonalizada,
                activo: activo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ActividadesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pagosManoObraRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (pagosManoObraRefs) db.pagosManoObra,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pagosManoObraRefs)
                    await $_getPrefetchedData<
                      ActividadRow,
                      $ActividadesTable,
                      PagoManoObraRow
                    >(
                      currentTable: table,
                      referencedTable: $$ActividadesTableReferences
                          ._pagosManoObraRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ActividadesTableReferences(
                            db,
                            table,
                            p0,
                          ).pagosManoObraRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.actividadId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ActividadesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActividadesTable,
      ActividadRow,
      $$ActividadesTableFilterComposer,
      $$ActividadesTableOrderingComposer,
      $$ActividadesTableAnnotationComposer,
      $$ActividadesTableCreateCompanionBuilder,
      $$ActividadesTableUpdateCompanionBuilder,
      (ActividadRow, $$ActividadesTableReferences),
      ActividadRow,
      PrefetchHooks Function({bool pagosManoObraRefs})
    >;
typedef $$CategoriasGastoTableCreateCompanionBuilder =
    CategoriasGastoCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String nombre,
      Value<bool> activo,
      Value<int> rowid,
    });
typedef $$CategoriasGastoTableUpdateCompanionBuilder =
    CategoriasGastoCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> nombre,
      Value<bool> activo,
      Value<int> rowid,
    });

final class $$CategoriasGastoTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CategoriasGastoTable,
          CategoriaGastoRow
        > {
  $$CategoriasGastoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$GastosTable, List<GastoRow>> _gastosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.gastos,
    aliasName: $_aliasNameGenerator(
      db.categoriasGasto.id,
      db.gastos.categoriaId,
    ),
  );

  $$GastosTableProcessedTableManager get gastosRefs {
    final manager = $$GastosTableTableManager(
      $_db,
      $_db.gastos,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_gastosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriasGastoTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriasGastoTable> {
  $$CategoriasGastoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> gastosRefs(
    Expression<bool> Function($$GastosTableFilterComposer f) f,
  ) {
    final $$GastosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableFilterComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasGastoTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriasGastoTable> {
  $$CategoriasGastoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriasGastoTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriasGastoTable> {
  $$CategoriasGastoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> gastosRefs<T extends Object>(
    Expression<T> Function($$GastosTableAnnotationComposer a) f,
  ) {
    final $$GastosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableAnnotationComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasGastoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriasGastoTable,
          CategoriaGastoRow,
          $$CategoriasGastoTableFilterComposer,
          $$CategoriasGastoTableOrderingComposer,
          $$CategoriasGastoTableAnnotationComposer,
          $$CategoriasGastoTableCreateCompanionBuilder,
          $$CategoriasGastoTableUpdateCompanionBuilder,
          (CategoriaGastoRow, $$CategoriasGastoTableReferences),
          CategoriaGastoRow,
          PrefetchHooks Function({bool gastosRefs})
        > {
  $$CategoriasGastoTableTableManager(
    _$AppDatabase db,
    $CategoriasGastoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriasGastoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriasGastoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriasGastoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriasGastoCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                activo: activo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String nombre,
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriasGastoCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                activo: activo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriasGastoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({gastosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (gastosRefs) db.gastos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (gastosRefs)
                    await $_getPrefetchedData<
                      CategoriaGastoRow,
                      $CategoriasGastoTable,
                      GastoRow
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriasGastoTableReferences
                          ._gastosRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriasGastoTableReferences(
                            db,
                            table,
                            p0,
                          ).gastosRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.categoriaId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CategoriasGastoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriasGastoTable,
      CategoriaGastoRow,
      $$CategoriasGastoTableFilterComposer,
      $$CategoriasGastoTableOrderingComposer,
      $$CategoriasGastoTableAnnotationComposer,
      $$CategoriasGastoTableCreateCompanionBuilder,
      $$CategoriasGastoTableUpdateCompanionBuilder,
      (CategoriaGastoRow, $$CategoriasGastoTableReferences),
      CategoriaGastoRow,
      PrefetchHooks Function({bool gastosRefs})
    >;
typedef $$ClientesTableCreateCompanionBuilder =
    ClientesCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String nombre,
      Value<String?> contacto,
      Value<bool> activo,
      Value<int> rowid,
    });
typedef $$ClientesTableUpdateCompanionBuilder =
    ClientesCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> nombre,
      Value<String?> contacto,
      Value<bool> activo,
      Value<int> rowid,
    });

final class $$ClientesTableReferences
    extends BaseReferences<_$AppDatabase, $ClientesTable, ClienteRow> {
  $$ClientesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VentasTable, List<VentaRow>> _ventasRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.ventas,
    aliasName: $_aliasNameGenerator(db.clientes.id, db.ventas.clienteId),
  );

  $$VentasTableProcessedTableManager get ventasRefs {
    final manager = $$VentasTableTableManager(
      $_db,
      $_db.ventas,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ventasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClientesTableFilterComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contacto => $composableBuilder(
    column: $table.contacto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> ventasRefs(
    Expression<bool> Function($$VentasTableFilterComposer f) f,
  ) {
    final $$VentasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableFilterComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contacto => $composableBuilder(
    column: $table.contacto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get contacto =>
      $composableBuilder(column: $table.contacto, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> ventasRefs<T extends Object>(
    Expression<T> Function($$VentasTableAnnotationComposer a) f,
  ) {
    final $$VentasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableAnnotationComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientesTable,
          ClienteRow,
          $$ClientesTableFilterComposer,
          $$ClientesTableOrderingComposer,
          $$ClientesTableAnnotationComposer,
          $$ClientesTableCreateCompanionBuilder,
          $$ClientesTableUpdateCompanionBuilder,
          (ClienteRow, $$ClientesTableReferences),
          ClienteRow,
          PrefetchHooks Function({bool ventasRefs})
        > {
  $$ClientesTableTableManager(_$AppDatabase db, $ClientesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String?> contacto = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientesCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                contacto: contacto,
                activo: activo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String nombre,
                Value<String?> contacto = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientesCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                nombre: nombre,
                contacto: contacto,
                activo: activo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ClientesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ventasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (ventasRefs) db.ventas],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ventasRefs)
                    await $_getPrefetchedData<
                      ClienteRow,
                      $ClientesTable,
                      VentaRow
                    >(
                      currentTable: table,
                      referencedTable: $$ClientesTableReferences
                          ._ventasRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ClientesTableReferences(db, table, p0).ventasRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.clienteId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ClientesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientesTable,
      ClienteRow,
      $$ClientesTableFilterComposer,
      $$ClientesTableOrderingComposer,
      $$ClientesTableAnnotationComposer,
      $$ClientesTableCreateCompanionBuilder,
      $$ClientesTableUpdateCompanionBuilder,
      (ClienteRow, $$ClientesTableReferences),
      ClienteRow,
      PrefetchHooks Function({bool ventasRefs})
    >;
typedef $$LotesTableCreateCompanionBuilder =
    LotesCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String cultivoId,
      required String sectorId,
      required DateTime fechaCosecha,
      Value<String> estado,
      Value<int> cajasCosechadasTotal,
      Value<int> rowid,
    });
typedef $$LotesTableUpdateCompanionBuilder =
    LotesCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> cultivoId,
      Value<String> sectorId,
      Value<DateTime> fechaCosecha,
      Value<String> estado,
      Value<int> cajasCosechadasTotal,
      Value<int> rowid,
    });

final class $$LotesTableReferences
    extends BaseReferences<_$AppDatabase, $LotesTable, LoteRow> {
  $$LotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CultivosTable _cultivoIdTable(_$AppDatabase db) => db.cultivos
      .createAlias($_aliasNameGenerator(db.lotes.cultivoId, db.cultivos.id));

  $$CultivosTableProcessedTableManager get cultivoId {
    final $_column = $_itemColumn<String>('cultivo_id')!;

    final manager = $$CultivosTableTableManager(
      $_db,
      $_db.cultivos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cultivoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SectoresTable _sectorIdTable(_$AppDatabase db) => db.sectores
      .createAlias($_aliasNameGenerator(db.lotes.sectorId, db.sectores.id));

  $$SectoresTableProcessedTableManager get sectorId {
    final $_column = $_itemColumn<String>('sector_id')!;

    final manager = $$SectoresTableTableManager(
      $_db,
      $_db.sectores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $LoteClasificacionesTable,
    List<LoteClasificacionRow>
  >
  _loteClasificacionesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.loteClasificaciones,
        aliasName: $_aliasNameGenerator(
          db.lotes.id,
          db.loteClasificaciones.loteId,
        ),
      );

  $$LoteClasificacionesTableProcessedTableManager get loteClasificacionesRefs {
    final manager = $$LoteClasificacionesTableTableManager(
      $_db,
      $_db.loteClasificaciones,
    ).filter((f) => f.loteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _loteClasificacionesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VentasTable, List<VentaRow>> _ventasRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.ventas,
    aliasName: $_aliasNameGenerator(db.lotes.id, db.ventas.loteId),
  );

  $$VentasTableProcessedTableManager get ventasRefs {
    final manager = $$VentasTableTableManager(
      $_db,
      $_db.ventas,
    ).filter((f) => f.loteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ventasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MermasTable, List<MermaRow>> _mermasRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.mermas,
    aliasName: $_aliasNameGenerator(db.lotes.id, db.mermas.loteId),
  );

  $$MermasTableProcessedTableManager get mermasRefs {
    final manager = $$MermasTableTableManager(
      $_db,
      $_db.mermas,
    ).filter((f) => f.loteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mermasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GastosTable, List<GastoRow>> _gastosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.gastos,
    aliasName: $_aliasNameGenerator(db.lotes.id, db.gastos.loteId),
  );

  $$GastosTableProcessedTableManager get gastosRefs {
    final manager = $$GastosTableTableManager(
      $_db,
      $_db.gastos,
    ).filter((f) => f.loteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_gastosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagosManoObraTable, List<PagoManoObraRow>>
  _pagosManoObraRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagosManoObra,
    aliasName: $_aliasNameGenerator(db.lotes.id, db.pagosManoObra.loteId),
  );

  $$PagosManoObraTableProcessedTableManager get pagosManoObraRefs {
    final manager = $$PagosManoObraTableTableManager(
      $_db,
      $_db.pagosManoObra,
    ).filter((f) => f.loteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagosManoObraRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AjustesCosechaTable, List<AjusteCosechaRow>>
  _ajustesCosechaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ajustesCosecha,
    aliasName: $_aliasNameGenerator(db.lotes.id, db.ajustesCosecha.loteId),
  );

  $$AjustesCosechaTableProcessedTableManager get ajustesCosechaRefs {
    final manager = $$AjustesCosechaTableTableManager(
      $_db,
      $_db.ajustesCosecha,
    ).filter((f) => f.loteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ajustesCosechaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LotesTableFilterComposer extends Composer<_$AppDatabase, $LotesTable> {
  $$LotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaCosecha => $composableBuilder(
    column: $table.fechaCosecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cajasCosechadasTotal => $composableBuilder(
    column: $table.cajasCosechadasTotal,
    builder: (column) => ColumnFilters(column),
  );

  $$CultivosTableFilterComposer get cultivoId {
    final $$CultivosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cultivoId,
      referencedTable: $db.cultivos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CultivosTableFilterComposer(
            $db: $db,
            $table: $db.cultivos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableFilterComposer get sectorId {
    final $$SectoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableFilterComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> loteClasificacionesRefs(
    Expression<bool> Function($$LoteClasificacionesTableFilterComposer f) f,
  ) {
    final $$LoteClasificacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loteClasificaciones,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoteClasificacionesTableFilterComposer(
            $db: $db,
            $table: $db.loteClasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ventasRefs(
    Expression<bool> Function($$VentasTableFilterComposer f) f,
  ) {
    final $$VentasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableFilterComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mermasRefs(
    Expression<bool> Function($$MermasTableFilterComposer f) f,
  ) {
    final $$MermasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mermas,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MermasTableFilterComposer(
            $db: $db,
            $table: $db.mermas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> gastosRefs(
    Expression<bool> Function($$GastosTableFilterComposer f) f,
  ) {
    final $$GastosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableFilterComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagosManoObraRefs(
    Expression<bool> Function($$PagosManoObraTableFilterComposer f) f,
  ) {
    final $$PagosManoObraTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableFilterComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ajustesCosechaRefs(
    Expression<bool> Function($$AjustesCosechaTableFilterComposer f) f,
  ) {
    final $$AjustesCosechaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ajustesCosecha,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AjustesCosechaTableFilterComposer(
            $db: $db,
            $table: $db.ajustesCosecha,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LotesTableOrderingComposer
    extends Composer<_$AppDatabase, $LotesTable> {
  $$LotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCosecha => $composableBuilder(
    column: $table.fechaCosecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cajasCosechadasTotal => $composableBuilder(
    column: $table.cajasCosechadasTotal,
    builder: (column) => ColumnOrderings(column),
  );

  $$CultivosTableOrderingComposer get cultivoId {
    final $$CultivosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cultivoId,
      referencedTable: $db.cultivos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CultivosTableOrderingComposer(
            $db: $db,
            $table: $db.cultivos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableOrderingComposer get sectorId {
    final $$SectoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableOrderingComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LotesTable> {
  $$LotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaCosecha => $composableBuilder(
    column: $table.fechaCosecha,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<int> get cajasCosechadasTotal => $composableBuilder(
    column: $table.cajasCosechadasTotal,
    builder: (column) => column,
  );

  $$CultivosTableAnnotationComposer get cultivoId {
    final $$CultivosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cultivoId,
      referencedTable: $db.cultivos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CultivosTableAnnotationComposer(
            $db: $db,
            $table: $db.cultivos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableAnnotationComposer get sectorId {
    final $$SectoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableAnnotationComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> loteClasificacionesRefs<T extends Object>(
    Expression<T> Function($$LoteClasificacionesTableAnnotationComposer a) f,
  ) {
    final $$LoteClasificacionesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.loteClasificaciones,
          getReferencedColumn: (t) => t.loteId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LoteClasificacionesTableAnnotationComposer(
                $db: $db,
                $table: $db.loteClasificaciones,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> ventasRefs<T extends Object>(
    Expression<T> Function($$VentasTableAnnotationComposer a) f,
  ) {
    final $$VentasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableAnnotationComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mermasRefs<T extends Object>(
    Expression<T> Function($$MermasTableAnnotationComposer a) f,
  ) {
    final $$MermasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mermas,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MermasTableAnnotationComposer(
            $db: $db,
            $table: $db.mermas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> gastosRefs<T extends Object>(
    Expression<T> Function($$GastosTableAnnotationComposer a) f,
  ) {
    final $$GastosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableAnnotationComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagosManoObraRefs<T extends Object>(
    Expression<T> Function($$PagosManoObraTableAnnotationComposer a) f,
  ) {
    final $$PagosManoObraTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableAnnotationComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ajustesCosechaRefs<T extends Object>(
    Expression<T> Function($$AjustesCosechaTableAnnotationComposer a) f,
  ) {
    final $$AjustesCosechaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ajustesCosecha,
      getReferencedColumn: (t) => t.loteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AjustesCosechaTableAnnotationComposer(
            $db: $db,
            $table: $db.ajustesCosecha,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LotesTable,
          LoteRow,
          $$LotesTableFilterComposer,
          $$LotesTableOrderingComposer,
          $$LotesTableAnnotationComposer,
          $$LotesTableCreateCompanionBuilder,
          $$LotesTableUpdateCompanionBuilder,
          (LoteRow, $$LotesTableReferences),
          LoteRow,
          PrefetchHooks Function({
            bool cultivoId,
            bool sectorId,
            bool loteClasificacionesRefs,
            bool ventasRefs,
            bool mermasRefs,
            bool gastosRefs,
            bool pagosManoObraRefs,
            bool ajustesCosechaRefs,
          })
        > {
  $$LotesTableTableManager(_$AppDatabase db, $LotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> cultivoId = const Value.absent(),
                Value<String> sectorId = const Value.absent(),
                Value<DateTime> fechaCosecha = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> cajasCosechadasTotal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LotesCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                cultivoId: cultivoId,
                sectorId: sectorId,
                fechaCosecha: fechaCosecha,
                estado: estado,
                cajasCosechadasTotal: cajasCosechadasTotal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String cultivoId,
                required String sectorId,
                required DateTime fechaCosecha,
                Value<String> estado = const Value.absent(),
                Value<int> cajasCosechadasTotal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LotesCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                cultivoId: cultivoId,
                sectorId: sectorId,
                fechaCosecha: fechaCosecha,
                estado: estado,
                cajasCosechadasTotal: cajasCosechadasTotal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$LotesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                cultivoId = false,
                sectorId = false,
                loteClasificacionesRefs = false,
                ventasRefs = false,
                mermasRefs = false,
                gastosRefs = false,
                pagosManoObraRefs = false,
                ajustesCosechaRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (loteClasificacionesRefs) db.loteClasificaciones,
                    if (ventasRefs) db.ventas,
                    if (mermasRefs) db.mermas,
                    if (gastosRefs) db.gastos,
                    if (pagosManoObraRefs) db.pagosManoObra,
                    if (ajustesCosechaRefs) db.ajustesCosecha,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (cultivoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cultivoId,
                                    referencedTable: $$LotesTableReferences
                                        ._cultivoIdTable(db),
                                    referencedColumn: $$LotesTableReferences
                                        ._cultivoIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (sectorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sectorId,
                                    referencedTable: $$LotesTableReferences
                                        ._sectorIdTable(db),
                                    referencedColumn: $$LotesTableReferences
                                        ._sectorIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (loteClasificacionesRefs)
                        await $_getPrefetchedData<
                          LoteRow,
                          $LotesTable,
                          LoteClasificacionRow
                        >(
                          currentTable: table,
                          referencedTable: $$LotesTableReferences
                              ._loteClasificacionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesTableReferences(
                                db,
                                table,
                                p0,
                              ).loteClasificacionesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.loteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (ventasRefs)
                        await $_getPrefetchedData<
                          LoteRow,
                          $LotesTable,
                          VentaRow
                        >(
                          currentTable: table,
                          referencedTable: $$LotesTableReferences
                              ._ventasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesTableReferences(db, table, p0).ventasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.loteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (mermasRefs)
                        await $_getPrefetchedData<
                          LoteRow,
                          $LotesTable,
                          MermaRow
                        >(
                          currentTable: table,
                          referencedTable: $$LotesTableReferences
                              ._mermasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesTableReferences(db, table, p0).mermasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.loteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (gastosRefs)
                        await $_getPrefetchedData<
                          LoteRow,
                          $LotesTable,
                          GastoRow
                        >(
                          currentTable: table,
                          referencedTable: $$LotesTableReferences
                              ._gastosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesTableReferences(db, table, p0).gastosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.loteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pagosManoObraRefs)
                        await $_getPrefetchedData<
                          LoteRow,
                          $LotesTable,
                          PagoManoObraRow
                        >(
                          currentTable: table,
                          referencedTable: $$LotesTableReferences
                              ._pagosManoObraRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesTableReferences(
                                db,
                                table,
                                p0,
                              ).pagosManoObraRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.loteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (ajustesCosechaRefs)
                        await $_getPrefetchedData<
                          LoteRow,
                          $LotesTable,
                          AjusteCosechaRow
                        >(
                          currentTable: table,
                          referencedTable: $$LotesTableReferences
                              ._ajustesCosechaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesTableReferences(
                                db,
                                table,
                                p0,
                              ).ajustesCosechaRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.loteId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LotesTable,
      LoteRow,
      $$LotesTableFilterComposer,
      $$LotesTableOrderingComposer,
      $$LotesTableAnnotationComposer,
      $$LotesTableCreateCompanionBuilder,
      $$LotesTableUpdateCompanionBuilder,
      (LoteRow, $$LotesTableReferences),
      LoteRow,
      PrefetchHooks Function({
        bool cultivoId,
        bool sectorId,
        bool loteClasificacionesRefs,
        bool ventasRefs,
        bool mermasRefs,
        bool gastosRefs,
        bool pagosManoObraRefs,
        bool ajustesCosechaRefs,
      })
    >;
typedef $$LoteClasificacionesTableCreateCompanionBuilder =
    LoteClasificacionesCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String loteId,
      required String clasificacionId,
      required int cantidadCajas,
      Value<int> rowid,
    });
typedef $$LoteClasificacionesTableUpdateCompanionBuilder =
    LoteClasificacionesCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> loteId,
      Value<String> clasificacionId,
      Value<int> cantidadCajas,
      Value<int> rowid,
    });

final class $$LoteClasificacionesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LoteClasificacionesTable,
          LoteClasificacionRow
        > {
  $$LoteClasificacionesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LotesTable _loteIdTable(_$AppDatabase db) => db.lotes.createAlias(
    $_aliasNameGenerator(db.loteClasificaciones.loteId, db.lotes.id),
  );

  $$LotesTableProcessedTableManager get loteId {
    final $_column = $_itemColumn<String>('lote_id')!;

    final manager = $$LotesTableTableManager(
      $_db,
      $_db.lotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ClasificacionesTable _clasificacionIdTable(_$AppDatabase db) =>
      db.clasificaciones.createAlias(
        $_aliasNameGenerator(
          db.loteClasificaciones.clasificacionId,
          db.clasificaciones.id,
        ),
      );

  $$ClasificacionesTableProcessedTableManager get clasificacionId {
    final $_column = $_itemColumn<String>('clasificacion_id')!;

    final manager = $$ClasificacionesTableTableManager(
      $_db,
      $_db.clasificaciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clasificacionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LoteClasificacionesTableFilterComposer
    extends Composer<_$AppDatabase, $LoteClasificacionesTable> {
  $$LoteClasificacionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => ColumnFilters(column),
  );

  $$LotesTableFilterComposer get loteId {
    final $$LotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableFilterComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableFilterComposer get clasificacionId {
    final $$ClasificacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableFilterComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoteClasificacionesTableOrderingComposer
    extends Composer<_$AppDatabase, $LoteClasificacionesTable> {
  $$LoteClasificacionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => ColumnOrderings(column),
  );

  $$LotesTableOrderingComposer get loteId {
    final $$LotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableOrderingComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableOrderingComposer get clasificacionId {
    final $$ClasificacionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableOrderingComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoteClasificacionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoteClasificacionesTable> {
  $$LoteClasificacionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => column,
  );

  $$LotesTableAnnotationComposer get loteId {
    final $$LotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableAnnotationComposer get clasificacionId {
    final $$ClasificacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoteClasificacionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoteClasificacionesTable,
          LoteClasificacionRow,
          $$LoteClasificacionesTableFilterComposer,
          $$LoteClasificacionesTableOrderingComposer,
          $$LoteClasificacionesTableAnnotationComposer,
          $$LoteClasificacionesTableCreateCompanionBuilder,
          $$LoteClasificacionesTableUpdateCompanionBuilder,
          (LoteClasificacionRow, $$LoteClasificacionesTableReferences),
          LoteClasificacionRow,
          PrefetchHooks Function({bool loteId, bool clasificacionId})
        > {
  $$LoteClasificacionesTableTableManager(
    _$AppDatabase db,
    $LoteClasificacionesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoteClasificacionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoteClasificacionesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LoteClasificacionesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> loteId = const Value.absent(),
                Value<String> clasificacionId = const Value.absent(),
                Value<int> cantidadCajas = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoteClasificacionesCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                loteId: loteId,
                clasificacionId: clasificacionId,
                cantidadCajas: cantidadCajas,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String loteId,
                required String clasificacionId,
                required int cantidadCajas,
                Value<int> rowid = const Value.absent(),
              }) => LoteClasificacionesCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                loteId: loteId,
                clasificacionId: clasificacionId,
                cantidadCajas: cantidadCajas,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LoteClasificacionesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({loteId = false, clasificacionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (loteId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.loteId,
                                referencedTable:
                                    $$LoteClasificacionesTableReferences
                                        ._loteIdTable(db),
                                referencedColumn:
                                    $$LoteClasificacionesTableReferences
                                        ._loteIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (clasificacionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.clasificacionId,
                                referencedTable:
                                    $$LoteClasificacionesTableReferences
                                        ._clasificacionIdTable(db),
                                referencedColumn:
                                    $$LoteClasificacionesTableReferences
                                        ._clasificacionIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LoteClasificacionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoteClasificacionesTable,
      LoteClasificacionRow,
      $$LoteClasificacionesTableFilterComposer,
      $$LoteClasificacionesTableOrderingComposer,
      $$LoteClasificacionesTableAnnotationComposer,
      $$LoteClasificacionesTableCreateCompanionBuilder,
      $$LoteClasificacionesTableUpdateCompanionBuilder,
      (LoteClasificacionRow, $$LoteClasificacionesTableReferences),
      LoteClasificacionRow,
      PrefetchHooks Function({bool loteId, bool clasificacionId})
    >;
typedef $$VentasTableCreateCompanionBuilder =
    VentasCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String loteId,
      Value<String?> clienteId,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$VentasTableUpdateCompanionBuilder =
    VentasCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> loteId,
      Value<String?> clienteId,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$VentasTableReferences
    extends BaseReferences<_$AppDatabase, $VentasTable, VentaRow> {
  $$VentasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LotesTable _loteIdTable(_$AppDatabase db) =>
      db.lotes.createAlias($_aliasNameGenerator(db.ventas.loteId, db.lotes.id));

  $$LotesTableProcessedTableManager get loteId {
    final $_column = $_itemColumn<String>('lote_id')!;

    final manager = $$LotesTableTableManager(
      $_db,
      $_db.lotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ClientesTable _clienteIdTable(_$AppDatabase db) => db.clientes
      .createAlias($_aliasNameGenerator(db.ventas.clienteId, db.clientes.id));

  $$ClientesTableProcessedTableManager? get clienteId {
    final $_column = $_itemColumn<String>('cliente_id');
    if ($_column == null) return null;
    final manager = $$ClientesTableTableManager(
      $_db,
      $_db.clientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AnulacionesVentaTable, List<AnulacionVentaRow>>
  _anulacionesVentaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anulacionesVenta,
    aliasName: $_aliasNameGenerator(db.ventas.id, db.anulacionesVenta.ventaId),
  );

  $$AnulacionesVentaTableProcessedTableManager get anulacionesVentaRefs {
    final manager = $$AnulacionesVentaTableTableManager(
      $_db,
      $_db.anulacionesVenta,
    ).filter((f) => f.ventaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _anulacionesVentaRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VentaDetallesTable, List<VentaDetalleRow>>
  _ventaDetallesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ventaDetalles,
    aliasName: $_aliasNameGenerator(db.ventas.id, db.ventaDetalles.ventaId),
  );

  $$VentaDetallesTableProcessedTableManager get ventaDetallesRefs {
    final manager = $$VentaDetallesTableTableManager(
      $_db,
      $_db.ventaDetalles,
    ).filter((f) => f.ventaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ventaDetallesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VentasTableFilterComposer
    extends Composer<_$AppDatabase, $VentasTable> {
  $$VentasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$LotesTableFilterComposer get loteId {
    final $$LotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableFilterComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClientesTableFilterComposer get clienteId {
    final $$ClientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableFilterComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> anulacionesVentaRefs(
    Expression<bool> Function($$AnulacionesVentaTableFilterComposer f) f,
  ) {
    final $$AnulacionesVentaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anulacionesVenta,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnulacionesVentaTableFilterComposer(
            $db: $db,
            $table: $db.anulacionesVenta,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ventaDetallesRefs(
    Expression<bool> Function($$VentaDetallesTableFilterComposer f) f,
  ) {
    final $$VentaDetallesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ventaDetalles,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentaDetallesTableFilterComposer(
            $db: $db,
            $table: $db.ventaDetalles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VentasTableOrderingComposer
    extends Composer<_$AppDatabase, $VentasTable> {
  $$VentasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$LotesTableOrderingComposer get loteId {
    final $$LotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableOrderingComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClientesTableOrderingComposer get clienteId {
    final $$ClientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableOrderingComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VentasTableAnnotationComposer
    extends Composer<_$AppDatabase, $VentasTable> {
  $$VentasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$LotesTableAnnotationComposer get loteId {
    final $$LotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClientesTableAnnotationComposer get clienteId {
    final $$ClientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableAnnotationComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> anulacionesVentaRefs<T extends Object>(
    Expression<T> Function($$AnulacionesVentaTableAnnotationComposer a) f,
  ) {
    final $$AnulacionesVentaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anulacionesVenta,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnulacionesVentaTableAnnotationComposer(
            $db: $db,
            $table: $db.anulacionesVenta,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ventaDetallesRefs<T extends Object>(
    Expression<T> Function($$VentaDetallesTableAnnotationComposer a) f,
  ) {
    final $$VentaDetallesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ventaDetalles,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentaDetallesTableAnnotationComposer(
            $db: $db,
            $table: $db.ventaDetalles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VentasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VentasTable,
          VentaRow,
          $$VentasTableFilterComposer,
          $$VentasTableOrderingComposer,
          $$VentasTableAnnotationComposer,
          $$VentasTableCreateCompanionBuilder,
          $$VentasTableUpdateCompanionBuilder,
          (VentaRow, $$VentasTableReferences),
          VentaRow,
          PrefetchHooks Function({
            bool loteId,
            bool clienteId,
            bool anulacionesVentaRefs,
            bool ventaDetallesRefs,
          })
        > {
  $$VentasTableTableManager(_$AppDatabase db, $VentasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VentasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VentasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VentasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> loteId = const Value.absent(),
                Value<String?> clienteId = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VentasCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                loteId: loteId,
                clienteId: clienteId,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String loteId,
                Value<String?> clienteId = const Value.absent(),
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => VentasCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                loteId: loteId,
                clienteId: clienteId,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$VentasTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                loteId = false,
                clienteId = false,
                anulacionesVentaRefs = false,
                ventaDetallesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (anulacionesVentaRefs) db.anulacionesVenta,
                    if (ventaDetallesRefs) db.ventaDetalles,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (loteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.loteId,
                                    referencedTable: $$VentasTableReferences
                                        ._loteIdTable(db),
                                    referencedColumn: $$VentasTableReferences
                                        ._loteIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (clienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.clienteId,
                                    referencedTable: $$VentasTableReferences
                                        ._clienteIdTable(db),
                                    referencedColumn: $$VentasTableReferences
                                        ._clienteIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (anulacionesVentaRefs)
                        await $_getPrefetchedData<
                          VentaRow,
                          $VentasTable,
                          AnulacionVentaRow
                        >(
                          currentTable: table,
                          referencedTable: $$VentasTableReferences
                              ._anulacionesVentaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VentasTableReferences(
                                db,
                                table,
                                p0,
                              ).anulacionesVentaRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.ventaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (ventaDetallesRefs)
                        await $_getPrefetchedData<
                          VentaRow,
                          $VentasTable,
                          VentaDetalleRow
                        >(
                          currentTable: table,
                          referencedTable: $$VentasTableReferences
                              ._ventaDetallesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VentasTableReferences(
                                db,
                                table,
                                p0,
                              ).ventaDetallesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.ventaId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VentasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VentasTable,
      VentaRow,
      $$VentasTableFilterComposer,
      $$VentasTableOrderingComposer,
      $$VentasTableAnnotationComposer,
      $$VentasTableCreateCompanionBuilder,
      $$VentasTableUpdateCompanionBuilder,
      (VentaRow, $$VentasTableReferences),
      VentaRow,
      PrefetchHooks Function({
        bool loteId,
        bool clienteId,
        bool anulacionesVentaRefs,
        bool ventaDetallesRefs,
      })
    >;
typedef $$AnulacionesVentaTableCreateCompanionBuilder =
    AnulacionesVentaCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String ventaId,
      Value<String?> motivo,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$AnulacionesVentaTableUpdateCompanionBuilder =
    AnulacionesVentaCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> ventaId,
      Value<String?> motivo,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$AnulacionesVentaTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AnulacionesVentaTable,
          AnulacionVentaRow
        > {
  $$AnulacionesVentaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VentasTable _ventaIdTable(_$AppDatabase db) => db.ventas.createAlias(
    $_aliasNameGenerator(db.anulacionesVenta.ventaId, db.ventas.id),
  );

  $$VentasTableProcessedTableManager get ventaId {
    final $_column = $_itemColumn<String>('venta_id')!;

    final manager = $$VentasTableTableManager(
      $_db,
      $_db.ventas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ventaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnulacionesVentaTableFilterComposer
    extends Composer<_$AppDatabase, $AnulacionesVentaTable> {
  $$AnulacionesVentaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$VentasTableFilterComposer get ventaId {
    final $$VentasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableFilterComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesVentaTableOrderingComposer
    extends Composer<_$AppDatabase, $AnulacionesVentaTable> {
  $$AnulacionesVentaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$VentasTableOrderingComposer get ventaId {
    final $$VentasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableOrderingComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesVentaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnulacionesVentaTable> {
  $$AnulacionesVentaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$VentasTableAnnotationComposer get ventaId {
    final $$VentasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableAnnotationComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesVentaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnulacionesVentaTable,
          AnulacionVentaRow,
          $$AnulacionesVentaTableFilterComposer,
          $$AnulacionesVentaTableOrderingComposer,
          $$AnulacionesVentaTableAnnotationComposer,
          $$AnulacionesVentaTableCreateCompanionBuilder,
          $$AnulacionesVentaTableUpdateCompanionBuilder,
          (AnulacionVentaRow, $$AnulacionesVentaTableReferences),
          AnulacionVentaRow,
          PrefetchHooks Function({bool ventaId})
        > {
  $$AnulacionesVentaTableTableManager(
    _$AppDatabase db,
    $AnulacionesVentaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnulacionesVentaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnulacionesVentaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnulacionesVentaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> ventaId = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnulacionesVentaCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                ventaId: ventaId,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String ventaId,
                Value<String?> motivo = const Value.absent(),
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => AnulacionesVentaCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                ventaId: ventaId,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AnulacionesVentaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ventaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ventaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.ventaId,
                                referencedTable:
                                    $$AnulacionesVentaTableReferences
                                        ._ventaIdTable(db),
                                referencedColumn:
                                    $$AnulacionesVentaTableReferences
                                        ._ventaIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AnulacionesVentaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnulacionesVentaTable,
      AnulacionVentaRow,
      $$AnulacionesVentaTableFilterComposer,
      $$AnulacionesVentaTableOrderingComposer,
      $$AnulacionesVentaTableAnnotationComposer,
      $$AnulacionesVentaTableCreateCompanionBuilder,
      $$AnulacionesVentaTableUpdateCompanionBuilder,
      (AnulacionVentaRow, $$AnulacionesVentaTableReferences),
      AnulacionVentaRow,
      PrefetchHooks Function({bool ventaId})
    >;
typedef $$VentaDetallesTableCreateCompanionBuilder =
    VentaDetallesCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String ventaId,
      required String clasificacionId,
      required int cantidadCajas,
      required int precioUnitarioCentavos,
      required int subtotalCentavos,
      Value<int> rowid,
    });
typedef $$VentaDetallesTableUpdateCompanionBuilder =
    VentaDetallesCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> ventaId,
      Value<String> clasificacionId,
      Value<int> cantidadCajas,
      Value<int> precioUnitarioCentavos,
      Value<int> subtotalCentavos,
      Value<int> rowid,
    });

final class $$VentaDetallesTableReferences
    extends
        BaseReferences<_$AppDatabase, $VentaDetallesTable, VentaDetalleRow> {
  $$VentaDetallesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VentasTable _ventaIdTable(_$AppDatabase db) => db.ventas.createAlias(
    $_aliasNameGenerator(db.ventaDetalles.ventaId, db.ventas.id),
  );

  $$VentasTableProcessedTableManager get ventaId {
    final $_column = $_itemColumn<String>('venta_id')!;

    final manager = $$VentasTableTableManager(
      $_db,
      $_db.ventas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ventaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ClasificacionesTable _clasificacionIdTable(_$AppDatabase db) =>
      db.clasificaciones.createAlias(
        $_aliasNameGenerator(
          db.ventaDetalles.clasificacionId,
          db.clasificaciones.id,
        ),
      );

  $$ClasificacionesTableProcessedTableManager get clasificacionId {
    final $_column = $_itemColumn<String>('clasificacion_id')!;

    final manager = $$ClasificacionesTableTableManager(
      $_db,
      $_db.clasificaciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clasificacionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VentaDetallesTableFilterComposer
    extends Composer<_$AppDatabase, $VentaDetallesTable> {
  $$VentaDetallesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get precioUnitarioCentavos => $composableBuilder(
    column: $table.precioUnitarioCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotalCentavos => $composableBuilder(
    column: $table.subtotalCentavos,
    builder: (column) => ColumnFilters(column),
  );

  $$VentasTableFilterComposer get ventaId {
    final $$VentasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableFilterComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableFilterComposer get clasificacionId {
    final $$ClasificacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableFilterComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VentaDetallesTableOrderingComposer
    extends Composer<_$AppDatabase, $VentaDetallesTable> {
  $$VentaDetallesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get precioUnitarioCentavos => $composableBuilder(
    column: $table.precioUnitarioCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotalCentavos => $composableBuilder(
    column: $table.subtotalCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  $$VentasTableOrderingComposer get ventaId {
    final $$VentasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableOrderingComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableOrderingComposer get clasificacionId {
    final $$ClasificacionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableOrderingComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VentaDetallesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VentaDetallesTable> {
  $$VentaDetallesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => column,
  );

  GeneratedColumn<int> get precioUnitarioCentavos => $composableBuilder(
    column: $table.precioUnitarioCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subtotalCentavos => $composableBuilder(
    column: $table.subtotalCentavos,
    builder: (column) => column,
  );

  $$VentasTableAnnotationComposer get ventaId {
    final $$VentasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.ventas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VentasTableAnnotationComposer(
            $db: $db,
            $table: $db.ventas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableAnnotationComposer get clasificacionId {
    final $$ClasificacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VentaDetallesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VentaDetallesTable,
          VentaDetalleRow,
          $$VentaDetallesTableFilterComposer,
          $$VentaDetallesTableOrderingComposer,
          $$VentaDetallesTableAnnotationComposer,
          $$VentaDetallesTableCreateCompanionBuilder,
          $$VentaDetallesTableUpdateCompanionBuilder,
          (VentaDetalleRow, $$VentaDetallesTableReferences),
          VentaDetalleRow,
          PrefetchHooks Function({bool ventaId, bool clasificacionId})
        > {
  $$VentaDetallesTableTableManager(_$AppDatabase db, $VentaDetallesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VentaDetallesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VentaDetallesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VentaDetallesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> ventaId = const Value.absent(),
                Value<String> clasificacionId = const Value.absent(),
                Value<int> cantidadCajas = const Value.absent(),
                Value<int> precioUnitarioCentavos = const Value.absent(),
                Value<int> subtotalCentavos = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VentaDetallesCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                ventaId: ventaId,
                clasificacionId: clasificacionId,
                cantidadCajas: cantidadCajas,
                precioUnitarioCentavos: precioUnitarioCentavos,
                subtotalCentavos: subtotalCentavos,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String ventaId,
                required String clasificacionId,
                required int cantidadCajas,
                required int precioUnitarioCentavos,
                required int subtotalCentavos,
                Value<int> rowid = const Value.absent(),
              }) => VentaDetallesCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                ventaId: ventaId,
                clasificacionId: clasificacionId,
                cantidadCajas: cantidadCajas,
                precioUnitarioCentavos: precioUnitarioCentavos,
                subtotalCentavos: subtotalCentavos,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VentaDetallesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ventaId = false, clasificacionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ventaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.ventaId,
                                referencedTable: $$VentaDetallesTableReferences
                                    ._ventaIdTable(db),
                                referencedColumn: $$VentaDetallesTableReferences
                                    ._ventaIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (clasificacionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.clasificacionId,
                                referencedTable: $$VentaDetallesTableReferences
                                    ._clasificacionIdTable(db),
                                referencedColumn: $$VentaDetallesTableReferences
                                    ._clasificacionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VentaDetallesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VentaDetallesTable,
      VentaDetalleRow,
      $$VentaDetallesTableFilterComposer,
      $$VentaDetallesTableOrderingComposer,
      $$VentaDetallesTableAnnotationComposer,
      $$VentaDetallesTableCreateCompanionBuilder,
      $$VentaDetallesTableUpdateCompanionBuilder,
      (VentaDetalleRow, $$VentaDetallesTableReferences),
      VentaDetalleRow,
      PrefetchHooks Function({bool ventaId, bool clasificacionId})
    >;
typedef $$MermasTableCreateCompanionBuilder =
    MermasCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String loteId,
      required String clasificacionId,
      required int cantidadCajas,
      Value<String?> motivo,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$MermasTableUpdateCompanionBuilder =
    MermasCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> loteId,
      Value<String> clasificacionId,
      Value<int> cantidadCajas,
      Value<String?> motivo,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$MermasTableReferences
    extends BaseReferences<_$AppDatabase, $MermasTable, MermaRow> {
  $$MermasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LotesTable _loteIdTable(_$AppDatabase db) =>
      db.lotes.createAlias($_aliasNameGenerator(db.mermas.loteId, db.lotes.id));

  $$LotesTableProcessedTableManager get loteId {
    final $_column = $_itemColumn<String>('lote_id')!;

    final manager = $$LotesTableTableManager(
      $_db,
      $_db.lotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ClasificacionesTable _clasificacionIdTable(_$AppDatabase db) =>
      db.clasificaciones.createAlias(
        $_aliasNameGenerator(db.mermas.clasificacionId, db.clasificaciones.id),
      );

  $$ClasificacionesTableProcessedTableManager get clasificacionId {
    final $_column = $_itemColumn<String>('clasificacion_id')!;

    final manager = $$ClasificacionesTableTableManager(
      $_db,
      $_db.clasificaciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clasificacionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MermasTableFilterComposer
    extends Composer<_$AppDatabase, $MermasTable> {
  $$MermasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$LotesTableFilterComposer get loteId {
    final $$LotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableFilterComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableFilterComposer get clasificacionId {
    final $$ClasificacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableFilterComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MermasTableOrderingComposer
    extends Composer<_$AppDatabase, $MermasTable> {
  $$MermasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$LotesTableOrderingComposer get loteId {
    final $$LotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableOrderingComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableOrderingComposer get clasificacionId {
    final $$ClasificacionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableOrderingComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MermasTableAnnotationComposer
    extends Composer<_$AppDatabase, $MermasTable> {
  $$MermasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$LotesTableAnnotationComposer get loteId {
    final $$LotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableAnnotationComposer get clasificacionId {
    final $$ClasificacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MermasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MermasTable,
          MermaRow,
          $$MermasTableFilterComposer,
          $$MermasTableOrderingComposer,
          $$MermasTableAnnotationComposer,
          $$MermasTableCreateCompanionBuilder,
          $$MermasTableUpdateCompanionBuilder,
          (MermaRow, $$MermasTableReferences),
          MermaRow,
          PrefetchHooks Function({bool loteId, bool clasificacionId})
        > {
  $$MermasTableTableManager(_$AppDatabase db, $MermasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MermasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MermasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MermasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> loteId = const Value.absent(),
                Value<String> clasificacionId = const Value.absent(),
                Value<int> cantidadCajas = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MermasCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                loteId: loteId,
                clasificacionId: clasificacionId,
                cantidadCajas: cantidadCajas,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String loteId,
                required String clasificacionId,
                required int cantidadCajas,
                Value<String?> motivo = const Value.absent(),
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => MermasCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                loteId: loteId,
                clasificacionId: clasificacionId,
                cantidadCajas: cantidadCajas,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$MermasTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({loteId = false, clasificacionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (loteId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.loteId,
                                referencedTable: $$MermasTableReferences
                                    ._loteIdTable(db),
                                referencedColumn: $$MermasTableReferences
                                    ._loteIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (clasificacionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.clasificacionId,
                                referencedTable: $$MermasTableReferences
                                    ._clasificacionIdTable(db),
                                referencedColumn: $$MermasTableReferences
                                    ._clasificacionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MermasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MermasTable,
      MermaRow,
      $$MermasTableFilterComposer,
      $$MermasTableOrderingComposer,
      $$MermasTableAnnotationComposer,
      $$MermasTableCreateCompanionBuilder,
      $$MermasTableUpdateCompanionBuilder,
      (MermaRow, $$MermasTableReferences),
      MermaRow,
      PrefetchHooks Function({bool loteId, bool clasificacionId})
    >;
typedef $$MovimientosCajaTableCreateCompanionBuilder =
    MovimientosCajaCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String tipoMovimiento,
      required int cantidad,
      required DateTime fecha,
      Value<String?> referenciaTipo,
      Value<String?> referenciaId,
      Value<int> rowid,
    });
typedef $$MovimientosCajaTableUpdateCompanionBuilder =
    MovimientosCajaCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> tipoMovimiento,
      Value<int> cantidad,
      Value<DateTime> fecha,
      Value<String?> referenciaTipo,
      Value<String?> referenciaId,
      Value<int> rowid,
    });

class $$MovimientosCajaTableFilterComposer
    extends Composer<_$AppDatabase, $MovimientosCajaTable> {
  $$MovimientosCajaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoMovimiento => $composableBuilder(
    column: $table.tipoMovimiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenciaTipo => $composableBuilder(
    column: $table.referenciaTipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenciaId => $composableBuilder(
    column: $table.referenciaId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MovimientosCajaTableOrderingComposer
    extends Composer<_$AppDatabase, $MovimientosCajaTable> {
  $$MovimientosCajaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoMovimiento => $composableBuilder(
    column: $table.tipoMovimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenciaTipo => $composableBuilder(
    column: $table.referenciaTipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenciaId => $composableBuilder(
    column: $table.referenciaId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MovimientosCajaTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovimientosCajaTable> {
  $$MovimientosCajaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoMovimiento => $composableBuilder(
    column: $table.tipoMovimiento,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get referenciaTipo => $composableBuilder(
    column: $table.referenciaTipo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenciaId => $composableBuilder(
    column: $table.referenciaId,
    builder: (column) => column,
  );
}

class $$MovimientosCajaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MovimientosCajaTable,
          MovimientoCajaRow,
          $$MovimientosCajaTableFilterComposer,
          $$MovimientosCajaTableOrderingComposer,
          $$MovimientosCajaTableAnnotationComposer,
          $$MovimientosCajaTableCreateCompanionBuilder,
          $$MovimientosCajaTableUpdateCompanionBuilder,
          (
            MovimientoCajaRow,
            BaseReferences<
              _$AppDatabase,
              $MovimientosCajaTable,
              MovimientoCajaRow
            >,
          ),
          MovimientoCajaRow,
          PrefetchHooks Function()
        > {
  $$MovimientosCajaTableTableManager(
    _$AppDatabase db,
    $MovimientosCajaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovimientosCajaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovimientosCajaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovimientosCajaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> tipoMovimiento = const Value.absent(),
                Value<int> cantidad = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<String?> referenciaTipo = const Value.absent(),
                Value<String?> referenciaId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovimientosCajaCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                tipoMovimiento: tipoMovimiento,
                cantidad: cantidad,
                fecha: fecha,
                referenciaTipo: referenciaTipo,
                referenciaId: referenciaId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String tipoMovimiento,
                required int cantidad,
                required DateTime fecha,
                Value<String?> referenciaTipo = const Value.absent(),
                Value<String?> referenciaId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovimientosCajaCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                tipoMovimiento: tipoMovimiento,
                cantidad: cantidad,
                fecha: fecha,
                referenciaTipo: referenciaTipo,
                referenciaId: referenciaId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MovimientosCajaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MovimientosCajaTable,
      MovimientoCajaRow,
      $$MovimientosCajaTableFilterComposer,
      $$MovimientosCajaTableOrderingComposer,
      $$MovimientosCajaTableAnnotationComposer,
      $$MovimientosCajaTableCreateCompanionBuilder,
      $$MovimientosCajaTableUpdateCompanionBuilder,
      (
        MovimientoCajaRow,
        BaseReferences<_$AppDatabase, $MovimientosCajaTable, MovimientoCajaRow>,
      ),
      MovimientoCajaRow,
      PrefetchHooks Function()
    >;
typedef $$GastosTableCreateCompanionBuilder =
    GastosCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String categoriaId,
      Value<String?> sectorId,
      Value<String?> loteId,
      Value<String?> descripcion,
      required int montoCentavos,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$GastosTableUpdateCompanionBuilder =
    GastosCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> categoriaId,
      Value<String?> sectorId,
      Value<String?> loteId,
      Value<String?> descripcion,
      Value<int> montoCentavos,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$GastosTableReferences
    extends BaseReferences<_$AppDatabase, $GastosTable, GastoRow> {
  $$GastosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriasGastoTable _categoriaIdTable(_$AppDatabase db) =>
      db.categoriasGasto.createAlias(
        $_aliasNameGenerator(db.gastos.categoriaId, db.categoriasGasto.id),
      );

  $$CategoriasGastoTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<String>('categoria_id')!;

    final manager = $$CategoriasGastoTableTableManager(
      $_db,
      $_db.categoriasGasto,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SectoresTable _sectorIdTable(_$AppDatabase db) => db.sectores
      .createAlias($_aliasNameGenerator(db.gastos.sectorId, db.sectores.id));

  $$SectoresTableProcessedTableManager? get sectorId {
    final $_column = $_itemColumn<String>('sector_id');
    if ($_column == null) return null;
    final manager = $$SectoresTableTableManager(
      $_db,
      $_db.sectores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LotesTable _loteIdTable(_$AppDatabase db) =>
      db.lotes.createAlias($_aliasNameGenerator(db.gastos.loteId, db.lotes.id));

  $$LotesTableProcessedTableManager? get loteId {
    final $_column = $_itemColumn<String>('lote_id');
    if ($_column == null) return null;
    final manager = $$LotesTableTableManager(
      $_db,
      $_db.lotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AnulacionesGastoTable, List<AnulacionGastoRow>>
  _anulacionesGastoRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anulacionesGasto,
    aliasName: $_aliasNameGenerator(db.gastos.id, db.anulacionesGasto.gastoId),
  );

  $$AnulacionesGastoTableProcessedTableManager get anulacionesGastoRefs {
    final manager = $$AnulacionesGastoTableTableManager(
      $_db,
      $_db.anulacionesGasto,
    ).filter((f) => f.gastoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _anulacionesGastoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GastosTableFilterComposer
    extends Composer<_$AppDatabase, $GastosTable> {
  $$GastosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoCentavos => $composableBuilder(
    column: $table.montoCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriasGastoTableFilterComposer get categoriaId {
    final $$CategoriasGastoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasGasto,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasGastoTableFilterComposer(
            $db: $db,
            $table: $db.categoriasGasto,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableFilterComposer get sectorId {
    final $$SectoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableFilterComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesTableFilterComposer get loteId {
    final $$LotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableFilterComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> anulacionesGastoRefs(
    Expression<bool> Function($$AnulacionesGastoTableFilterComposer f) f,
  ) {
    final $$AnulacionesGastoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anulacionesGasto,
      getReferencedColumn: (t) => t.gastoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnulacionesGastoTableFilterComposer(
            $db: $db,
            $table: $db.anulacionesGasto,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GastosTableOrderingComposer
    extends Composer<_$AppDatabase, $GastosTable> {
  $$GastosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoCentavos => $composableBuilder(
    column: $table.montoCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriasGastoTableOrderingComposer get categoriaId {
    final $$CategoriasGastoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasGasto,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasGastoTableOrderingComposer(
            $db: $db,
            $table: $db.categoriasGasto,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableOrderingComposer get sectorId {
    final $$SectoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableOrderingComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesTableOrderingComposer get loteId {
    final $$LotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableOrderingComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GastosTableAnnotationComposer
    extends Composer<_$AppDatabase, $GastosTable> {
  $$GastosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoCentavos => $composableBuilder(
    column: $table.montoCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$CategoriasGastoTableAnnotationComposer get categoriaId {
    final $$CategoriasGastoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasGasto,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasGastoTableAnnotationComposer(
            $db: $db,
            $table: $db.categoriasGasto,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableAnnotationComposer get sectorId {
    final $$SectoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableAnnotationComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesTableAnnotationComposer get loteId {
    final $$LotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> anulacionesGastoRefs<T extends Object>(
    Expression<T> Function($$AnulacionesGastoTableAnnotationComposer a) f,
  ) {
    final $$AnulacionesGastoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anulacionesGasto,
      getReferencedColumn: (t) => t.gastoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnulacionesGastoTableAnnotationComposer(
            $db: $db,
            $table: $db.anulacionesGasto,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GastosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GastosTable,
          GastoRow,
          $$GastosTableFilterComposer,
          $$GastosTableOrderingComposer,
          $$GastosTableAnnotationComposer,
          $$GastosTableCreateCompanionBuilder,
          $$GastosTableUpdateCompanionBuilder,
          (GastoRow, $$GastosTableReferences),
          GastoRow,
          PrefetchHooks Function({
            bool categoriaId,
            bool sectorId,
            bool loteId,
            bool anulacionesGastoRefs,
          })
        > {
  $$GastosTableTableManager(_$AppDatabase db, $GastosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GastosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GastosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GastosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> categoriaId = const Value.absent(),
                Value<String?> sectorId = const Value.absent(),
                Value<String?> loteId = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<int> montoCentavos = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GastosCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                categoriaId: categoriaId,
                sectorId: sectorId,
                loteId: loteId,
                descripcion: descripcion,
                montoCentavos: montoCentavos,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String categoriaId,
                Value<String?> sectorId = const Value.absent(),
                Value<String?> loteId = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                required int montoCentavos,
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => GastosCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                categoriaId: categoriaId,
                sectorId: sectorId,
                loteId: loteId,
                descripcion: descripcion,
                montoCentavos: montoCentavos,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$GastosTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoriaId = false,
                sectorId = false,
                loteId = false,
                anulacionesGastoRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (anulacionesGastoRefs) db.anulacionesGasto,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoriaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoriaId,
                                    referencedTable: $$GastosTableReferences
                                        ._categoriaIdTable(db),
                                    referencedColumn: $$GastosTableReferences
                                        ._categoriaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (sectorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sectorId,
                                    referencedTable: $$GastosTableReferences
                                        ._sectorIdTable(db),
                                    referencedColumn: $$GastosTableReferences
                                        ._sectorIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (loteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.loteId,
                                    referencedTable: $$GastosTableReferences
                                        ._loteIdTable(db),
                                    referencedColumn: $$GastosTableReferences
                                        ._loteIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (anulacionesGastoRefs)
                        await $_getPrefetchedData<
                          GastoRow,
                          $GastosTable,
                          AnulacionGastoRow
                        >(
                          currentTable: table,
                          referencedTable: $$GastosTableReferences
                              ._anulacionesGastoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GastosTableReferences(
                                db,
                                table,
                                p0,
                              ).anulacionesGastoRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.gastoId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$GastosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GastosTable,
      GastoRow,
      $$GastosTableFilterComposer,
      $$GastosTableOrderingComposer,
      $$GastosTableAnnotationComposer,
      $$GastosTableCreateCompanionBuilder,
      $$GastosTableUpdateCompanionBuilder,
      (GastoRow, $$GastosTableReferences),
      GastoRow,
      PrefetchHooks Function({
        bool categoriaId,
        bool sectorId,
        bool loteId,
        bool anulacionesGastoRefs,
      })
    >;
typedef $$AnulacionesGastoTableCreateCompanionBuilder =
    AnulacionesGastoCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String gastoId,
      Value<String?> motivo,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$AnulacionesGastoTableUpdateCompanionBuilder =
    AnulacionesGastoCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> gastoId,
      Value<String?> motivo,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$AnulacionesGastoTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AnulacionesGastoTable,
          AnulacionGastoRow
        > {
  $$AnulacionesGastoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GastosTable _gastoIdTable(_$AppDatabase db) => db.gastos.createAlias(
    $_aliasNameGenerator(db.anulacionesGasto.gastoId, db.gastos.id),
  );

  $$GastosTableProcessedTableManager get gastoId {
    final $_column = $_itemColumn<String>('gasto_id')!;

    final manager = $$GastosTableTableManager(
      $_db,
      $_db.gastos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_gastoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnulacionesGastoTableFilterComposer
    extends Composer<_$AppDatabase, $AnulacionesGastoTable> {
  $$AnulacionesGastoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$GastosTableFilterComposer get gastoId {
    final $$GastosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.gastoId,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableFilterComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesGastoTableOrderingComposer
    extends Composer<_$AppDatabase, $AnulacionesGastoTable> {
  $$AnulacionesGastoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$GastosTableOrderingComposer get gastoId {
    final $$GastosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.gastoId,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableOrderingComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesGastoTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnulacionesGastoTable> {
  $$AnulacionesGastoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$GastosTableAnnotationComposer get gastoId {
    final $$GastosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.gastoId,
      referencedTable: $db.gastos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GastosTableAnnotationComposer(
            $db: $db,
            $table: $db.gastos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesGastoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnulacionesGastoTable,
          AnulacionGastoRow,
          $$AnulacionesGastoTableFilterComposer,
          $$AnulacionesGastoTableOrderingComposer,
          $$AnulacionesGastoTableAnnotationComposer,
          $$AnulacionesGastoTableCreateCompanionBuilder,
          $$AnulacionesGastoTableUpdateCompanionBuilder,
          (AnulacionGastoRow, $$AnulacionesGastoTableReferences),
          AnulacionGastoRow,
          PrefetchHooks Function({bool gastoId})
        > {
  $$AnulacionesGastoTableTableManager(
    _$AppDatabase db,
    $AnulacionesGastoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnulacionesGastoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnulacionesGastoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnulacionesGastoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> gastoId = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnulacionesGastoCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                gastoId: gastoId,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String gastoId,
                Value<String?> motivo = const Value.absent(),
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => AnulacionesGastoCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                gastoId: gastoId,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AnulacionesGastoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({gastoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (gastoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.gastoId,
                                referencedTable:
                                    $$AnulacionesGastoTableReferences
                                        ._gastoIdTable(db),
                                referencedColumn:
                                    $$AnulacionesGastoTableReferences
                                        ._gastoIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AnulacionesGastoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnulacionesGastoTable,
      AnulacionGastoRow,
      $$AnulacionesGastoTableFilterComposer,
      $$AnulacionesGastoTableOrderingComposer,
      $$AnulacionesGastoTableAnnotationComposer,
      $$AnulacionesGastoTableCreateCompanionBuilder,
      $$AnulacionesGastoTableUpdateCompanionBuilder,
      (AnulacionGastoRow, $$AnulacionesGastoTableReferences),
      AnulacionGastoRow,
      PrefetchHooks Function({bool gastoId})
    >;
typedef $$PagosManoObraTableCreateCompanionBuilder =
    PagosManoObraCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String trabajadorId,
      required String actividadId,
      Value<String?> sectorId,
      Value<String?> loteId,
      required String modalidad,
      required double cantidad,
      required int valorUnitarioCentavos,
      required int montoTotalCentavos,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$PagosManoObraTableUpdateCompanionBuilder =
    PagosManoObraCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> trabajadorId,
      Value<String> actividadId,
      Value<String?> sectorId,
      Value<String?> loteId,
      Value<String> modalidad,
      Value<double> cantidad,
      Value<int> valorUnitarioCentavos,
      Value<int> montoTotalCentavos,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$PagosManoObraTableReferences
    extends
        BaseReferences<_$AppDatabase, $PagosManoObraTable, PagoManoObraRow> {
  $$PagosManoObraTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TrabajadoresTable _trabajadorIdTable(_$AppDatabase db) =>
      db.trabajadores.createAlias(
        $_aliasNameGenerator(db.pagosManoObra.trabajadorId, db.trabajadores.id),
      );

  $$TrabajadoresTableProcessedTableManager get trabajadorId {
    final $_column = $_itemColumn<String>('trabajador_id')!;

    final manager = $$TrabajadoresTableTableManager(
      $_db,
      $_db.trabajadores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trabajadorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ActividadesTable _actividadIdTable(_$AppDatabase db) =>
      db.actividades.createAlias(
        $_aliasNameGenerator(db.pagosManoObra.actividadId, db.actividades.id),
      );

  $$ActividadesTableProcessedTableManager get actividadId {
    final $_column = $_itemColumn<String>('actividad_id')!;

    final manager = $$ActividadesTableTableManager(
      $_db,
      $_db.actividades,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actividadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SectoresTable _sectorIdTable(_$AppDatabase db) =>
      db.sectores.createAlias(
        $_aliasNameGenerator(db.pagosManoObra.sectorId, db.sectores.id),
      );

  $$SectoresTableProcessedTableManager? get sectorId {
    final $_column = $_itemColumn<String>('sector_id');
    if ($_column == null) return null;
    final manager = $$SectoresTableTableManager(
      $_db,
      $_db.sectores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LotesTable _loteIdTable(_$AppDatabase db) => db.lotes.createAlias(
    $_aliasNameGenerator(db.pagosManoObra.loteId, db.lotes.id),
  );

  $$LotesTableProcessedTableManager? get loteId {
    final $_column = $_itemColumn<String>('lote_id');
    if ($_column == null) return null;
    final manager = $$LotesTableTableManager(
      $_db,
      $_db.lotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $AnulacionesPagoManoObraTable,
    List<AnulacionPagoManoObraRow>
  >
  _anulacionesPagoManoObraRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.anulacionesPagoManoObra,
        aliasName: $_aliasNameGenerator(
          db.pagosManoObra.id,
          db.anulacionesPagoManoObra.pagoId,
        ),
      );

  $$AnulacionesPagoManoObraTableProcessedTableManager
  get anulacionesPagoManoObraRefs {
    final manager = $$AnulacionesPagoManoObraTableTableManager(
      $_db,
      $_db.anulacionesPagoManoObra,
    ).filter((f) => f.pagoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _anulacionesPagoManoObraRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PagosManoObraTableFilterComposer
    extends Composer<_$AppDatabase, $PagosManoObraTable> {
  $$PagosManoObraTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modalidad => $composableBuilder(
    column: $table.modalidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get valorUnitarioCentavos => $composableBuilder(
    column: $table.valorUnitarioCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoTotalCentavos => $composableBuilder(
    column: $table.montoTotalCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$TrabajadoresTableFilterComposer get trabajadorId {
    final $$TrabajadoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trabajadorId,
      referencedTable: $db.trabajadores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrabajadoresTableFilterComposer(
            $db: $db,
            $table: $db.trabajadores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ActividadesTableFilterComposer get actividadId {
    final $$ActividadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actividadId,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableFilterComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableFilterComposer get sectorId {
    final $$SectoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableFilterComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesTableFilterComposer get loteId {
    final $$LotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableFilterComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> anulacionesPagoManoObraRefs(
    Expression<bool> Function($$AnulacionesPagoManoObraTableFilterComposer f) f,
  ) {
    final $$AnulacionesPagoManoObraTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.anulacionesPagoManoObra,
          getReferencedColumn: (t) => t.pagoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AnulacionesPagoManoObraTableFilterComposer(
                $db: $db,
                $table: $db.anulacionesPagoManoObra,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PagosManoObraTableOrderingComposer
    extends Composer<_$AppDatabase, $PagosManoObraTable> {
  $$PagosManoObraTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modalidad => $composableBuilder(
    column: $table.modalidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get valorUnitarioCentavos => $composableBuilder(
    column: $table.valorUnitarioCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoTotalCentavos => $composableBuilder(
    column: $table.montoTotalCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrabajadoresTableOrderingComposer get trabajadorId {
    final $$TrabajadoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trabajadorId,
      referencedTable: $db.trabajadores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrabajadoresTableOrderingComposer(
            $db: $db,
            $table: $db.trabajadores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ActividadesTableOrderingComposer get actividadId {
    final $$ActividadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actividadId,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableOrderingComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableOrderingComposer get sectorId {
    final $$SectoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableOrderingComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesTableOrderingComposer get loteId {
    final $$LotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableOrderingComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagosManoObraTableAnnotationComposer
    extends Composer<_$AppDatabase, $PagosManoObraTable> {
  $$PagosManoObraTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modalidad =>
      $composableBuilder(column: $table.modalidad, builder: (column) => column);

  GeneratedColumn<double> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<int> get valorUnitarioCentavos => $composableBuilder(
    column: $table.valorUnitarioCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoTotalCentavos => $composableBuilder(
    column: $table.montoTotalCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$TrabajadoresTableAnnotationComposer get trabajadorId {
    final $$TrabajadoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trabajadorId,
      referencedTable: $db.trabajadores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrabajadoresTableAnnotationComposer(
            $db: $db,
            $table: $db.trabajadores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ActividadesTableAnnotationComposer get actividadId {
    final $$ActividadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actividadId,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableAnnotationComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectoresTableAnnotationComposer get sectorId {
    final $$SectoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectorId,
      referencedTable: $db.sectores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectoresTableAnnotationComposer(
            $db: $db,
            $table: $db.sectores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesTableAnnotationComposer get loteId {
    final $$LotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> anulacionesPagoManoObraRefs<T extends Object>(
    Expression<T> Function($$AnulacionesPagoManoObraTableAnnotationComposer a)
    f,
  ) {
    final $$AnulacionesPagoManoObraTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.anulacionesPagoManoObra,
          getReferencedColumn: (t) => t.pagoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AnulacionesPagoManoObraTableAnnotationComposer(
                $db: $db,
                $table: $db.anulacionesPagoManoObra,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PagosManoObraTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PagosManoObraTable,
          PagoManoObraRow,
          $$PagosManoObraTableFilterComposer,
          $$PagosManoObraTableOrderingComposer,
          $$PagosManoObraTableAnnotationComposer,
          $$PagosManoObraTableCreateCompanionBuilder,
          $$PagosManoObraTableUpdateCompanionBuilder,
          (PagoManoObraRow, $$PagosManoObraTableReferences),
          PagoManoObraRow,
          PrefetchHooks Function({
            bool trabajadorId,
            bool actividadId,
            bool sectorId,
            bool loteId,
            bool anulacionesPagoManoObraRefs,
          })
        > {
  $$PagosManoObraTableTableManager(_$AppDatabase db, $PagosManoObraTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PagosManoObraTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PagosManoObraTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PagosManoObraTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> trabajadorId = const Value.absent(),
                Value<String> actividadId = const Value.absent(),
                Value<String?> sectorId = const Value.absent(),
                Value<String?> loteId = const Value.absent(),
                Value<String> modalidad = const Value.absent(),
                Value<double> cantidad = const Value.absent(),
                Value<int> valorUnitarioCentavos = const Value.absent(),
                Value<int> montoTotalCentavos = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PagosManoObraCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                trabajadorId: trabajadorId,
                actividadId: actividadId,
                sectorId: sectorId,
                loteId: loteId,
                modalidad: modalidad,
                cantidad: cantidad,
                valorUnitarioCentavos: valorUnitarioCentavos,
                montoTotalCentavos: montoTotalCentavos,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String trabajadorId,
                required String actividadId,
                Value<String?> sectorId = const Value.absent(),
                Value<String?> loteId = const Value.absent(),
                required String modalidad,
                required double cantidad,
                required int valorUnitarioCentavos,
                required int montoTotalCentavos,
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => PagosManoObraCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                trabajadorId: trabajadorId,
                actividadId: actividadId,
                sectorId: sectorId,
                loteId: loteId,
                modalidad: modalidad,
                cantidad: cantidad,
                valorUnitarioCentavos: valorUnitarioCentavos,
                montoTotalCentavos: montoTotalCentavos,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PagosManoObraTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                trabajadorId = false,
                actividadId = false,
                sectorId = false,
                loteId = false,
                anulacionesPagoManoObraRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (anulacionesPagoManoObraRefs) db.anulacionesPagoManoObra,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (trabajadorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.trabajadorId,
                                    referencedTable:
                                        $$PagosManoObraTableReferences
                                            ._trabajadorIdTable(db),
                                    referencedColumn:
                                        $$PagosManoObraTableReferences
                                            ._trabajadorIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (actividadId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.actividadId,
                                    referencedTable:
                                        $$PagosManoObraTableReferences
                                            ._actividadIdTable(db),
                                    referencedColumn:
                                        $$PagosManoObraTableReferences
                                            ._actividadIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (sectorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sectorId,
                                    referencedTable:
                                        $$PagosManoObraTableReferences
                                            ._sectorIdTable(db),
                                    referencedColumn:
                                        $$PagosManoObraTableReferences
                                            ._sectorIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (loteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.loteId,
                                    referencedTable:
                                        $$PagosManoObraTableReferences
                                            ._loteIdTable(db),
                                    referencedColumn:
                                        $$PagosManoObraTableReferences
                                            ._loteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (anulacionesPagoManoObraRefs)
                        await $_getPrefetchedData<
                          PagoManoObraRow,
                          $PagosManoObraTable,
                          AnulacionPagoManoObraRow
                        >(
                          currentTable: table,
                          referencedTable: $$PagosManoObraTableReferences
                              ._anulacionesPagoManoObraRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PagosManoObraTableReferences(
                                db,
                                table,
                                p0,
                              ).anulacionesPagoManoObraRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pagoId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PagosManoObraTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PagosManoObraTable,
      PagoManoObraRow,
      $$PagosManoObraTableFilterComposer,
      $$PagosManoObraTableOrderingComposer,
      $$PagosManoObraTableAnnotationComposer,
      $$PagosManoObraTableCreateCompanionBuilder,
      $$PagosManoObraTableUpdateCompanionBuilder,
      (PagoManoObraRow, $$PagosManoObraTableReferences),
      PagoManoObraRow,
      PrefetchHooks Function({
        bool trabajadorId,
        bool actividadId,
        bool sectorId,
        bool loteId,
        bool anulacionesPagoManoObraRefs,
      })
    >;
typedef $$AnulacionesPagoManoObraTableCreateCompanionBuilder =
    AnulacionesPagoManoObraCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String pagoId,
      Value<String?> motivo,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$AnulacionesPagoManoObraTableUpdateCompanionBuilder =
    AnulacionesPagoManoObraCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> pagoId,
      Value<String?> motivo,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$AnulacionesPagoManoObraTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AnulacionesPagoManoObraTable,
          AnulacionPagoManoObraRow
        > {
  $$AnulacionesPagoManoObraTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PagosManoObraTable _pagoIdTable(_$AppDatabase db) =>
      db.pagosManoObra.createAlias(
        $_aliasNameGenerator(
          db.anulacionesPagoManoObra.pagoId,
          db.pagosManoObra.id,
        ),
      );

  $$PagosManoObraTableProcessedTableManager get pagoId {
    final $_column = $_itemColumn<String>('pago_id')!;

    final manager = $$PagosManoObraTableTableManager(
      $_db,
      $_db.pagosManoObra,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pagoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnulacionesPagoManoObraTableFilterComposer
    extends Composer<_$AppDatabase, $AnulacionesPagoManoObraTable> {
  $$AnulacionesPagoManoObraTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$PagosManoObraTableFilterComposer get pagoId {
    final $$PagosManoObraTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pagoId,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableFilterComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesPagoManoObraTableOrderingComposer
    extends Composer<_$AppDatabase, $AnulacionesPagoManoObraTable> {
  $$AnulacionesPagoManoObraTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$PagosManoObraTableOrderingComposer get pagoId {
    final $$PagosManoObraTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pagoId,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableOrderingComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesPagoManoObraTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnulacionesPagoManoObraTable> {
  $$AnulacionesPagoManoObraTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$PagosManoObraTableAnnotationComposer get pagoId {
    final $$PagosManoObraTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pagoId,
      referencedTable: $db.pagosManoObra,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosManoObraTableAnnotationComposer(
            $db: $db,
            $table: $db.pagosManoObra,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesPagoManoObraTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnulacionesPagoManoObraTable,
          AnulacionPagoManoObraRow,
          $$AnulacionesPagoManoObraTableFilterComposer,
          $$AnulacionesPagoManoObraTableOrderingComposer,
          $$AnulacionesPagoManoObraTableAnnotationComposer,
          $$AnulacionesPagoManoObraTableCreateCompanionBuilder,
          $$AnulacionesPagoManoObraTableUpdateCompanionBuilder,
          (AnulacionPagoManoObraRow, $$AnulacionesPagoManoObraTableReferences),
          AnulacionPagoManoObraRow,
          PrefetchHooks Function({bool pagoId})
        > {
  $$AnulacionesPagoManoObraTableTableManager(
    _$AppDatabase db,
    $AnulacionesPagoManoObraTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnulacionesPagoManoObraTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AnulacionesPagoManoObraTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AnulacionesPagoManoObraTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> pagoId = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnulacionesPagoManoObraCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                pagoId: pagoId,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String pagoId,
                Value<String?> motivo = const Value.absent(),
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => AnulacionesPagoManoObraCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                pagoId: pagoId,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AnulacionesPagoManoObraTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pagoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pagoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pagoId,
                                referencedTable:
                                    $$AnulacionesPagoManoObraTableReferences
                                        ._pagoIdTable(db),
                                referencedColumn:
                                    $$AnulacionesPagoManoObraTableReferences
                                        ._pagoIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AnulacionesPagoManoObraTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnulacionesPagoManoObraTable,
      AnulacionPagoManoObraRow,
      $$AnulacionesPagoManoObraTableFilterComposer,
      $$AnulacionesPagoManoObraTableOrderingComposer,
      $$AnulacionesPagoManoObraTableAnnotationComposer,
      $$AnulacionesPagoManoObraTableCreateCompanionBuilder,
      $$AnulacionesPagoManoObraTableUpdateCompanionBuilder,
      (AnulacionPagoManoObraRow, $$AnulacionesPagoManoObraTableReferences),
      AnulacionPagoManoObraRow,
      PrefetchHooks Function({bool pagoId})
    >;
typedef $$OutboxSyncTableCreateCompanionBuilder =
    OutboxSyncCompanion Function({
      required String id,
      required String tabla,
      required String registroId,
      required String operacion,
      required String payloadJson,
      Value<DateTime> creadoEn,
      Value<int> intentos,
      Value<String?> ultimoError,
      Value<int> rowid,
    });
typedef $$OutboxSyncTableUpdateCompanionBuilder =
    OutboxSyncCompanion Function({
      Value<String> id,
      Value<String> tabla,
      Value<String> registroId,
      Value<String> operacion,
      Value<String> payloadJson,
      Value<DateTime> creadoEn,
      Value<int> intentos,
      Value<String?> ultimoError,
      Value<int> rowid,
    });

class $$OutboxSyncTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxSyncTable> {
  $$OutboxSyncTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tabla => $composableBuilder(
    column: $table.tabla,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registroId => $composableBuilder(
    column: $table.registroId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operacion => $composableBuilder(
    column: $table.operacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intentos => $composableBuilder(
    column: $table.intentos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ultimoError => $composableBuilder(
    column: $table.ultimoError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxSyncTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxSyncTable> {
  $$OutboxSyncTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tabla => $composableBuilder(
    column: $table.tabla,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registroId => $composableBuilder(
    column: $table.registroId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operacion => $composableBuilder(
    column: $table.operacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intentos => $composableBuilder(
    column: $table.intentos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ultimoError => $composableBuilder(
    column: $table.ultimoError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxSyncTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxSyncTable> {
  $$OutboxSyncTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tabla =>
      $composableBuilder(column: $table.tabla, builder: (column) => column);

  GeneratedColumn<String> get registroId => $composableBuilder(
    column: $table.registroId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operacion =>
      $composableBuilder(column: $table.operacion, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<int> get intentos =>
      $composableBuilder(column: $table.intentos, builder: (column) => column);

  GeneratedColumn<String> get ultimoError => $composableBuilder(
    column: $table.ultimoError,
    builder: (column) => column,
  );
}

class $$OutboxSyncTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxSyncTable,
          OutboxSyncRow,
          $$OutboxSyncTableFilterComposer,
          $$OutboxSyncTableOrderingComposer,
          $$OutboxSyncTableAnnotationComposer,
          $$OutboxSyncTableCreateCompanionBuilder,
          $$OutboxSyncTableUpdateCompanionBuilder,
          (
            OutboxSyncRow,
            BaseReferences<_$AppDatabase, $OutboxSyncTable, OutboxSyncRow>,
          ),
          OutboxSyncRow,
          PrefetchHooks Function()
        > {
  $$OutboxSyncTableTableManager(_$AppDatabase db, $OutboxSyncTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxSyncTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxSyncTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxSyncTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tabla = const Value.absent(),
                Value<String> registroId = const Value.absent(),
                Value<String> operacion = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<int> intentos = const Value.absent(),
                Value<String?> ultimoError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxSyncCompanion(
                id: id,
                tabla: tabla,
                registroId: registroId,
                operacion: operacion,
                payloadJson: payloadJson,
                creadoEn: creadoEn,
                intentos: intentos,
                ultimoError: ultimoError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tabla,
                required String registroId,
                required String operacion,
                required String payloadJson,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<int> intentos = const Value.absent(),
                Value<String?> ultimoError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxSyncCompanion.insert(
                id: id,
                tabla: tabla,
                registroId: registroId,
                operacion: operacion,
                payloadJson: payloadJson,
                creadoEn: creadoEn,
                intentos: intentos,
                ultimoError: ultimoError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxSyncTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxSyncTable,
      OutboxSyncRow,
      $$OutboxSyncTableFilterComposer,
      $$OutboxSyncTableOrderingComposer,
      $$OutboxSyncTableAnnotationComposer,
      $$OutboxSyncTableCreateCompanionBuilder,
      $$OutboxSyncTableUpdateCompanionBuilder,
      (
        OutboxSyncRow,
        BaseReferences<_$AppDatabase, $OutboxSyncTable, OutboxSyncRow>,
      ),
      OutboxSyncRow,
      PrefetchHooks Function()
    >;
typedef $$SyncCursorsTableCreateCompanionBuilder =
    SyncCursorsCompanion Function({
      required String tabla,
      required DateTime ultimaSincronizacion,
      Value<int> rowid,
    });
typedef $$SyncCursorsTableUpdateCompanionBuilder =
    SyncCursorsCompanion Function({
      Value<String> tabla,
      Value<DateTime> ultimaSincronizacion,
      Value<int> rowid,
    });

class $$SyncCursorsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tabla => $composableBuilder(
    column: $table.tabla,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ultimaSincronizacion => $composableBuilder(
    column: $table.ultimaSincronizacion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncCursorsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tabla => $composableBuilder(
    column: $table.tabla,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ultimaSincronizacion => $composableBuilder(
    column: $table.ultimaSincronizacion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncCursorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tabla =>
      $composableBuilder(column: $table.tabla, builder: (column) => column);

  GeneratedColumn<DateTime> get ultimaSincronizacion => $composableBuilder(
    column: $table.ultimaSincronizacion,
    builder: (column) => column,
  );
}

class $$SyncCursorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncCursorsTable,
          SyncCursorRow,
          $$SyncCursorsTableFilterComposer,
          $$SyncCursorsTableOrderingComposer,
          $$SyncCursorsTableAnnotationComposer,
          $$SyncCursorsTableCreateCompanionBuilder,
          $$SyncCursorsTableUpdateCompanionBuilder,
          (
            SyncCursorRow,
            BaseReferences<_$AppDatabase, $SyncCursorsTable, SyncCursorRow>,
          ),
          SyncCursorRow,
          PrefetchHooks Function()
        > {
  $$SyncCursorsTableTableManager(_$AppDatabase db, $SyncCursorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncCursorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncCursorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncCursorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> tabla = const Value.absent(),
                Value<DateTime> ultimaSincronizacion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncCursorsCompanion(
                tabla: tabla,
                ultimaSincronizacion: ultimaSincronizacion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tabla,
                required DateTime ultimaSincronizacion,
                Value<int> rowid = const Value.absent(),
              }) => SyncCursorsCompanion.insert(
                tabla: tabla,
                ultimaSincronizacion: ultimaSincronizacion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncCursorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncCursorsTable,
      SyncCursorRow,
      $$SyncCursorsTableFilterComposer,
      $$SyncCursorsTableOrderingComposer,
      $$SyncCursorsTableAnnotationComposer,
      $$SyncCursorsTableCreateCompanionBuilder,
      $$SyncCursorsTableUpdateCompanionBuilder,
      (
        SyncCursorRow,
        BaseReferences<_$AppDatabase, $SyncCursorsTable, SyncCursorRow>,
      ),
      SyncCursorRow,
      PrefetchHooks Function()
    >;
typedef $$ComprasCajasTableCreateCompanionBuilder =
    ComprasCajasCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required int cantidadCajas,
      required String tipoCaja,
      required int montoTotalCentavos,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$ComprasCajasTableUpdateCompanionBuilder =
    ComprasCajasCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<int> cantidadCajas,
      Value<String> tipoCaja,
      Value<int> montoTotalCentavos,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$ComprasCajasTableReferences
    extends BaseReferences<_$AppDatabase, $ComprasCajasTable, CompraCajasRow> {
  $$ComprasCajasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AbonosCompraCajasTable, List<AbonoCompraCajasRow>>
  _abonosCompraCajasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.abonosCompraCajas,
        aliasName: $_aliasNameGenerator(
          db.comprasCajas.id,
          db.abonosCompraCajas.compraCajasId,
        ),
      );

  $$AbonosCompraCajasTableProcessedTableManager get abonosCompraCajasRefs {
    final manager = $$AbonosCompraCajasTableTableManager(
      $_db,
      $_db.abonosCompraCajas,
    ).filter((f) => f.compraCajasId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _abonosCompraCajasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ComprasCajasTableFilterComposer
    extends Composer<_$AppDatabase, $ComprasCajasTable> {
  $$ComprasCajasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoCaja => $composableBuilder(
    column: $table.tipoCaja,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoTotalCentavos => $composableBuilder(
    column: $table.montoTotalCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> abonosCompraCajasRefs(
    Expression<bool> Function($$AbonosCompraCajasTableFilterComposer f) f,
  ) {
    final $$AbonosCompraCajasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.abonosCompraCajas,
      getReferencedColumn: (t) => t.compraCajasId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AbonosCompraCajasTableFilterComposer(
            $db: $db,
            $table: $db.abonosCompraCajas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComprasCajasTableOrderingComposer
    extends Composer<_$AppDatabase, $ComprasCajasTable> {
  $$ComprasCajasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoCaja => $composableBuilder(
    column: $table.tipoCaja,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoTotalCentavos => $composableBuilder(
    column: $table.montoTotalCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ComprasCajasTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComprasCajasTable> {
  $$ComprasCajasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidadCajas => $composableBuilder(
    column: $table.cantidadCajas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoCaja =>
      $composableBuilder(column: $table.tipoCaja, builder: (column) => column);

  GeneratedColumn<int> get montoTotalCentavos => $composableBuilder(
    column: $table.montoTotalCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  Expression<T> abonosCompraCajasRefs<T extends Object>(
    Expression<T> Function($$AbonosCompraCajasTableAnnotationComposer a) f,
  ) {
    final $$AbonosCompraCajasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.abonosCompraCajas,
          getReferencedColumn: (t) => t.compraCajasId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AbonosCompraCajasTableAnnotationComposer(
                $db: $db,
                $table: $db.abonosCompraCajas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ComprasCajasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComprasCajasTable,
          CompraCajasRow,
          $$ComprasCajasTableFilterComposer,
          $$ComprasCajasTableOrderingComposer,
          $$ComprasCajasTableAnnotationComposer,
          $$ComprasCajasTableCreateCompanionBuilder,
          $$ComprasCajasTableUpdateCompanionBuilder,
          (CompraCajasRow, $$ComprasCajasTableReferences),
          CompraCajasRow,
          PrefetchHooks Function({bool abonosCompraCajasRefs})
        > {
  $$ComprasCajasTableTableManager(_$AppDatabase db, $ComprasCajasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComprasCajasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComprasCajasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComprasCajasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<int> cantidadCajas = const Value.absent(),
                Value<String> tipoCaja = const Value.absent(),
                Value<int> montoTotalCentavos = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComprasCajasCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                cantidadCajas: cantidadCajas,
                tipoCaja: tipoCaja,
                montoTotalCentavos: montoTotalCentavos,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required int cantidadCajas,
                required String tipoCaja,
                required int montoTotalCentavos,
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => ComprasCajasCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                cantidadCajas: cantidadCajas,
                tipoCaja: tipoCaja,
                montoTotalCentavos: montoTotalCentavos,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ComprasCajasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({abonosCompraCajasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (abonosCompraCajasRefs) db.abonosCompraCajas,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (abonosCompraCajasRefs)
                    await $_getPrefetchedData<
                      CompraCajasRow,
                      $ComprasCajasTable,
                      AbonoCompraCajasRow
                    >(
                      currentTable: table,
                      referencedTable: $$ComprasCajasTableReferences
                          ._abonosCompraCajasRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ComprasCajasTableReferences(
                            db,
                            table,
                            p0,
                          ).abonosCompraCajasRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.compraCajasId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ComprasCajasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComprasCajasTable,
      CompraCajasRow,
      $$ComprasCajasTableFilterComposer,
      $$ComprasCajasTableOrderingComposer,
      $$ComprasCajasTableAnnotationComposer,
      $$ComprasCajasTableCreateCompanionBuilder,
      $$ComprasCajasTableUpdateCompanionBuilder,
      (CompraCajasRow, $$ComprasCajasTableReferences),
      CompraCajasRow,
      PrefetchHooks Function({bool abonosCompraCajasRefs})
    >;
typedef $$AbonosCompraCajasTableCreateCompanionBuilder =
    AbonosCompraCajasCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String compraCajasId,
      required int montoCentavos,
      required DateTime fecha,
      Value<String?> nota,
      Value<int> rowid,
    });
typedef $$AbonosCompraCajasTableUpdateCompanionBuilder =
    AbonosCompraCajasCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> compraCajasId,
      Value<int> montoCentavos,
      Value<DateTime> fecha,
      Value<String?> nota,
      Value<int> rowid,
    });

final class $$AbonosCompraCajasTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AbonosCompraCajasTable,
          AbonoCompraCajasRow
        > {
  $$AbonosCompraCajasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ComprasCajasTable _compraCajasIdTable(_$AppDatabase db) =>
      db.comprasCajas.createAlias(
        $_aliasNameGenerator(
          db.abonosCompraCajas.compraCajasId,
          db.comprasCajas.id,
        ),
      );

  $$ComprasCajasTableProcessedTableManager get compraCajasId {
    final $_column = $_itemColumn<String>('compra_cajas_id')!;

    final manager = $$ComprasCajasTableTableManager(
      $_db,
      $_db.comprasCajas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_compraCajasIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AbonosCompraCajasTableFilterComposer
    extends Composer<_$AppDatabase, $AbonosCompraCajasTable> {
  $$AbonosCompraCajasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoCentavos => $composableBuilder(
    column: $table.montoCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnFilters(column),
  );

  $$ComprasCajasTableFilterComposer get compraCajasId {
    final $$ComprasCajasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.compraCajasId,
      referencedTable: $db.comprasCajas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComprasCajasTableFilterComposer(
            $db: $db,
            $table: $db.comprasCajas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AbonosCompraCajasTableOrderingComposer
    extends Composer<_$AppDatabase, $AbonosCompraCajasTable> {
  $$AbonosCompraCajasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoCentavos => $composableBuilder(
    column: $table.montoCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnOrderings(column),
  );

  $$ComprasCajasTableOrderingComposer get compraCajasId {
    final $$ComprasCajasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.compraCajasId,
      referencedTable: $db.comprasCajas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComprasCajasTableOrderingComposer(
            $db: $db,
            $table: $db.comprasCajas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AbonosCompraCajasTableAnnotationComposer
    extends Composer<_$AppDatabase, $AbonosCompraCajasTable> {
  $$AbonosCompraCajasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoCentavos => $composableBuilder(
    column: $table.montoCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);

  $$ComprasCajasTableAnnotationComposer get compraCajasId {
    final $$ComprasCajasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.compraCajasId,
      referencedTable: $db.comprasCajas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComprasCajasTableAnnotationComposer(
            $db: $db,
            $table: $db.comprasCajas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AbonosCompraCajasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AbonosCompraCajasTable,
          AbonoCompraCajasRow,
          $$AbonosCompraCajasTableFilterComposer,
          $$AbonosCompraCajasTableOrderingComposer,
          $$AbonosCompraCajasTableAnnotationComposer,
          $$AbonosCompraCajasTableCreateCompanionBuilder,
          $$AbonosCompraCajasTableUpdateCompanionBuilder,
          (AbonoCompraCajasRow, $$AbonosCompraCajasTableReferences),
          AbonoCompraCajasRow,
          PrefetchHooks Function({bool compraCajasId})
        > {
  $$AbonosCompraCajasTableTableManager(
    _$AppDatabase db,
    $AbonosCompraCajasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AbonosCompraCajasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AbonosCompraCajasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AbonosCompraCajasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> compraCajasId = const Value.absent(),
                Value<int> montoCentavos = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<String?> nota = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AbonosCompraCajasCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                compraCajasId: compraCajasId,
                montoCentavos: montoCentavos,
                fecha: fecha,
                nota: nota,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String compraCajasId,
                required int montoCentavos,
                required DateTime fecha,
                Value<String?> nota = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AbonosCompraCajasCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                compraCajasId: compraCajasId,
                montoCentavos: montoCentavos,
                fecha: fecha,
                nota: nota,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AbonosCompraCajasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({compraCajasId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (compraCajasId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.compraCajasId,
                                referencedTable:
                                    $$AbonosCompraCajasTableReferences
                                        ._compraCajasIdTable(db),
                                referencedColumn:
                                    $$AbonosCompraCajasTableReferences
                                        ._compraCajasIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AbonosCompraCajasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AbonosCompraCajasTable,
      AbonoCompraCajasRow,
      $$AbonosCompraCajasTableFilterComposer,
      $$AbonosCompraCajasTableOrderingComposer,
      $$AbonosCompraCajasTableAnnotationComposer,
      $$AbonosCompraCajasTableCreateCompanionBuilder,
      $$AbonosCompraCajasTableUpdateCompanionBuilder,
      (AbonoCompraCajasRow, $$AbonosCompraCajasTableReferences),
      AbonoCompraCajasRow,
      PrefetchHooks Function({bool compraCajasId})
    >;
typedef $$AjustesCosechaTableCreateCompanionBuilder =
    AjustesCosechaCompanion Function({
      required String id,
      required String tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      required String loteId,
      required String clasificacionId,
      required int diferenciaCajas,
      Value<String?> motivo,
      required DateTime fecha,
      Value<int> rowid,
    });
typedef $$AjustesCosechaTableUpdateCompanionBuilder =
    AjustesCosechaCompanion Function({
      Value<String> id,
      Value<String> tenantId,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
      Value<bool> eliminado,
      Value<int> version,
      Value<bool> sincronizado,
      Value<String?> dispositivoId,
      Value<String> loteId,
      Value<String> clasificacionId,
      Value<int> diferenciaCajas,
      Value<String?> motivo,
      Value<DateTime> fecha,
      Value<int> rowid,
    });

final class $$AjustesCosechaTableReferences
    extends
        BaseReferences<_$AppDatabase, $AjustesCosechaTable, AjusteCosechaRow> {
  $$AjustesCosechaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LotesTable _loteIdTable(_$AppDatabase db) => db.lotes.createAlias(
    $_aliasNameGenerator(db.ajustesCosecha.loteId, db.lotes.id),
  );

  $$LotesTableProcessedTableManager get loteId {
    final $_column = $_itemColumn<String>('lote_id')!;

    final manager = $$LotesTableTableManager(
      $_db,
      $_db.lotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ClasificacionesTable _clasificacionIdTable(_$AppDatabase db) =>
      db.clasificaciones.createAlias(
        $_aliasNameGenerator(
          db.ajustesCosecha.clasificacionId,
          db.clasificaciones.id,
        ),
      );

  $$ClasificacionesTableProcessedTableManager get clasificacionId {
    final $_column = $_itemColumn<String>('clasificacion_id')!;

    final manager = $$ClasificacionesTableTableManager(
      $_db,
      $_db.clasificaciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clasificacionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AjustesCosechaTableFilterComposer
    extends Composer<_$AppDatabase, $AjustesCosechaTable> {
  $$AjustesCosechaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diferenciaCajas => $composableBuilder(
    column: $table.diferenciaCajas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$LotesTableFilterComposer get loteId {
    final $$LotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableFilterComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableFilterComposer get clasificacionId {
    final $$ClasificacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableFilterComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AjustesCosechaTableOrderingComposer
    extends Composer<_$AppDatabase, $AjustesCosechaTable> {
  $$AjustesCosechaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenantId => $composableBuilder(
    column: $table.tenantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eliminado => $composableBuilder(
    column: $table.eliminado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diferenciaCajas => $composableBuilder(
    column: $table.diferenciaCajas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$LotesTableOrderingComposer get loteId {
    final $$LotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableOrderingComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableOrderingComposer get clasificacionId {
    final $$ClasificacionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableOrderingComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AjustesCosechaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AjustesCosechaTable> {
  $$AjustesCosechaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tenantId =>
      $composableBuilder(column: $table.tenantId, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get eliminado =>
      $composableBuilder(column: $table.eliminado, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dispositivoId => $composableBuilder(
    column: $table.dispositivoId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diferenciaCajas => $composableBuilder(
    column: $table.diferenciaCajas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$LotesTableAnnotationComposer get loteId {
    final $$LotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteId,
      referencedTable: $db.lotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesTableAnnotationComposer(
            $db: $db,
            $table: $db.lotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClasificacionesTableAnnotationComposer get clasificacionId {
    final $$ClasificacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clasificacionId,
      referencedTable: $db.clasificaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClasificacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.clasificaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AjustesCosechaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AjustesCosechaTable,
          AjusteCosechaRow,
          $$AjustesCosechaTableFilterComposer,
          $$AjustesCosechaTableOrderingComposer,
          $$AjustesCosechaTableAnnotationComposer,
          $$AjustesCosechaTableCreateCompanionBuilder,
          $$AjustesCosechaTableUpdateCompanionBuilder,
          (AjusteCosechaRow, $$AjustesCosechaTableReferences),
          AjusteCosechaRow,
          PrefetchHooks Function({bool loteId, bool clasificacionId})
        > {
  $$AjustesCosechaTableTableManager(
    _$AppDatabase db,
    $AjustesCosechaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AjustesCosechaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AjustesCosechaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AjustesCosechaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tenantId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                Value<String> loteId = const Value.absent(),
                Value<String> clasificacionId = const Value.absent(),
                Value<int> diferenciaCajas = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AjustesCosechaCompanion(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                loteId: loteId,
                clasificacionId: clasificacionId,
                diferenciaCajas: diferenciaCajas,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tenantId,
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
                Value<bool> eliminado = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<String?> dispositivoId = const Value.absent(),
                required String loteId,
                required String clasificacionId,
                required int diferenciaCajas,
                Value<String?> motivo = const Value.absent(),
                required DateTime fecha,
                Value<int> rowid = const Value.absent(),
              }) => AjustesCosechaCompanion.insert(
                id: id,
                tenantId: tenantId,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminado: eliminado,
                version: version,
                sincronizado: sincronizado,
                dispositivoId: dispositivoId,
                loteId: loteId,
                clasificacionId: clasificacionId,
                diferenciaCajas: diferenciaCajas,
                motivo: motivo,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AjustesCosechaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({loteId = false, clasificacionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (loteId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.loteId,
                                referencedTable: $$AjustesCosechaTableReferences
                                    ._loteIdTable(db),
                                referencedColumn:
                                    $$AjustesCosechaTableReferences
                                        ._loteIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (clasificacionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.clasificacionId,
                                referencedTable: $$AjustesCosechaTableReferences
                                    ._clasificacionIdTable(db),
                                referencedColumn:
                                    $$AjustesCosechaTableReferences
                                        ._clasificacionIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AjustesCosechaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AjustesCosechaTable,
      AjusteCosechaRow,
      $$AjustesCosechaTableFilterComposer,
      $$AjustesCosechaTableOrderingComposer,
      $$AjustesCosechaTableAnnotationComposer,
      $$AjustesCosechaTableCreateCompanionBuilder,
      $$AjustesCosechaTableUpdateCompanionBuilder,
      (AjusteCosechaRow, $$AjustesCosechaTableReferences),
      AjusteCosechaRow,
      PrefetchHooks Function({bool loteId, bool clasificacionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PerfilesNegocioTableTableManager get perfilesNegocio =>
      $$PerfilesNegocioTableTableManager(_db, _db.perfilesNegocio);
  $$SectoresTableTableManager get sectores =>
      $$SectoresTableTableManager(_db, _db.sectores);
  $$CultivosTableTableManager get cultivos =>
      $$CultivosTableTableManager(_db, _db.cultivos);
  $$ClasificacionesTableTableManager get clasificaciones =>
      $$ClasificacionesTableTableManager(_db, _db.clasificaciones);
  $$TrabajadoresTableTableManager get trabajadores =>
      $$TrabajadoresTableTableManager(_db, _db.trabajadores);
  $$ActividadesTableTableManager get actividades =>
      $$ActividadesTableTableManager(_db, _db.actividades);
  $$CategoriasGastoTableTableManager get categoriasGasto =>
      $$CategoriasGastoTableTableManager(_db, _db.categoriasGasto);
  $$ClientesTableTableManager get clientes =>
      $$ClientesTableTableManager(_db, _db.clientes);
  $$LotesTableTableManager get lotes =>
      $$LotesTableTableManager(_db, _db.lotes);
  $$LoteClasificacionesTableTableManager get loteClasificaciones =>
      $$LoteClasificacionesTableTableManager(_db, _db.loteClasificaciones);
  $$VentasTableTableManager get ventas =>
      $$VentasTableTableManager(_db, _db.ventas);
  $$AnulacionesVentaTableTableManager get anulacionesVenta =>
      $$AnulacionesVentaTableTableManager(_db, _db.anulacionesVenta);
  $$VentaDetallesTableTableManager get ventaDetalles =>
      $$VentaDetallesTableTableManager(_db, _db.ventaDetalles);
  $$MermasTableTableManager get mermas =>
      $$MermasTableTableManager(_db, _db.mermas);
  $$MovimientosCajaTableTableManager get movimientosCaja =>
      $$MovimientosCajaTableTableManager(_db, _db.movimientosCaja);
  $$GastosTableTableManager get gastos =>
      $$GastosTableTableManager(_db, _db.gastos);
  $$AnulacionesGastoTableTableManager get anulacionesGasto =>
      $$AnulacionesGastoTableTableManager(_db, _db.anulacionesGasto);
  $$PagosManoObraTableTableManager get pagosManoObra =>
      $$PagosManoObraTableTableManager(_db, _db.pagosManoObra);
  $$AnulacionesPagoManoObraTableTableManager get anulacionesPagoManoObra =>
      $$AnulacionesPagoManoObraTableTableManager(
        _db,
        _db.anulacionesPagoManoObra,
      );
  $$OutboxSyncTableTableManager get outboxSync =>
      $$OutboxSyncTableTableManager(_db, _db.outboxSync);
  $$SyncCursorsTableTableManager get syncCursors =>
      $$SyncCursorsTableTableManager(_db, _db.syncCursors);
  $$ComprasCajasTableTableManager get comprasCajas =>
      $$ComprasCajasTableTableManager(_db, _db.comprasCajas);
  $$AbonosCompraCajasTableTableManager get abonosCompraCajas =>
      $$AbonosCompraCajasTableTableManager(_db, _db.abonosCompraCajas);
  $$AjustesCosechaTableTableManager get ajustesCosecha =>
      $$AjustesCosechaTableTableManager(_db, _db.ajustesCosecha);
}
