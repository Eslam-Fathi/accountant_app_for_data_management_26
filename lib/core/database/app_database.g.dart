// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClientsTable extends Clients with TableInfo<$ClientsTable, Client> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _fullNameMeta =
      const VerificationMeta('fullName');
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
      'full_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clientTypeMeta =
      const VerificationMeta('clientType');
  @override
  late final GeneratedColumn<String> clientType = GeneratedColumn<String>(
      'client_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _personalIdMeta =
      const VerificationMeta('personalId');
  @override
  late final GeneratedColumn<String> personalId = GeneratedColumn<String>(
      'personal_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _taxIdMeta = const VerificationMeta('taxId');
  @override
  late final GeneratedColumn<String> taxId = GeneratedColumn<String>(
      'tax_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phonesMeta = const VerificationMeta('phones');
  @override
  late final GeneratedColumn<String> phones = GeneratedColumn<String>(
      'phones', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _industryMeta =
      const VerificationMeta('industry');
  @override
  late final GeneratedColumn<String> industry = GeneratedColumn<String>(
      'industry', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _fiscalYearStartMeta =
      const VerificationMeta('fiscalYearStart');
  @override
  late final GeneratedColumn<int> fiscalYearStart = GeneratedColumn<int>(
      'fiscal_year_start', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _vatRegisteredMeta =
      const VerificationMeta('vatRegistered');
  @override
  late final GeneratedColumn<bool> vatRegistered = GeneratedColumn<bool>(
      'vat_registered', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("vat_registered" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _vatNumberMeta =
      const VerificationMeta('vatNumber');
  @override
  late final GeneratedColumn<String> vatNumber = GeneratedColumn<String>(
      'vat_number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _clientSinceMeta =
      const VerificationMeta('clientSince');
  @override
  late final GeneratedColumn<DateTime> clientSince = GeneratedColumn<DateTime>(
      'client_since', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        fullName,
        clientType,
        personalId,
        taxId,
        phones,
        email,
        address,
        industry,
        fiscalYearStart,
        vatRegistered,
        vatNumber,
        clientSince,
        status,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(Insertable<Client> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('full_name')) {
      context.handle(_fullNameMeta,
          fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta));
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('client_type')) {
      context.handle(
          _clientTypeMeta,
          clientType.isAcceptableOrUnknown(
              data['client_type']!, _clientTypeMeta));
    } else if (isInserting) {
      context.missing(_clientTypeMeta);
    }
    if (data.containsKey('personal_id')) {
      context.handle(
          _personalIdMeta,
          personalId.isAcceptableOrUnknown(
              data['personal_id']!, _personalIdMeta));
    } else if (isInserting) {
      context.missing(_personalIdMeta);
    }
    if (data.containsKey('tax_id')) {
      context.handle(
          _taxIdMeta, taxId.isAcceptableOrUnknown(data['tax_id']!, _taxIdMeta));
    } else if (isInserting) {
      context.missing(_taxIdMeta);
    }
    if (data.containsKey('phones')) {
      context.handle(_phonesMeta,
          phones.isAcceptableOrUnknown(data['phones']!, _phonesMeta));
    } else if (isInserting) {
      context.missing(_phonesMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('industry')) {
      context.handle(_industryMeta,
          industry.isAcceptableOrUnknown(data['industry']!, _industryMeta));
    }
    if (data.containsKey('fiscal_year_start')) {
      context.handle(
          _fiscalYearStartMeta,
          fiscalYearStart.isAcceptableOrUnknown(
              data['fiscal_year_start']!, _fiscalYearStartMeta));
    }
    if (data.containsKey('vat_registered')) {
      context.handle(
          _vatRegisteredMeta,
          vatRegistered.isAcceptableOrUnknown(
              data['vat_registered']!, _vatRegisteredMeta));
    }
    if (data.containsKey('vat_number')) {
      context.handle(_vatNumberMeta,
          vatNumber.isAcceptableOrUnknown(data['vat_number']!, _vatNumberMeta));
    }
    if (data.containsKey('client_since')) {
      context.handle(
          _clientSinceMeta,
          clientSince.isAcceptableOrUnknown(
              data['client_since']!, _clientSinceMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Client map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Client(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      fullName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}full_name'])!,
      clientType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}client_type'])!,
      personalId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}personal_id'])!,
      taxId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tax_id'])!,
      phones: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phones'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      industry: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}industry']),
      fiscalYearStart: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fiscal_year_start'])!,
      vatRegistered: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}vat_registered'])!,
      vatNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vat_number']),
      clientSince: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}client_since']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ClientsTable createAlias(String alias) {
    return $ClientsTable(attachedDatabase, alias);
  }
}

class Client extends DataClass implements Insertable<Client> {
  final int id;
  final String fullName;
  final String clientType;
  final String personalId;
  final String taxId;
  final String phones;
  final String? email;
  final String? address;
  final String? industry;
  final int fiscalYearStart;
  final bool vatRegistered;
  final String? vatNumber;
  final DateTime? clientSince;
  final String status;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Client(
      {required this.id,
      required this.fullName,
      required this.clientType,
      required this.personalId,
      required this.taxId,
      required this.phones,
      this.email,
      this.address,
      this.industry,
      required this.fiscalYearStart,
      required this.vatRegistered,
      this.vatNumber,
      this.clientSince,
      required this.status,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['full_name'] = Variable<String>(fullName);
    map['client_type'] = Variable<String>(clientType);
    map['personal_id'] = Variable<String>(personalId);
    map['tax_id'] = Variable<String>(taxId);
    map['phones'] = Variable<String>(phones);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || industry != null) {
      map['industry'] = Variable<String>(industry);
    }
    map['fiscal_year_start'] = Variable<int>(fiscalYearStart);
    map['vat_registered'] = Variable<bool>(vatRegistered);
    if (!nullToAbsent || vatNumber != null) {
      map['vat_number'] = Variable<String>(vatNumber);
    }
    if (!nullToAbsent || clientSince != null) {
      map['client_since'] = Variable<DateTime>(clientSince);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ClientsCompanion toCompanion(bool nullToAbsent) {
    return ClientsCompanion(
      id: Value(id),
      fullName: Value(fullName),
      clientType: Value(clientType),
      personalId: Value(personalId),
      taxId: Value(taxId),
      phones: Value(phones),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      industry: industry == null && nullToAbsent
          ? const Value.absent()
          : Value(industry),
      fiscalYearStart: Value(fiscalYearStart),
      vatRegistered: Value(vatRegistered),
      vatNumber: vatNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(vatNumber),
      clientSince: clientSince == null && nullToAbsent
          ? const Value.absent()
          : Value(clientSince),
      status: Value(status),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Client.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Client(
      id: serializer.fromJson<int>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      clientType: serializer.fromJson<String>(json['clientType']),
      personalId: serializer.fromJson<String>(json['personalId']),
      taxId: serializer.fromJson<String>(json['taxId']),
      phones: serializer.fromJson<String>(json['phones']),
      email: serializer.fromJson<String?>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      industry: serializer.fromJson<String?>(json['industry']),
      fiscalYearStart: serializer.fromJson<int>(json['fiscalYearStart']),
      vatRegistered: serializer.fromJson<bool>(json['vatRegistered']),
      vatNumber: serializer.fromJson<String?>(json['vatNumber']),
      clientSince: serializer.fromJson<DateTime?>(json['clientSince']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fullName': serializer.toJson<String>(fullName),
      'clientType': serializer.toJson<String>(clientType),
      'personalId': serializer.toJson<String>(personalId),
      'taxId': serializer.toJson<String>(taxId),
      'phones': serializer.toJson<String>(phones),
      'email': serializer.toJson<String?>(email),
      'address': serializer.toJson<String?>(address),
      'industry': serializer.toJson<String?>(industry),
      'fiscalYearStart': serializer.toJson<int>(fiscalYearStart),
      'vatRegistered': serializer.toJson<bool>(vatRegistered),
      'vatNumber': serializer.toJson<String?>(vatNumber),
      'clientSince': serializer.toJson<DateTime?>(clientSince),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Client copyWith(
          {int? id,
          String? fullName,
          String? clientType,
          String? personalId,
          String? taxId,
          String? phones,
          Value<String?> email = const Value.absent(),
          Value<String?> address = const Value.absent(),
          Value<String?> industry = const Value.absent(),
          int? fiscalYearStart,
          bool? vatRegistered,
          Value<String?> vatNumber = const Value.absent(),
          Value<DateTime?> clientSince = const Value.absent(),
          String? status,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Client(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        clientType: clientType ?? this.clientType,
        personalId: personalId ?? this.personalId,
        taxId: taxId ?? this.taxId,
        phones: phones ?? this.phones,
        email: email.present ? email.value : this.email,
        address: address.present ? address.value : this.address,
        industry: industry.present ? industry.value : this.industry,
        fiscalYearStart: fiscalYearStart ?? this.fiscalYearStart,
        vatRegistered: vatRegistered ?? this.vatRegistered,
        vatNumber: vatNumber.present ? vatNumber.value : this.vatNumber,
        clientSince: clientSince.present ? clientSince.value : this.clientSince,
        status: status ?? this.status,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Client copyWithCompanion(ClientsCompanion data) {
    return Client(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      clientType:
          data.clientType.present ? data.clientType.value : this.clientType,
      personalId:
          data.personalId.present ? data.personalId.value : this.personalId,
      taxId: data.taxId.present ? data.taxId.value : this.taxId,
      phones: data.phones.present ? data.phones.value : this.phones,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      industry: data.industry.present ? data.industry.value : this.industry,
      fiscalYearStart: data.fiscalYearStart.present
          ? data.fiscalYearStart.value
          : this.fiscalYearStart,
      vatRegistered: data.vatRegistered.present
          ? data.vatRegistered.value
          : this.vatRegistered,
      vatNumber: data.vatNumber.present ? data.vatNumber.value : this.vatNumber,
      clientSince:
          data.clientSince.present ? data.clientSince.value : this.clientSince,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Client(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('clientType: $clientType, ')
          ..write('personalId: $personalId, ')
          ..write('taxId: $taxId, ')
          ..write('phones: $phones, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('industry: $industry, ')
          ..write('fiscalYearStart: $fiscalYearStart, ')
          ..write('vatRegistered: $vatRegistered, ')
          ..write('vatNumber: $vatNumber, ')
          ..write('clientSince: $clientSince, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      fullName,
      clientType,
      personalId,
      taxId,
      phones,
      email,
      address,
      industry,
      fiscalYearStart,
      vatRegistered,
      vatNumber,
      clientSince,
      status,
      notes,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Client &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.clientType == this.clientType &&
          other.personalId == this.personalId &&
          other.taxId == this.taxId &&
          other.phones == this.phones &&
          other.email == this.email &&
          other.address == this.address &&
          other.industry == this.industry &&
          other.fiscalYearStart == this.fiscalYearStart &&
          other.vatRegistered == this.vatRegistered &&
          other.vatNumber == this.vatNumber &&
          other.clientSince == this.clientSince &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ClientsCompanion extends UpdateCompanion<Client> {
  final Value<int> id;
  final Value<String> fullName;
  final Value<String> clientType;
  final Value<String> personalId;
  final Value<String> taxId;
  final Value<String> phones;
  final Value<String?> email;
  final Value<String?> address;
  final Value<String?> industry;
  final Value<int> fiscalYearStart;
  final Value<bool> vatRegistered;
  final Value<String?> vatNumber;
  final Value<DateTime?> clientSince;
  final Value<String> status;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ClientsCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.clientType = const Value.absent(),
    this.personalId = const Value.absent(),
    this.taxId = const Value.absent(),
    this.phones = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.industry = const Value.absent(),
    this.fiscalYearStart = const Value.absent(),
    this.vatRegistered = const Value.absent(),
    this.vatNumber = const Value.absent(),
    this.clientSince = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ClientsCompanion.insert({
    this.id = const Value.absent(),
    required String fullName,
    required String clientType,
    required String personalId,
    required String taxId,
    required String phones,
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.industry = const Value.absent(),
    this.fiscalYearStart = const Value.absent(),
    this.vatRegistered = const Value.absent(),
    this.vatNumber = const Value.absent(),
    this.clientSince = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : fullName = Value(fullName),
        clientType = Value(clientType),
        personalId = Value(personalId),
        taxId = Value(taxId),
        phones = Value(phones);
  static Insertable<Client> custom({
    Expression<int>? id,
    Expression<String>? fullName,
    Expression<String>? clientType,
    Expression<String>? personalId,
    Expression<String>? taxId,
    Expression<String>? phones,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? industry,
    Expression<int>? fiscalYearStart,
    Expression<bool>? vatRegistered,
    Expression<String>? vatNumber,
    Expression<DateTime>? clientSince,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (clientType != null) 'client_type': clientType,
      if (personalId != null) 'personal_id': personalId,
      if (taxId != null) 'tax_id': taxId,
      if (phones != null) 'phones': phones,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (industry != null) 'industry': industry,
      if (fiscalYearStart != null) 'fiscal_year_start': fiscalYearStart,
      if (vatRegistered != null) 'vat_registered': vatRegistered,
      if (vatNumber != null) 'vat_number': vatNumber,
      if (clientSince != null) 'client_since': clientSince,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ClientsCompanion copyWith(
      {Value<int>? id,
      Value<String>? fullName,
      Value<String>? clientType,
      Value<String>? personalId,
      Value<String>? taxId,
      Value<String>? phones,
      Value<String?>? email,
      Value<String?>? address,
      Value<String?>? industry,
      Value<int>? fiscalYearStart,
      Value<bool>? vatRegistered,
      Value<String?>? vatNumber,
      Value<DateTime?>? clientSince,
      Value<String>? status,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return ClientsCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      clientType: clientType ?? this.clientType,
      personalId: personalId ?? this.personalId,
      taxId: taxId ?? this.taxId,
      phones: phones ?? this.phones,
      email: email ?? this.email,
      address: address ?? this.address,
      industry: industry ?? this.industry,
      fiscalYearStart: fiscalYearStart ?? this.fiscalYearStart,
      vatRegistered: vatRegistered ?? this.vatRegistered,
      vatNumber: vatNumber ?? this.vatNumber,
      clientSince: clientSince ?? this.clientSince,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (clientType.present) {
      map['client_type'] = Variable<String>(clientType.value);
    }
    if (personalId.present) {
      map['personal_id'] = Variable<String>(personalId.value);
    }
    if (taxId.present) {
      map['tax_id'] = Variable<String>(taxId.value);
    }
    if (phones.present) {
      map['phones'] = Variable<String>(phones.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (industry.present) {
      map['industry'] = Variable<String>(industry.value);
    }
    if (fiscalYearStart.present) {
      map['fiscal_year_start'] = Variable<int>(fiscalYearStart.value);
    }
    if (vatRegistered.present) {
      map['vat_registered'] = Variable<bool>(vatRegistered.value);
    }
    if (vatNumber.present) {
      map['vat_number'] = Variable<String>(vatNumber.value);
    }
    if (clientSince.present) {
      map['client_since'] = Variable<DateTime>(clientSince.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('clientType: $clientType, ')
          ..write('personalId: $personalId, ')
          ..write('taxId: $taxId, ')
          ..write('phones: $phones, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('industry: $industry, ')
          ..write('fiscalYearStart: $fiscalYearStart, ')
          ..write('vatRegistered: $vatRegistered, ')
          ..write('vatNumber: $vatNumber, ')
          ..write('clientSince: $clientSince, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ClientDocumentsTable extends ClientDocuments
    with TableInfo<$ClientDocumentsTable, ClientDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES clients (id) ON DELETE CASCADE'));
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _originalFilenameMeta =
      const VerificationMeta('originalFilename');
  @override
  late final GeneratedColumn<String> originalFilename = GeneratedColumn<String>(
      'original_filename', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _filePathMeta =
      const VerificationMeta('filePath');
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
      'file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fileSizeBytesMeta =
      const VerificationMeta('fileSizeBytes');
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
      'file_size_bytes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _uploadedAtMeta =
      const VerificationMeta('uploadedAt');
  @override
  late final GeneratedColumn<DateTime> uploadedAt = GeneratedColumn<DateTime>(
      'uploaded_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clientId,
        category,
        displayName,
        originalFilename,
        filePath,
        fileSizeBytes,
        notes,
        uploadedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'client_documents';
  @override
  VerificationContext validateIntegrity(Insertable<ClientDocument> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('original_filename')) {
      context.handle(
          _originalFilenameMeta,
          originalFilename.isAcceptableOrUnknown(
              data['original_filename']!, _originalFilenameMeta));
    } else if (isInserting) {
      context.missing(_originalFilenameMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(_filePathMeta,
          filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta));
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
          _fileSizeBytesMeta,
          fileSizeBytes.isAcceptableOrUnknown(
              data['file_size_bytes']!, _fileSizeBytesMeta));
    } else if (isInserting) {
      context.missing(_fileSizeBytesMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('uploaded_at')) {
      context.handle(
          _uploadedAtMeta,
          uploadedAt.isAcceptableOrUnknown(
              data['uploaded_at']!, _uploadedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientDocument(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      originalFilename: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}original_filename'])!,
      filePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_path'])!,
      fileSizeBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}file_size_bytes'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      uploadedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}uploaded_at'])!,
    );
  }

  @override
  $ClientDocumentsTable createAlias(String alias) {
    return $ClientDocumentsTable(attachedDatabase, alias);
  }
}

class ClientDocument extends DataClass implements Insertable<ClientDocument> {
  final int id;
  final int clientId;
  final String category;
  final String displayName;
  final String originalFilename;
  final String filePath;
  final int fileSizeBytes;
  final String? notes;
  final DateTime uploadedAt;
  const ClientDocument(
      {required this.id,
      required this.clientId,
      required this.category,
      required this.displayName,
      required this.originalFilename,
      required this.filePath,
      required this.fileSizeBytes,
      this.notes,
      required this.uploadedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<int>(clientId);
    map['category'] = Variable<String>(category);
    map['display_name'] = Variable<String>(displayName);
    map['original_filename'] = Variable<String>(originalFilename);
    map['file_path'] = Variable<String>(filePath);
    map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['uploaded_at'] = Variable<DateTime>(uploadedAt);
    return map;
  }

  ClientDocumentsCompanion toCompanion(bool nullToAbsent) {
    return ClientDocumentsCompanion(
      id: Value(id),
      clientId: Value(clientId),
      category: Value(category),
      displayName: Value(displayName),
      originalFilename: Value(originalFilename),
      filePath: Value(filePath),
      fileSizeBytes: Value(fileSizeBytes),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      uploadedAt: Value(uploadedAt),
    );
  }

  factory ClientDocument.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientDocument(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<int>(json['clientId']),
      category: serializer.fromJson<String>(json['category']),
      displayName: serializer.fromJson<String>(json['displayName']),
      originalFilename: serializer.fromJson<String>(json['originalFilename']),
      filePath: serializer.fromJson<String>(json['filePath']),
      fileSizeBytes: serializer.fromJson<int>(json['fileSizeBytes']),
      notes: serializer.fromJson<String?>(json['notes']),
      uploadedAt: serializer.fromJson<DateTime>(json['uploadedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<int>(clientId),
      'category': serializer.toJson<String>(category),
      'displayName': serializer.toJson<String>(displayName),
      'originalFilename': serializer.toJson<String>(originalFilename),
      'filePath': serializer.toJson<String>(filePath),
      'fileSizeBytes': serializer.toJson<int>(fileSizeBytes),
      'notes': serializer.toJson<String?>(notes),
      'uploadedAt': serializer.toJson<DateTime>(uploadedAt),
    };
  }

  ClientDocument copyWith(
          {int? id,
          int? clientId,
          String? category,
          String? displayName,
          String? originalFilename,
          String? filePath,
          int? fileSizeBytes,
          Value<String?> notes = const Value.absent(),
          DateTime? uploadedAt}) =>
      ClientDocument(
        id: id ?? this.id,
        clientId: clientId ?? this.clientId,
        category: category ?? this.category,
        displayName: displayName ?? this.displayName,
        originalFilename: originalFilename ?? this.originalFilename,
        filePath: filePath ?? this.filePath,
        fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
        notes: notes.present ? notes.value : this.notes,
        uploadedAt: uploadedAt ?? this.uploadedAt,
      );
  ClientDocument copyWithCompanion(ClientDocumentsCompanion data) {
    return ClientDocument(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      category: data.category.present ? data.category.value : this.category,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      originalFilename: data.originalFilename.present
          ? data.originalFilename.value
          : this.originalFilename,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      notes: data.notes.present ? data.notes.value : this.notes,
      uploadedAt:
          data.uploadedAt.present ? data.uploadedAt.value : this.uploadedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientDocument(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('category: $category, ')
          ..write('displayName: $displayName, ')
          ..write('originalFilename: $originalFilename, ')
          ..write('filePath: $filePath, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('notes: $notes, ')
          ..write('uploadedAt: $uploadedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, clientId, category, displayName,
      originalFilename, filePath, fileSizeBytes, notes, uploadedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientDocument &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.category == this.category &&
          other.displayName == this.displayName &&
          other.originalFilename == this.originalFilename &&
          other.filePath == this.filePath &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.notes == this.notes &&
          other.uploadedAt == this.uploadedAt);
}

class ClientDocumentsCompanion extends UpdateCompanion<ClientDocument> {
  final Value<int> id;
  final Value<int> clientId;
  final Value<String> category;
  final Value<String> displayName;
  final Value<String> originalFilename;
  final Value<String> filePath;
  final Value<int> fileSizeBytes;
  final Value<String?> notes;
  final Value<DateTime> uploadedAt;
  const ClientDocumentsCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.category = const Value.absent(),
    this.displayName = const Value.absent(),
    this.originalFilename = const Value.absent(),
    this.filePath = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.notes = const Value.absent(),
    this.uploadedAt = const Value.absent(),
  });
  ClientDocumentsCompanion.insert({
    this.id = const Value.absent(),
    required int clientId,
    required String category,
    required String displayName,
    required String originalFilename,
    required String filePath,
    required int fileSizeBytes,
    this.notes = const Value.absent(),
    this.uploadedAt = const Value.absent(),
  })  : clientId = Value(clientId),
        category = Value(category),
        displayName = Value(displayName),
        originalFilename = Value(originalFilename),
        filePath = Value(filePath),
        fileSizeBytes = Value(fileSizeBytes);
  static Insertable<ClientDocument> custom({
    Expression<int>? id,
    Expression<int>? clientId,
    Expression<String>? category,
    Expression<String>? displayName,
    Expression<String>? originalFilename,
    Expression<String>? filePath,
    Expression<int>? fileSizeBytes,
    Expression<String>? notes,
    Expression<DateTime>? uploadedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (category != null) 'category': category,
      if (displayName != null) 'display_name': displayName,
      if (originalFilename != null) 'original_filename': originalFilename,
      if (filePath != null) 'file_path': filePath,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (notes != null) 'notes': notes,
      if (uploadedAt != null) 'uploaded_at': uploadedAt,
    });
  }

  ClientDocumentsCompanion copyWith(
      {Value<int>? id,
      Value<int>? clientId,
      Value<String>? category,
      Value<String>? displayName,
      Value<String>? originalFilename,
      Value<String>? filePath,
      Value<int>? fileSizeBytes,
      Value<String?>? notes,
      Value<DateTime>? uploadedAt}) {
    return ClientDocumentsCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      category: category ?? this.category,
      displayName: displayName ?? this.displayName,
      originalFilename: originalFilename ?? this.originalFilename,
      filePath: filePath ?? this.filePath,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      notes: notes ?? this.notes,
      uploadedAt: uploadedAt ?? this.uploadedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (originalFilename.present) {
      map['original_filename'] = Variable<String>(originalFilename.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (uploadedAt.present) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('category: $category, ')
          ..write('displayName: $displayName, ')
          ..write('originalFilename: $originalFilename, ')
          ..write('filePath: $filePath, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('notes: $notes, ')
          ..write('uploadedAt: $uploadedAt')
          ..write(')'))
        .toString();
  }
}

class $InvoicesTable extends Invoices with TableInfo<$InvoicesTable, Invoice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvoicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _invoiceNumberMeta =
      const VerificationMeta('invoiceNumber');
  @override
  late final GeneratedColumn<String> invoiceNumber = GeneratedColumn<String>(
      'invoice_number', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES clients (id) ON DELETE RESTRICT'));
  static const VerificationMeta _issueDateMeta =
      const VerificationMeta('issueDate');
  @override
  late final GeneratedColumn<DateTime> issueDate = GeneratedColumn<DateTime>(
      'issue_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('USD'));
  static const VerificationMeta _discountAmountMeta =
      const VerificationMeta('discountAmount');
  @override
  late final GeneratedColumn<double> discountAmount = GeneratedColumn<double>(
      'discount_amount', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _discountIsPercentMeta =
      const VerificationMeta('discountIsPercent');
  @override
  late final GeneratedColumn<bool> discountIsPercent = GeneratedColumn<bool>(
      'discount_is_percent', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("discount_is_percent" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _subtotalMeta =
      const VerificationMeta('subtotal');
  @override
  late final GeneratedColumn<double> subtotal = GeneratedColumn<double>(
      'subtotal', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _totalVatMeta =
      const VerificationMeta('totalVat');
  @override
  late final GeneratedColumn<double> totalVat = GeneratedColumn<double>(
      'total_vat', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
      'total', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _paymentStatusMeta =
      const VerificationMeta('paymentStatus');
  @override
  late final GeneratedColumn<String> paymentStatus = GeneratedColumn<String>(
      'payment_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('unpaid'));
  static const VerificationMeta _amountPaidMeta =
      const VerificationMeta('amountPaid');
  @override
  late final GeneratedColumn<double> amountPaid = GeneratedColumn<double>(
      'amount_paid', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _paymentDateMeta =
      const VerificationMeta('paymentDate');
  @override
  late final GeneratedColumn<DateTime> paymentDate = GeneratedColumn<DateTime>(
      'payment_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _notesInternalMeta =
      const VerificationMeta('notesInternal');
  @override
  late final GeneratedColumn<String> notesInternal = GeneratedColumn<String>(
      'notes_internal', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesClientMeta =
      const VerificationMeta('notesClient');
  @override
  late final GeneratedColumn<String> notesClient = GeneratedColumn<String>(
      'notes_client', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        invoiceNumber,
        clientId,
        issueDate,
        dueDate,
        currency,
        discountAmount,
        discountIsPercent,
        subtotal,
        totalVat,
        total,
        paymentStatus,
        amountPaid,
        paymentDate,
        notesInternal,
        notesClient,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invoices';
  @override
  VerificationContext validateIntegrity(Insertable<Invoice> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('invoice_number')) {
      context.handle(
          _invoiceNumberMeta,
          invoiceNumber.isAcceptableOrUnknown(
              data['invoice_number']!, _invoiceNumberMeta));
    } else if (isInserting) {
      context.missing(_invoiceNumberMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('issue_date')) {
      context.handle(_issueDateMeta,
          issueDate.isAcceptableOrUnknown(data['issue_date']!, _issueDateMeta));
    } else if (isInserting) {
      context.missing(_issueDateMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('discount_amount')) {
      context.handle(
          _discountAmountMeta,
          discountAmount.isAcceptableOrUnknown(
              data['discount_amount']!, _discountAmountMeta));
    }
    if (data.containsKey('discount_is_percent')) {
      context.handle(
          _discountIsPercentMeta,
          discountIsPercent.isAcceptableOrUnknown(
              data['discount_is_percent']!, _discountIsPercentMeta));
    }
    if (data.containsKey('subtotal')) {
      context.handle(_subtotalMeta,
          subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta));
    }
    if (data.containsKey('total_vat')) {
      context.handle(_totalVatMeta,
          totalVat.isAcceptableOrUnknown(data['total_vat']!, _totalVatMeta));
    }
    if (data.containsKey('total')) {
      context.handle(
          _totalMeta, total.isAcceptableOrUnknown(data['total']!, _totalMeta));
    }
    if (data.containsKey('payment_status')) {
      context.handle(
          _paymentStatusMeta,
          paymentStatus.isAcceptableOrUnknown(
              data['payment_status']!, _paymentStatusMeta));
    }
    if (data.containsKey('amount_paid')) {
      context.handle(
          _amountPaidMeta,
          amountPaid.isAcceptableOrUnknown(
              data['amount_paid']!, _amountPaidMeta));
    }
    if (data.containsKey('payment_date')) {
      context.handle(
          _paymentDateMeta,
          paymentDate.isAcceptableOrUnknown(
              data['payment_date']!, _paymentDateMeta));
    }
    if (data.containsKey('notes_internal')) {
      context.handle(
          _notesInternalMeta,
          notesInternal.isAcceptableOrUnknown(
              data['notes_internal']!, _notesInternalMeta));
    }
    if (data.containsKey('notes_client')) {
      context.handle(
          _notesClientMeta,
          notesClient.isAcceptableOrUnknown(
              data['notes_client']!, _notesClientMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Invoice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Invoice(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      invoiceNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}invoice_number'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
      issueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}issue_date'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      discountAmount: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}discount_amount'])!,
      discountIsPercent: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}discount_is_percent'])!,
      subtotal: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}subtotal'])!,
      totalVat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_vat'])!,
      total: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total'])!,
      paymentStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_status'])!,
      amountPaid: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount_paid'])!,
      paymentDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}payment_date']),
      notesInternal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes_internal']),
      notesClient: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes_client']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $InvoicesTable createAlias(String alias) {
    return $InvoicesTable(attachedDatabase, alias);
  }
}

class Invoice extends DataClass implements Insertable<Invoice> {
  final int id;
  final String invoiceNumber;
  final int clientId;
  final DateTime issueDate;
  final DateTime dueDate;
  final String currency;
  final double discountAmount;
  final bool discountIsPercent;
  final double subtotal;
  final double totalVat;
  final double total;
  final String paymentStatus;
  final double amountPaid;
  final DateTime? paymentDate;
  final String? notesInternal;
  final String? notesClient;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Invoice(
      {required this.id,
      required this.invoiceNumber,
      required this.clientId,
      required this.issueDate,
      required this.dueDate,
      required this.currency,
      required this.discountAmount,
      required this.discountIsPercent,
      required this.subtotal,
      required this.totalVat,
      required this.total,
      required this.paymentStatus,
      required this.amountPaid,
      this.paymentDate,
      this.notesInternal,
      this.notesClient,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['invoice_number'] = Variable<String>(invoiceNumber);
    map['client_id'] = Variable<int>(clientId);
    map['issue_date'] = Variable<DateTime>(issueDate);
    map['due_date'] = Variable<DateTime>(dueDate);
    map['currency'] = Variable<String>(currency);
    map['discount_amount'] = Variable<double>(discountAmount);
    map['discount_is_percent'] = Variable<bool>(discountIsPercent);
    map['subtotal'] = Variable<double>(subtotal);
    map['total_vat'] = Variable<double>(totalVat);
    map['total'] = Variable<double>(total);
    map['payment_status'] = Variable<String>(paymentStatus);
    map['amount_paid'] = Variable<double>(amountPaid);
    if (!nullToAbsent || paymentDate != null) {
      map['payment_date'] = Variable<DateTime>(paymentDate);
    }
    if (!nullToAbsent || notesInternal != null) {
      map['notes_internal'] = Variable<String>(notesInternal);
    }
    if (!nullToAbsent || notesClient != null) {
      map['notes_client'] = Variable<String>(notesClient);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  InvoicesCompanion toCompanion(bool nullToAbsent) {
    return InvoicesCompanion(
      id: Value(id),
      invoiceNumber: Value(invoiceNumber),
      clientId: Value(clientId),
      issueDate: Value(issueDate),
      dueDate: Value(dueDate),
      currency: Value(currency),
      discountAmount: Value(discountAmount),
      discountIsPercent: Value(discountIsPercent),
      subtotal: Value(subtotal),
      totalVat: Value(totalVat),
      total: Value(total),
      paymentStatus: Value(paymentStatus),
      amountPaid: Value(amountPaid),
      paymentDate: paymentDate == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentDate),
      notesInternal: notesInternal == null && nullToAbsent
          ? const Value.absent()
          : Value(notesInternal),
      notesClient: notesClient == null && nullToAbsent
          ? const Value.absent()
          : Value(notesClient),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Invoice.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Invoice(
      id: serializer.fromJson<int>(json['id']),
      invoiceNumber: serializer.fromJson<String>(json['invoiceNumber']),
      clientId: serializer.fromJson<int>(json['clientId']),
      issueDate: serializer.fromJson<DateTime>(json['issueDate']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      currency: serializer.fromJson<String>(json['currency']),
      discountAmount: serializer.fromJson<double>(json['discountAmount']),
      discountIsPercent: serializer.fromJson<bool>(json['discountIsPercent']),
      subtotal: serializer.fromJson<double>(json['subtotal']),
      totalVat: serializer.fromJson<double>(json['totalVat']),
      total: serializer.fromJson<double>(json['total']),
      paymentStatus: serializer.fromJson<String>(json['paymentStatus']),
      amountPaid: serializer.fromJson<double>(json['amountPaid']),
      paymentDate: serializer.fromJson<DateTime?>(json['paymentDate']),
      notesInternal: serializer.fromJson<String?>(json['notesInternal']),
      notesClient: serializer.fromJson<String?>(json['notesClient']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'invoiceNumber': serializer.toJson<String>(invoiceNumber),
      'clientId': serializer.toJson<int>(clientId),
      'issueDate': serializer.toJson<DateTime>(issueDate),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'currency': serializer.toJson<String>(currency),
      'discountAmount': serializer.toJson<double>(discountAmount),
      'discountIsPercent': serializer.toJson<bool>(discountIsPercent),
      'subtotal': serializer.toJson<double>(subtotal),
      'totalVat': serializer.toJson<double>(totalVat),
      'total': serializer.toJson<double>(total),
      'paymentStatus': serializer.toJson<String>(paymentStatus),
      'amountPaid': serializer.toJson<double>(amountPaid),
      'paymentDate': serializer.toJson<DateTime?>(paymentDate),
      'notesInternal': serializer.toJson<String?>(notesInternal),
      'notesClient': serializer.toJson<String?>(notesClient),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Invoice copyWith(
          {int? id,
          String? invoiceNumber,
          int? clientId,
          DateTime? issueDate,
          DateTime? dueDate,
          String? currency,
          double? discountAmount,
          bool? discountIsPercent,
          double? subtotal,
          double? totalVat,
          double? total,
          String? paymentStatus,
          double? amountPaid,
          Value<DateTime?> paymentDate = const Value.absent(),
          Value<String?> notesInternal = const Value.absent(),
          Value<String?> notesClient = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Invoice(
        id: id ?? this.id,
        invoiceNumber: invoiceNumber ?? this.invoiceNumber,
        clientId: clientId ?? this.clientId,
        issueDate: issueDate ?? this.issueDate,
        dueDate: dueDate ?? this.dueDate,
        currency: currency ?? this.currency,
        discountAmount: discountAmount ?? this.discountAmount,
        discountIsPercent: discountIsPercent ?? this.discountIsPercent,
        subtotal: subtotal ?? this.subtotal,
        totalVat: totalVat ?? this.totalVat,
        total: total ?? this.total,
        paymentStatus: paymentStatus ?? this.paymentStatus,
        amountPaid: amountPaid ?? this.amountPaid,
        paymentDate: paymentDate.present ? paymentDate.value : this.paymentDate,
        notesInternal:
            notesInternal.present ? notesInternal.value : this.notesInternal,
        notesClient: notesClient.present ? notesClient.value : this.notesClient,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Invoice copyWithCompanion(InvoicesCompanion data) {
    return Invoice(
      id: data.id.present ? data.id.value : this.id,
      invoiceNumber: data.invoiceNumber.present
          ? data.invoiceNumber.value
          : this.invoiceNumber,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      issueDate: data.issueDate.present ? data.issueDate.value : this.issueDate,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      currency: data.currency.present ? data.currency.value : this.currency,
      discountAmount: data.discountAmount.present
          ? data.discountAmount.value
          : this.discountAmount,
      discountIsPercent: data.discountIsPercent.present
          ? data.discountIsPercent.value
          : this.discountIsPercent,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      totalVat: data.totalVat.present ? data.totalVat.value : this.totalVat,
      total: data.total.present ? data.total.value : this.total,
      paymentStatus: data.paymentStatus.present
          ? data.paymentStatus.value
          : this.paymentStatus,
      amountPaid:
          data.amountPaid.present ? data.amountPaid.value : this.amountPaid,
      paymentDate:
          data.paymentDate.present ? data.paymentDate.value : this.paymentDate,
      notesInternal: data.notesInternal.present
          ? data.notesInternal.value
          : this.notesInternal,
      notesClient:
          data.notesClient.present ? data.notesClient.value : this.notesClient,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Invoice(')
          ..write('id: $id, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('clientId: $clientId, ')
          ..write('issueDate: $issueDate, ')
          ..write('dueDate: $dueDate, ')
          ..write('currency: $currency, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('discountIsPercent: $discountIsPercent, ')
          ..write('subtotal: $subtotal, ')
          ..write('totalVat: $totalVat, ')
          ..write('total: $total, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('amountPaid: $amountPaid, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('notesInternal: $notesInternal, ')
          ..write('notesClient: $notesClient, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      invoiceNumber,
      clientId,
      issueDate,
      dueDate,
      currency,
      discountAmount,
      discountIsPercent,
      subtotal,
      totalVat,
      total,
      paymentStatus,
      amountPaid,
      paymentDate,
      notesInternal,
      notesClient,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Invoice &&
          other.id == this.id &&
          other.invoiceNumber == this.invoiceNumber &&
          other.clientId == this.clientId &&
          other.issueDate == this.issueDate &&
          other.dueDate == this.dueDate &&
          other.currency == this.currency &&
          other.discountAmount == this.discountAmount &&
          other.discountIsPercent == this.discountIsPercent &&
          other.subtotal == this.subtotal &&
          other.totalVat == this.totalVat &&
          other.total == this.total &&
          other.paymentStatus == this.paymentStatus &&
          other.amountPaid == this.amountPaid &&
          other.paymentDate == this.paymentDate &&
          other.notesInternal == this.notesInternal &&
          other.notesClient == this.notesClient &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class InvoicesCompanion extends UpdateCompanion<Invoice> {
  final Value<int> id;
  final Value<String> invoiceNumber;
  final Value<int> clientId;
  final Value<DateTime> issueDate;
  final Value<DateTime> dueDate;
  final Value<String> currency;
  final Value<double> discountAmount;
  final Value<bool> discountIsPercent;
  final Value<double> subtotal;
  final Value<double> totalVat;
  final Value<double> total;
  final Value<String> paymentStatus;
  final Value<double> amountPaid;
  final Value<DateTime?> paymentDate;
  final Value<String?> notesInternal;
  final Value<String?> notesClient;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const InvoicesCompanion({
    this.id = const Value.absent(),
    this.invoiceNumber = const Value.absent(),
    this.clientId = const Value.absent(),
    this.issueDate = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.currency = const Value.absent(),
    this.discountAmount = const Value.absent(),
    this.discountIsPercent = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.totalVat = const Value.absent(),
    this.total = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.amountPaid = const Value.absent(),
    this.paymentDate = const Value.absent(),
    this.notesInternal = const Value.absent(),
    this.notesClient = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  InvoicesCompanion.insert({
    this.id = const Value.absent(),
    required String invoiceNumber,
    required int clientId,
    required DateTime issueDate,
    required DateTime dueDate,
    this.currency = const Value.absent(),
    this.discountAmount = const Value.absent(),
    this.discountIsPercent = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.totalVat = const Value.absent(),
    this.total = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.amountPaid = const Value.absent(),
    this.paymentDate = const Value.absent(),
    this.notesInternal = const Value.absent(),
    this.notesClient = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : invoiceNumber = Value(invoiceNumber),
        clientId = Value(clientId),
        issueDate = Value(issueDate),
        dueDate = Value(dueDate);
  static Insertable<Invoice> custom({
    Expression<int>? id,
    Expression<String>? invoiceNumber,
    Expression<int>? clientId,
    Expression<DateTime>? issueDate,
    Expression<DateTime>? dueDate,
    Expression<String>? currency,
    Expression<double>? discountAmount,
    Expression<bool>? discountIsPercent,
    Expression<double>? subtotal,
    Expression<double>? totalVat,
    Expression<double>? total,
    Expression<String>? paymentStatus,
    Expression<double>? amountPaid,
    Expression<DateTime>? paymentDate,
    Expression<String>? notesInternal,
    Expression<String>? notesClient,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (invoiceNumber != null) 'invoice_number': invoiceNumber,
      if (clientId != null) 'client_id': clientId,
      if (issueDate != null) 'issue_date': issueDate,
      if (dueDate != null) 'due_date': dueDate,
      if (currency != null) 'currency': currency,
      if (discountAmount != null) 'discount_amount': discountAmount,
      if (discountIsPercent != null) 'discount_is_percent': discountIsPercent,
      if (subtotal != null) 'subtotal': subtotal,
      if (totalVat != null) 'total_vat': totalVat,
      if (total != null) 'total': total,
      if (paymentStatus != null) 'payment_status': paymentStatus,
      if (amountPaid != null) 'amount_paid': amountPaid,
      if (paymentDate != null) 'payment_date': paymentDate,
      if (notesInternal != null) 'notes_internal': notesInternal,
      if (notesClient != null) 'notes_client': notesClient,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  InvoicesCompanion copyWith(
      {Value<int>? id,
      Value<String>? invoiceNumber,
      Value<int>? clientId,
      Value<DateTime>? issueDate,
      Value<DateTime>? dueDate,
      Value<String>? currency,
      Value<double>? discountAmount,
      Value<bool>? discountIsPercent,
      Value<double>? subtotal,
      Value<double>? totalVat,
      Value<double>? total,
      Value<String>? paymentStatus,
      Value<double>? amountPaid,
      Value<DateTime?>? paymentDate,
      Value<String?>? notesInternal,
      Value<String?>? notesClient,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return InvoicesCompanion(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      clientId: clientId ?? this.clientId,
      issueDate: issueDate ?? this.issueDate,
      dueDate: dueDate ?? this.dueDate,
      currency: currency ?? this.currency,
      discountAmount: discountAmount ?? this.discountAmount,
      discountIsPercent: discountIsPercent ?? this.discountIsPercent,
      subtotal: subtotal ?? this.subtotal,
      totalVat: totalVat ?? this.totalVat,
      total: total ?? this.total,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      amountPaid: amountPaid ?? this.amountPaid,
      paymentDate: paymentDate ?? this.paymentDate,
      notesInternal: notesInternal ?? this.notesInternal,
      notesClient: notesClient ?? this.notesClient,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (invoiceNumber.present) {
      map['invoice_number'] = Variable<String>(invoiceNumber.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (issueDate.present) {
      map['issue_date'] = Variable<DateTime>(issueDate.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (discountAmount.present) {
      map['discount_amount'] = Variable<double>(discountAmount.value);
    }
    if (discountIsPercent.present) {
      map['discount_is_percent'] = Variable<bool>(discountIsPercent.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<double>(subtotal.value);
    }
    if (totalVat.present) {
      map['total_vat'] = Variable<double>(totalVat.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (paymentStatus.present) {
      map['payment_status'] = Variable<String>(paymentStatus.value);
    }
    if (amountPaid.present) {
      map['amount_paid'] = Variable<double>(amountPaid.value);
    }
    if (paymentDate.present) {
      map['payment_date'] = Variable<DateTime>(paymentDate.value);
    }
    if (notesInternal.present) {
      map['notes_internal'] = Variable<String>(notesInternal.value);
    }
    if (notesClient.present) {
      map['notes_client'] = Variable<String>(notesClient.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvoicesCompanion(')
          ..write('id: $id, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('clientId: $clientId, ')
          ..write('issueDate: $issueDate, ')
          ..write('dueDate: $dueDate, ')
          ..write('currency: $currency, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('discountIsPercent: $discountIsPercent, ')
          ..write('subtotal: $subtotal, ')
          ..write('totalVat: $totalVat, ')
          ..write('total: $total, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('amountPaid: $amountPaid, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('notesInternal: $notesInternal, ')
          ..write('notesClient: $notesClient, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $InvoiceItemsTable extends InvoiceItems
    with TableInfo<$InvoiceItemsTable, InvoiceItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvoiceItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _invoiceIdMeta =
      const VerificationMeta('invoiceId');
  @override
  late final GeneratedColumn<int> invoiceId = GeneratedColumn<int>(
      'invoice_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES invoices (id) ON DELETE CASCADE'));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
      'quantity', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _unitPriceMeta =
      const VerificationMeta('unitPrice');
  @override
  late final GeneratedColumn<double> unitPrice = GeneratedColumn<double>(
      'unit_price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _vatRateMeta =
      const VerificationMeta('vatRate');
  @override
  late final GeneratedColumn<double> vatRate = GeneratedColumn<double>(
      'vat_rate', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lineTotalMeta =
      const VerificationMeta('lineTotal');
  @override
  late final GeneratedColumn<double> lineTotal = GeneratedColumn<double>(
      'line_total', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        invoiceId,
        description,
        quantity,
        unitPrice,
        vatRate,
        lineTotal,
        sortOrder
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invoice_items';
  @override
  VerificationContext validateIntegrity(Insertable<InvoiceItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('invoice_id')) {
      context.handle(_invoiceIdMeta,
          invoiceId.isAcceptableOrUnknown(data['invoice_id']!, _invoiceIdMeta));
    } else if (isInserting) {
      context.missing(_invoiceIdMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    }
    if (data.containsKey('unit_price')) {
      context.handle(_unitPriceMeta,
          unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta));
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    if (data.containsKey('vat_rate')) {
      context.handle(_vatRateMeta,
          vatRate.isAcceptableOrUnknown(data['vat_rate']!, _vatRateMeta));
    }
    if (data.containsKey('line_total')) {
      context.handle(_lineTotalMeta,
          lineTotal.isAcceptableOrUnknown(data['line_total']!, _lineTotalMeta));
    } else if (isInserting) {
      context.missing(_lineTotalMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InvoiceItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InvoiceItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      invoiceId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}invoice_id'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}quantity'])!,
      unitPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}unit_price'])!,
      vatRate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}vat_rate'])!,
      lineTotal: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}line_total'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $InvoiceItemsTable createAlias(String alias) {
    return $InvoiceItemsTable(attachedDatabase, alias);
  }
}

class InvoiceItem extends DataClass implements Insertable<InvoiceItem> {
  final int id;
  final int invoiceId;
  final String description;
  final double quantity;
  final double unitPrice;
  final double vatRate;
  final double lineTotal;
  final int sortOrder;
  const InvoiceItem(
      {required this.id,
      required this.invoiceId,
      required this.description,
      required this.quantity,
      required this.unitPrice,
      required this.vatRate,
      required this.lineTotal,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['invoice_id'] = Variable<int>(invoiceId);
    map['description'] = Variable<String>(description);
    map['quantity'] = Variable<double>(quantity);
    map['unit_price'] = Variable<double>(unitPrice);
    map['vat_rate'] = Variable<double>(vatRate);
    map['line_total'] = Variable<double>(lineTotal);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  InvoiceItemsCompanion toCompanion(bool nullToAbsent) {
    return InvoiceItemsCompanion(
      id: Value(id),
      invoiceId: Value(invoiceId),
      description: Value(description),
      quantity: Value(quantity),
      unitPrice: Value(unitPrice),
      vatRate: Value(vatRate),
      lineTotal: Value(lineTotal),
      sortOrder: Value(sortOrder),
    );
  }

  factory InvoiceItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InvoiceItem(
      id: serializer.fromJson<int>(json['id']),
      invoiceId: serializer.fromJson<int>(json['invoiceId']),
      description: serializer.fromJson<String>(json['description']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unitPrice: serializer.fromJson<double>(json['unitPrice']),
      vatRate: serializer.fromJson<double>(json['vatRate']),
      lineTotal: serializer.fromJson<double>(json['lineTotal']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'invoiceId': serializer.toJson<int>(invoiceId),
      'description': serializer.toJson<String>(description),
      'quantity': serializer.toJson<double>(quantity),
      'unitPrice': serializer.toJson<double>(unitPrice),
      'vatRate': serializer.toJson<double>(vatRate),
      'lineTotal': serializer.toJson<double>(lineTotal),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  InvoiceItem copyWith(
          {int? id,
          int? invoiceId,
          String? description,
          double? quantity,
          double? unitPrice,
          double? vatRate,
          double? lineTotal,
          int? sortOrder}) =>
      InvoiceItem(
        id: id ?? this.id,
        invoiceId: invoiceId ?? this.invoiceId,
        description: description ?? this.description,
        quantity: quantity ?? this.quantity,
        unitPrice: unitPrice ?? this.unitPrice,
        vatRate: vatRate ?? this.vatRate,
        lineTotal: lineTotal ?? this.lineTotal,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  InvoiceItem copyWithCompanion(InvoiceItemsCompanion data) {
    return InvoiceItem(
      id: data.id.present ? data.id.value : this.id,
      invoiceId: data.invoiceId.present ? data.invoiceId.value : this.invoiceId,
      description:
          data.description.present ? data.description.value : this.description,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      vatRate: data.vatRate.present ? data.vatRate.value : this.vatRate,
      lineTotal: data.lineTotal.present ? data.lineTotal.value : this.lineTotal,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InvoiceItem(')
          ..write('id: $id, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('description: $description, ')
          ..write('quantity: $quantity, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('vatRate: $vatRate, ')
          ..write('lineTotal: $lineTotal, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, invoiceId, description, quantity,
      unitPrice, vatRate, lineTotal, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InvoiceItem &&
          other.id == this.id &&
          other.invoiceId == this.invoiceId &&
          other.description == this.description &&
          other.quantity == this.quantity &&
          other.unitPrice == this.unitPrice &&
          other.vatRate == this.vatRate &&
          other.lineTotal == this.lineTotal &&
          other.sortOrder == this.sortOrder);
}

class InvoiceItemsCompanion extends UpdateCompanion<InvoiceItem> {
  final Value<int> id;
  final Value<int> invoiceId;
  final Value<String> description;
  final Value<double> quantity;
  final Value<double> unitPrice;
  final Value<double> vatRate;
  final Value<double> lineTotal;
  final Value<int> sortOrder;
  const InvoiceItemsCompanion({
    this.id = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.description = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.vatRate = const Value.absent(),
    this.lineTotal = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  InvoiceItemsCompanion.insert({
    this.id = const Value.absent(),
    required int invoiceId,
    required String description,
    this.quantity = const Value.absent(),
    required double unitPrice,
    this.vatRate = const Value.absent(),
    required double lineTotal,
    this.sortOrder = const Value.absent(),
  })  : invoiceId = Value(invoiceId),
        description = Value(description),
        unitPrice = Value(unitPrice),
        lineTotal = Value(lineTotal);
  static Insertable<InvoiceItem> custom({
    Expression<int>? id,
    Expression<int>? invoiceId,
    Expression<String>? description,
    Expression<double>? quantity,
    Expression<double>? unitPrice,
    Expression<double>? vatRate,
    Expression<double>? lineTotal,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (invoiceId != null) 'invoice_id': invoiceId,
      if (description != null) 'description': description,
      if (quantity != null) 'quantity': quantity,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (vatRate != null) 'vat_rate': vatRate,
      if (lineTotal != null) 'line_total': lineTotal,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  InvoiceItemsCompanion copyWith(
      {Value<int>? id,
      Value<int>? invoiceId,
      Value<String>? description,
      Value<double>? quantity,
      Value<double>? unitPrice,
      Value<double>? vatRate,
      Value<double>? lineTotal,
      Value<int>? sortOrder}) {
    return InvoiceItemsCompanion(
      id: id ?? this.id,
      invoiceId: invoiceId ?? this.invoiceId,
      description: description ?? this.description,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      vatRate: vatRate ?? this.vatRate,
      lineTotal: lineTotal ?? this.lineTotal,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (invoiceId.present) {
      map['invoice_id'] = Variable<int>(invoiceId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<double>(unitPrice.value);
    }
    if (vatRate.present) {
      map['vat_rate'] = Variable<double>(vatRate.value);
    }
    if (lineTotal.present) {
      map['line_total'] = Variable<double>(lineTotal.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvoiceItemsCompanion(')
          ..write('id: $id, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('description: $description, ')
          ..write('quantity: $quantity, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('vatRate: $vatRate, ')
          ..write('lineTotal: $lineTotal, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses with TableInfo<$ExpensesTable, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _expenseDateMeta =
      const VerificationMeta('expenseDate');
  @override
  late final GeneratedColumn<DateTime> expenseDate = GeneratedColumn<DateTime>(
      'expense_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _subcategoryMeta =
      const VerificationMeta('subcategory');
  @override
  late final GeneratedColumn<String> subcategory = GeneratedColumn<String>(
      'subcategory', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('USD'));
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES clients (id) ON DELETE SET NULL'));
  static const VerificationMeta _isBillableMeta =
      const VerificationMeta('isBillable');
  @override
  late final GeneratedColumn<bool> isBillable = GeneratedColumn<bool>(
      'is_billable', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_billable" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isBilledMeta =
      const VerificationMeta('isBilled');
  @override
  late final GeneratedColumn<bool> isBilled = GeneratedColumn<bool>(
      'is_billed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_billed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _receiptFilePathMeta =
      const VerificationMeta('receiptFilePath');
  @override
  late final GeneratedColumn<String> receiptFilePath = GeneratedColumn<String>(
      'receipt_file_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _paymentMethodMeta =
      const VerificationMeta('paymentMethod');
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
      'payment_method', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('cash'));
  static const VerificationMeta _isTaxDeductibleMeta =
      const VerificationMeta('isTaxDeductible');
  @override
  late final GeneratedColumn<bool> isTaxDeductible = GeneratedColumn<bool>(
      'is_tax_deductible', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_tax_deductible" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        expenseDate,
        category,
        subcategory,
        description,
        amount,
        currency,
        clientId,
        isBillable,
        isBilled,
        receiptFilePath,
        paymentMethod,
        isTaxDeductible,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(Insertable<Expense> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('expense_date')) {
      context.handle(
          _expenseDateMeta,
          expenseDate.isAcceptableOrUnknown(
              data['expense_date']!, _expenseDateMeta));
    } else if (isInserting) {
      context.missing(_expenseDateMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('subcategory')) {
      context.handle(
          _subcategoryMeta,
          subcategory.isAcceptableOrUnknown(
              data['subcategory']!, _subcategoryMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    }
    if (data.containsKey('is_billable')) {
      context.handle(
          _isBillableMeta,
          isBillable.isAcceptableOrUnknown(
              data['is_billable']!, _isBillableMeta));
    }
    if (data.containsKey('is_billed')) {
      context.handle(_isBilledMeta,
          isBilled.isAcceptableOrUnknown(data['is_billed']!, _isBilledMeta));
    }
    if (data.containsKey('receipt_file_path')) {
      context.handle(
          _receiptFilePathMeta,
          receiptFilePath.isAcceptableOrUnknown(
              data['receipt_file_path']!, _receiptFilePathMeta));
    }
    if (data.containsKey('payment_method')) {
      context.handle(
          _paymentMethodMeta,
          paymentMethod.isAcceptableOrUnknown(
              data['payment_method']!, _paymentMethodMeta));
    }
    if (data.containsKey('is_tax_deductible')) {
      context.handle(
          _isTaxDeductibleMeta,
          isTaxDeductible.isAcceptableOrUnknown(
              data['is_tax_deductible']!, _isTaxDeductibleMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      expenseDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expense_date'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      subcategory: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}subcategory']),
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id']),
      isBillable: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_billable'])!,
      isBilled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_billed'])!,
      receiptFilePath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}receipt_file_path']),
      paymentMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_method'])!,
      isTaxDeductible: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_tax_deductible'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }
}

class Expense extends DataClass implements Insertable<Expense> {
  final int id;
  final DateTime expenseDate;
  final String category;
  final String? subcategory;
  final String description;
  final double amount;
  final String currency;
  final int? clientId;
  final bool isBillable;
  final bool isBilled;
  final String? receiptFilePath;
  final String paymentMethod;
  final bool isTaxDeductible;
  final String? notes;
  final DateTime createdAt;
  const Expense(
      {required this.id,
      required this.expenseDate,
      required this.category,
      this.subcategory,
      required this.description,
      required this.amount,
      required this.currency,
      this.clientId,
      required this.isBillable,
      required this.isBilled,
      this.receiptFilePath,
      required this.paymentMethod,
      required this.isTaxDeductible,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['expense_date'] = Variable<DateTime>(expenseDate);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || subcategory != null) {
      map['subcategory'] = Variable<String>(subcategory);
    }
    map['description'] = Variable<String>(description);
    map['amount'] = Variable<double>(amount);
    map['currency'] = Variable<String>(currency);
    if (!nullToAbsent || clientId != null) {
      map['client_id'] = Variable<int>(clientId);
    }
    map['is_billable'] = Variable<bool>(isBillable);
    map['is_billed'] = Variable<bool>(isBilled);
    if (!nullToAbsent || receiptFilePath != null) {
      map['receipt_file_path'] = Variable<String>(receiptFilePath);
    }
    map['payment_method'] = Variable<String>(paymentMethod);
    map['is_tax_deductible'] = Variable<bool>(isTaxDeductible);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      expenseDate: Value(expenseDate),
      category: Value(category),
      subcategory: subcategory == null && nullToAbsent
          ? const Value.absent()
          : Value(subcategory),
      description: Value(description),
      amount: Value(amount),
      currency: Value(currency),
      clientId: clientId == null && nullToAbsent
          ? const Value.absent()
          : Value(clientId),
      isBillable: Value(isBillable),
      isBilled: Value(isBilled),
      receiptFilePath: receiptFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptFilePath),
      paymentMethod: Value(paymentMethod),
      isTaxDeductible: Value(isTaxDeductible),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Expense.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      id: serializer.fromJson<int>(json['id']),
      expenseDate: serializer.fromJson<DateTime>(json['expenseDate']),
      category: serializer.fromJson<String>(json['category']),
      subcategory: serializer.fromJson<String?>(json['subcategory']),
      description: serializer.fromJson<String>(json['description']),
      amount: serializer.fromJson<double>(json['amount']),
      currency: serializer.fromJson<String>(json['currency']),
      clientId: serializer.fromJson<int?>(json['clientId']),
      isBillable: serializer.fromJson<bool>(json['isBillable']),
      isBilled: serializer.fromJson<bool>(json['isBilled']),
      receiptFilePath: serializer.fromJson<String?>(json['receiptFilePath']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      isTaxDeductible: serializer.fromJson<bool>(json['isTaxDeductible']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'expenseDate': serializer.toJson<DateTime>(expenseDate),
      'category': serializer.toJson<String>(category),
      'subcategory': serializer.toJson<String?>(subcategory),
      'description': serializer.toJson<String>(description),
      'amount': serializer.toJson<double>(amount),
      'currency': serializer.toJson<String>(currency),
      'clientId': serializer.toJson<int?>(clientId),
      'isBillable': serializer.toJson<bool>(isBillable),
      'isBilled': serializer.toJson<bool>(isBilled),
      'receiptFilePath': serializer.toJson<String?>(receiptFilePath),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'isTaxDeductible': serializer.toJson<bool>(isTaxDeductible),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Expense copyWith(
          {int? id,
          DateTime? expenseDate,
          String? category,
          Value<String?> subcategory = const Value.absent(),
          String? description,
          double? amount,
          String? currency,
          Value<int?> clientId = const Value.absent(),
          bool? isBillable,
          bool? isBilled,
          Value<String?> receiptFilePath = const Value.absent(),
          String? paymentMethod,
          bool? isTaxDeductible,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      Expense(
        id: id ?? this.id,
        expenseDate: expenseDate ?? this.expenseDate,
        category: category ?? this.category,
        subcategory: subcategory.present ? subcategory.value : this.subcategory,
        description: description ?? this.description,
        amount: amount ?? this.amount,
        currency: currency ?? this.currency,
        clientId: clientId.present ? clientId.value : this.clientId,
        isBillable: isBillable ?? this.isBillable,
        isBilled: isBilled ?? this.isBilled,
        receiptFilePath: receiptFilePath.present
            ? receiptFilePath.value
            : this.receiptFilePath,
        paymentMethod: paymentMethod ?? this.paymentMethod,
        isTaxDeductible: isTaxDeductible ?? this.isTaxDeductible,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      id: data.id.present ? data.id.value : this.id,
      expenseDate:
          data.expenseDate.present ? data.expenseDate.value : this.expenseDate,
      category: data.category.present ? data.category.value : this.category,
      subcategory:
          data.subcategory.present ? data.subcategory.value : this.subcategory,
      description:
          data.description.present ? data.description.value : this.description,
      amount: data.amount.present ? data.amount.value : this.amount,
      currency: data.currency.present ? data.currency.value : this.currency,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      isBillable:
          data.isBillable.present ? data.isBillable.value : this.isBillable,
      isBilled: data.isBilled.present ? data.isBilled.value : this.isBilled,
      receiptFilePath: data.receiptFilePath.present
          ? data.receiptFilePath.value
          : this.receiptFilePath,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      isTaxDeductible: data.isTaxDeductible.present
          ? data.isTaxDeductible.value
          : this.isTaxDeductible,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('id: $id, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('category: $category, ')
          ..write('subcategory: $subcategory, ')
          ..write('description: $description, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('clientId: $clientId, ')
          ..write('isBillable: $isBillable, ')
          ..write('isBilled: $isBilled, ')
          ..write('receiptFilePath: $receiptFilePath, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('isTaxDeductible: $isTaxDeductible, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      expenseDate,
      category,
      subcategory,
      description,
      amount,
      currency,
      clientId,
      isBillable,
      isBilled,
      receiptFilePath,
      paymentMethod,
      isTaxDeductible,
      notes,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.id == this.id &&
          other.expenseDate == this.expenseDate &&
          other.category == this.category &&
          other.subcategory == this.subcategory &&
          other.description == this.description &&
          other.amount == this.amount &&
          other.currency == this.currency &&
          other.clientId == this.clientId &&
          other.isBillable == this.isBillable &&
          other.isBilled == this.isBilled &&
          other.receiptFilePath == this.receiptFilePath &&
          other.paymentMethod == this.paymentMethod &&
          other.isTaxDeductible == this.isTaxDeductible &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<int> id;
  final Value<DateTime> expenseDate;
  final Value<String> category;
  final Value<String?> subcategory;
  final Value<String> description;
  final Value<double> amount;
  final Value<String> currency;
  final Value<int?> clientId;
  final Value<bool> isBillable;
  final Value<bool> isBilled;
  final Value<String?> receiptFilePath;
  final Value<String> paymentMethod;
  final Value<bool> isTaxDeductible;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.expenseDate = const Value.absent(),
    this.category = const Value.absent(),
    this.subcategory = const Value.absent(),
    this.description = const Value.absent(),
    this.amount = const Value.absent(),
    this.currency = const Value.absent(),
    this.clientId = const Value.absent(),
    this.isBillable = const Value.absent(),
    this.isBilled = const Value.absent(),
    this.receiptFilePath = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.isTaxDeductible = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ExpensesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime expenseDate,
    required String category,
    this.subcategory = const Value.absent(),
    required String description,
    required double amount,
    this.currency = const Value.absent(),
    this.clientId = const Value.absent(),
    this.isBillable = const Value.absent(),
    this.isBilled = const Value.absent(),
    this.receiptFilePath = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.isTaxDeductible = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : expenseDate = Value(expenseDate),
        category = Value(category),
        description = Value(description),
        amount = Value(amount);
  static Insertable<Expense> custom({
    Expression<int>? id,
    Expression<DateTime>? expenseDate,
    Expression<String>? category,
    Expression<String>? subcategory,
    Expression<String>? description,
    Expression<double>? amount,
    Expression<String>? currency,
    Expression<int>? clientId,
    Expression<bool>? isBillable,
    Expression<bool>? isBilled,
    Expression<String>? receiptFilePath,
    Expression<String>? paymentMethod,
    Expression<bool>? isTaxDeductible,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expenseDate != null) 'expense_date': expenseDate,
      if (category != null) 'category': category,
      if (subcategory != null) 'subcategory': subcategory,
      if (description != null) 'description': description,
      if (amount != null) 'amount': amount,
      if (currency != null) 'currency': currency,
      if (clientId != null) 'client_id': clientId,
      if (isBillable != null) 'is_billable': isBillable,
      if (isBilled != null) 'is_billed': isBilled,
      if (receiptFilePath != null) 'receipt_file_path': receiptFilePath,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (isTaxDeductible != null) 'is_tax_deductible': isTaxDeductible,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ExpensesCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? expenseDate,
      Value<String>? category,
      Value<String?>? subcategory,
      Value<String>? description,
      Value<double>? amount,
      Value<String>? currency,
      Value<int?>? clientId,
      Value<bool>? isBillable,
      Value<bool>? isBilled,
      Value<String?>? receiptFilePath,
      Value<String>? paymentMethod,
      Value<bool>? isTaxDeductible,
      Value<String?>? notes,
      Value<DateTime>? createdAt}) {
    return ExpensesCompanion(
      id: id ?? this.id,
      expenseDate: expenseDate ?? this.expenseDate,
      category: category ?? this.category,
      subcategory: subcategory ?? this.subcategory,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      clientId: clientId ?? this.clientId,
      isBillable: isBillable ?? this.isBillable,
      isBilled: isBilled ?? this.isBilled,
      receiptFilePath: receiptFilePath ?? this.receiptFilePath,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isTaxDeductible: isTaxDeductible ?? this.isTaxDeductible,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (expenseDate.present) {
      map['expense_date'] = Variable<DateTime>(expenseDate.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (subcategory.present) {
      map['subcategory'] = Variable<String>(subcategory.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (isBillable.present) {
      map['is_billable'] = Variable<bool>(isBillable.value);
    }
    if (isBilled.present) {
      map['is_billed'] = Variable<bool>(isBilled.value);
    }
    if (receiptFilePath.present) {
      map['receipt_file_path'] = Variable<String>(receiptFilePath.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (isTaxDeductible.present) {
      map['is_tax_deductible'] = Variable<bool>(isTaxDeductible.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('category: $category, ')
          ..write('subcategory: $subcategory, ')
          ..write('description: $description, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('clientId: $clientId, ')
          ..write('isBillable: $isBillable, ')
          ..write('isBilled: $isBilled, ')
          ..write('receiptFilePath: $receiptFilePath, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('isTaxDeductible: $isTaxDeductible, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TaxRecordsTable extends TaxRecords
    with TableInfo<$TaxRecordsTable, TaxRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaxRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES clients (id) ON DELETE CASCADE'));
  static const VerificationMeta _taxYearMeta =
      const VerificationMeta('taxYear');
  @override
  late final GeneratedColumn<int> taxYear = GeneratedColumn<int>(
      'tax_year', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _taxTypeMeta =
      const VerificationMeta('taxType');
  @override
  late final GeneratedColumn<String> taxType = GeneratedColumn<String>(
      'tax_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('USD'));
  static const VerificationMeta _grossIncomeMeta =
      const VerificationMeta('grossIncome');
  @override
  late final GeneratedColumn<double> grossIncome = GeneratedColumn<double>(
      'gross_income', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _totalDeductionsMeta =
      const VerificationMeta('totalDeductions');
  @override
  late final GeneratedColumn<double> totalDeductions = GeneratedColumn<double>(
      'total_deductions', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _taxableIncomeMeta =
      const VerificationMeta('taxableIncome');
  @override
  late final GeneratedColumn<double> taxableIncome = GeneratedColumn<double>(
      'taxable_income', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _taxOwedMeta =
      const VerificationMeta('taxOwed');
  @override
  late final GeneratedColumn<double> taxOwed = GeneratedColumn<double>(
      'tax_owed', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _taxPaidMeta =
      const VerificationMeta('taxPaid');
  @override
  late final GeneratedColumn<double> taxPaid = GeneratedColumn<double>(
      'tax_paid', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _balanceDueMeta =
      const VerificationMeta('balanceDue');
  @override
  late final GeneratedColumn<double> balanceDue = GeneratedColumn<double>(
      'balance_due', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _filingStatusMeta =
      const VerificationMeta('filingStatus');
  @override
  late final GeneratedColumn<String> filingStatus = GeneratedColumn<String>(
      'filing_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('draft'));
  static const VerificationMeta _filingDateMeta =
      const VerificationMeta('filingDate');
  @override
  late final GeneratedColumn<DateTime> filingDate = GeneratedColumn<DateTime>(
      'filing_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _returnFilePathMeta =
      const VerificationMeta('returnFilePath');
  @override
  late final GeneratedColumn<String> returnFilePath = GeneratedColumn<String>(
      'return_file_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clientId,
        taxYear,
        taxType,
        amount,
        currency,
        grossIncome,
        totalDeductions,
        taxableIncome,
        taxOwed,
        taxPaid,
        balanceDue,
        filingStatus,
        filingDate,
        returnFilePath,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tax_records';
  @override
  VerificationContext validateIntegrity(Insertable<TaxRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('tax_year')) {
      context.handle(_taxYearMeta,
          taxYear.isAcceptableOrUnknown(data['tax_year']!, _taxYearMeta));
    } else if (isInserting) {
      context.missing(_taxYearMeta);
    }
    if (data.containsKey('tax_type')) {
      context.handle(_taxTypeMeta,
          taxType.isAcceptableOrUnknown(data['tax_type']!, _taxTypeMeta));
    } else if (isInserting) {
      context.missing(_taxTypeMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('gross_income')) {
      context.handle(
          _grossIncomeMeta,
          grossIncome.isAcceptableOrUnknown(
              data['gross_income']!, _grossIncomeMeta));
    }
    if (data.containsKey('total_deductions')) {
      context.handle(
          _totalDeductionsMeta,
          totalDeductions.isAcceptableOrUnknown(
              data['total_deductions']!, _totalDeductionsMeta));
    }
    if (data.containsKey('taxable_income')) {
      context.handle(
          _taxableIncomeMeta,
          taxableIncome.isAcceptableOrUnknown(
              data['taxable_income']!, _taxableIncomeMeta));
    }
    if (data.containsKey('tax_owed')) {
      context.handle(_taxOwedMeta,
          taxOwed.isAcceptableOrUnknown(data['tax_owed']!, _taxOwedMeta));
    }
    if (data.containsKey('tax_paid')) {
      context.handle(_taxPaidMeta,
          taxPaid.isAcceptableOrUnknown(data['tax_paid']!, _taxPaidMeta));
    }
    if (data.containsKey('balance_due')) {
      context.handle(
          _balanceDueMeta,
          balanceDue.isAcceptableOrUnknown(
              data['balance_due']!, _balanceDueMeta));
    }
    if (data.containsKey('filing_status')) {
      context.handle(
          _filingStatusMeta,
          filingStatus.isAcceptableOrUnknown(
              data['filing_status']!, _filingStatusMeta));
    }
    if (data.containsKey('filing_date')) {
      context.handle(
          _filingDateMeta,
          filingDate.isAcceptableOrUnknown(
              data['filing_date']!, _filingDateMeta));
    }
    if (data.containsKey('return_file_path')) {
      context.handle(
          _returnFilePathMeta,
          returnFilePath.isAcceptableOrUnknown(
              data['return_file_path']!, _returnFilePathMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {clientId, taxYear, taxType},
      ];
  @override
  TaxRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaxRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
      taxYear: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tax_year'])!,
      taxType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tax_type'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      grossIncome: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}gross_income'])!,
      totalDeductions: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}total_deductions'])!,
      taxableIncome: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}taxable_income'])!,
      taxOwed: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tax_owed'])!,
      taxPaid: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tax_paid'])!,
      balanceDue: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}balance_due'])!,
      filingStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}filing_status'])!,
      filingDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}filing_date']),
      returnFilePath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}return_file_path']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $TaxRecordsTable createAlias(String alias) {
    return $TaxRecordsTable(attachedDatabase, alias);
  }
}

class TaxRecord extends DataClass implements Insertable<TaxRecord> {
  final int id;
  final int clientId;
  final int taxYear;
  final String taxType;
  final double amount;
  final String currency;
  final double grossIncome;
  final double totalDeductions;
  final double taxableIncome;
  final double taxOwed;
  final double taxPaid;
  final double balanceDue;
  final String filingStatus;
  final DateTime? filingDate;
  final String? returnFilePath;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TaxRecord(
      {required this.id,
      required this.clientId,
      required this.taxYear,
      required this.taxType,
      required this.amount,
      required this.currency,
      required this.grossIncome,
      required this.totalDeductions,
      required this.taxableIncome,
      required this.taxOwed,
      required this.taxPaid,
      required this.balanceDue,
      required this.filingStatus,
      this.filingDate,
      this.returnFilePath,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<int>(clientId);
    map['tax_year'] = Variable<int>(taxYear);
    map['tax_type'] = Variable<String>(taxType);
    map['amount'] = Variable<double>(amount);
    map['currency'] = Variable<String>(currency);
    map['gross_income'] = Variable<double>(grossIncome);
    map['total_deductions'] = Variable<double>(totalDeductions);
    map['taxable_income'] = Variable<double>(taxableIncome);
    map['tax_owed'] = Variable<double>(taxOwed);
    map['tax_paid'] = Variable<double>(taxPaid);
    map['balance_due'] = Variable<double>(balanceDue);
    map['filing_status'] = Variable<String>(filingStatus);
    if (!nullToAbsent || filingDate != null) {
      map['filing_date'] = Variable<DateTime>(filingDate);
    }
    if (!nullToAbsent || returnFilePath != null) {
      map['return_file_path'] = Variable<String>(returnFilePath);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TaxRecordsCompanion toCompanion(bool nullToAbsent) {
    return TaxRecordsCompanion(
      id: Value(id),
      clientId: Value(clientId),
      taxYear: Value(taxYear),
      taxType: Value(taxType),
      amount: Value(amount),
      currency: Value(currency),
      grossIncome: Value(grossIncome),
      totalDeductions: Value(totalDeductions),
      taxableIncome: Value(taxableIncome),
      taxOwed: Value(taxOwed),
      taxPaid: Value(taxPaid),
      balanceDue: Value(balanceDue),
      filingStatus: Value(filingStatus),
      filingDate: filingDate == null && nullToAbsent
          ? const Value.absent()
          : Value(filingDate),
      returnFilePath: returnFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(returnFilePath),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TaxRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaxRecord(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<int>(json['clientId']),
      taxYear: serializer.fromJson<int>(json['taxYear']),
      taxType: serializer.fromJson<String>(json['taxType']),
      amount: serializer.fromJson<double>(json['amount']),
      currency: serializer.fromJson<String>(json['currency']),
      grossIncome: serializer.fromJson<double>(json['grossIncome']),
      totalDeductions: serializer.fromJson<double>(json['totalDeductions']),
      taxableIncome: serializer.fromJson<double>(json['taxableIncome']),
      taxOwed: serializer.fromJson<double>(json['taxOwed']),
      taxPaid: serializer.fromJson<double>(json['taxPaid']),
      balanceDue: serializer.fromJson<double>(json['balanceDue']),
      filingStatus: serializer.fromJson<String>(json['filingStatus']),
      filingDate: serializer.fromJson<DateTime?>(json['filingDate']),
      returnFilePath: serializer.fromJson<String?>(json['returnFilePath']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<int>(clientId),
      'taxYear': serializer.toJson<int>(taxYear),
      'taxType': serializer.toJson<String>(taxType),
      'amount': serializer.toJson<double>(amount),
      'currency': serializer.toJson<String>(currency),
      'grossIncome': serializer.toJson<double>(grossIncome),
      'totalDeductions': serializer.toJson<double>(totalDeductions),
      'taxableIncome': serializer.toJson<double>(taxableIncome),
      'taxOwed': serializer.toJson<double>(taxOwed),
      'taxPaid': serializer.toJson<double>(taxPaid),
      'balanceDue': serializer.toJson<double>(balanceDue),
      'filingStatus': serializer.toJson<String>(filingStatus),
      'filingDate': serializer.toJson<DateTime?>(filingDate),
      'returnFilePath': serializer.toJson<String?>(returnFilePath),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TaxRecord copyWith(
          {int? id,
          int? clientId,
          int? taxYear,
          String? taxType,
          double? amount,
          String? currency,
          double? grossIncome,
          double? totalDeductions,
          double? taxableIncome,
          double? taxOwed,
          double? taxPaid,
          double? balanceDue,
          String? filingStatus,
          Value<DateTime?> filingDate = const Value.absent(),
          Value<String?> returnFilePath = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      TaxRecord(
        id: id ?? this.id,
        clientId: clientId ?? this.clientId,
        taxYear: taxYear ?? this.taxYear,
        taxType: taxType ?? this.taxType,
        amount: amount ?? this.amount,
        currency: currency ?? this.currency,
        grossIncome: grossIncome ?? this.grossIncome,
        totalDeductions: totalDeductions ?? this.totalDeductions,
        taxableIncome: taxableIncome ?? this.taxableIncome,
        taxOwed: taxOwed ?? this.taxOwed,
        taxPaid: taxPaid ?? this.taxPaid,
        balanceDue: balanceDue ?? this.balanceDue,
        filingStatus: filingStatus ?? this.filingStatus,
        filingDate: filingDate.present ? filingDate.value : this.filingDate,
        returnFilePath:
            returnFilePath.present ? returnFilePath.value : this.returnFilePath,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  TaxRecord copyWithCompanion(TaxRecordsCompanion data) {
    return TaxRecord(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      taxYear: data.taxYear.present ? data.taxYear.value : this.taxYear,
      taxType: data.taxType.present ? data.taxType.value : this.taxType,
      amount: data.amount.present ? data.amount.value : this.amount,
      currency: data.currency.present ? data.currency.value : this.currency,
      grossIncome:
          data.grossIncome.present ? data.grossIncome.value : this.grossIncome,
      totalDeductions: data.totalDeductions.present
          ? data.totalDeductions.value
          : this.totalDeductions,
      taxableIncome: data.taxableIncome.present
          ? data.taxableIncome.value
          : this.taxableIncome,
      taxOwed: data.taxOwed.present ? data.taxOwed.value : this.taxOwed,
      taxPaid: data.taxPaid.present ? data.taxPaid.value : this.taxPaid,
      balanceDue:
          data.balanceDue.present ? data.balanceDue.value : this.balanceDue,
      filingStatus: data.filingStatus.present
          ? data.filingStatus.value
          : this.filingStatus,
      filingDate:
          data.filingDate.present ? data.filingDate.value : this.filingDate,
      returnFilePath: data.returnFilePath.present
          ? data.returnFilePath.value
          : this.returnFilePath,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaxRecord(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('taxYear: $taxYear, ')
          ..write('taxType: $taxType, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('grossIncome: $grossIncome, ')
          ..write('totalDeductions: $totalDeductions, ')
          ..write('taxableIncome: $taxableIncome, ')
          ..write('taxOwed: $taxOwed, ')
          ..write('taxPaid: $taxPaid, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('filingStatus: $filingStatus, ')
          ..write('filingDate: $filingDate, ')
          ..write('returnFilePath: $returnFilePath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      clientId,
      taxYear,
      taxType,
      amount,
      currency,
      grossIncome,
      totalDeductions,
      taxableIncome,
      taxOwed,
      taxPaid,
      balanceDue,
      filingStatus,
      filingDate,
      returnFilePath,
      notes,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaxRecord &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.taxYear == this.taxYear &&
          other.taxType == this.taxType &&
          other.amount == this.amount &&
          other.currency == this.currency &&
          other.grossIncome == this.grossIncome &&
          other.totalDeductions == this.totalDeductions &&
          other.taxableIncome == this.taxableIncome &&
          other.taxOwed == this.taxOwed &&
          other.taxPaid == this.taxPaid &&
          other.balanceDue == this.balanceDue &&
          other.filingStatus == this.filingStatus &&
          other.filingDate == this.filingDate &&
          other.returnFilePath == this.returnFilePath &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TaxRecordsCompanion extends UpdateCompanion<TaxRecord> {
  final Value<int> id;
  final Value<int> clientId;
  final Value<int> taxYear;
  final Value<String> taxType;
  final Value<double> amount;
  final Value<String> currency;
  final Value<double> grossIncome;
  final Value<double> totalDeductions;
  final Value<double> taxableIncome;
  final Value<double> taxOwed;
  final Value<double> taxPaid;
  final Value<double> balanceDue;
  final Value<String> filingStatus;
  final Value<DateTime?> filingDate;
  final Value<String?> returnFilePath;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TaxRecordsCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.taxYear = const Value.absent(),
    this.taxType = const Value.absent(),
    this.amount = const Value.absent(),
    this.currency = const Value.absent(),
    this.grossIncome = const Value.absent(),
    this.totalDeductions = const Value.absent(),
    this.taxableIncome = const Value.absent(),
    this.taxOwed = const Value.absent(),
    this.taxPaid = const Value.absent(),
    this.balanceDue = const Value.absent(),
    this.filingStatus = const Value.absent(),
    this.filingDate = const Value.absent(),
    this.returnFilePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TaxRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int clientId,
    required int taxYear,
    required String taxType,
    this.amount = const Value.absent(),
    this.currency = const Value.absent(),
    this.grossIncome = const Value.absent(),
    this.totalDeductions = const Value.absent(),
    this.taxableIncome = const Value.absent(),
    this.taxOwed = const Value.absent(),
    this.taxPaid = const Value.absent(),
    this.balanceDue = const Value.absent(),
    this.filingStatus = const Value.absent(),
    this.filingDate = const Value.absent(),
    this.returnFilePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : clientId = Value(clientId),
        taxYear = Value(taxYear),
        taxType = Value(taxType);
  static Insertable<TaxRecord> custom({
    Expression<int>? id,
    Expression<int>? clientId,
    Expression<int>? taxYear,
    Expression<String>? taxType,
    Expression<double>? amount,
    Expression<String>? currency,
    Expression<double>? grossIncome,
    Expression<double>? totalDeductions,
    Expression<double>? taxableIncome,
    Expression<double>? taxOwed,
    Expression<double>? taxPaid,
    Expression<double>? balanceDue,
    Expression<String>? filingStatus,
    Expression<DateTime>? filingDate,
    Expression<String>? returnFilePath,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (taxYear != null) 'tax_year': taxYear,
      if (taxType != null) 'tax_type': taxType,
      if (amount != null) 'amount': amount,
      if (currency != null) 'currency': currency,
      if (grossIncome != null) 'gross_income': grossIncome,
      if (totalDeductions != null) 'total_deductions': totalDeductions,
      if (taxableIncome != null) 'taxable_income': taxableIncome,
      if (taxOwed != null) 'tax_owed': taxOwed,
      if (taxPaid != null) 'tax_paid': taxPaid,
      if (balanceDue != null) 'balance_due': balanceDue,
      if (filingStatus != null) 'filing_status': filingStatus,
      if (filingDate != null) 'filing_date': filingDate,
      if (returnFilePath != null) 'return_file_path': returnFilePath,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TaxRecordsCompanion copyWith(
      {Value<int>? id,
      Value<int>? clientId,
      Value<int>? taxYear,
      Value<String>? taxType,
      Value<double>? amount,
      Value<String>? currency,
      Value<double>? grossIncome,
      Value<double>? totalDeductions,
      Value<double>? taxableIncome,
      Value<double>? taxOwed,
      Value<double>? taxPaid,
      Value<double>? balanceDue,
      Value<String>? filingStatus,
      Value<DateTime?>? filingDate,
      Value<String?>? returnFilePath,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return TaxRecordsCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      taxYear: taxYear ?? this.taxYear,
      taxType: taxType ?? this.taxType,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      grossIncome: grossIncome ?? this.grossIncome,
      totalDeductions: totalDeductions ?? this.totalDeductions,
      taxableIncome: taxableIncome ?? this.taxableIncome,
      taxOwed: taxOwed ?? this.taxOwed,
      taxPaid: taxPaid ?? this.taxPaid,
      balanceDue: balanceDue ?? this.balanceDue,
      filingStatus: filingStatus ?? this.filingStatus,
      filingDate: filingDate ?? this.filingDate,
      returnFilePath: returnFilePath ?? this.returnFilePath,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (taxYear.present) {
      map['tax_year'] = Variable<int>(taxYear.value);
    }
    if (taxType.present) {
      map['tax_type'] = Variable<String>(taxType.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (grossIncome.present) {
      map['gross_income'] = Variable<double>(grossIncome.value);
    }
    if (totalDeductions.present) {
      map['total_deductions'] = Variable<double>(totalDeductions.value);
    }
    if (taxableIncome.present) {
      map['taxable_income'] = Variable<double>(taxableIncome.value);
    }
    if (taxOwed.present) {
      map['tax_owed'] = Variable<double>(taxOwed.value);
    }
    if (taxPaid.present) {
      map['tax_paid'] = Variable<double>(taxPaid.value);
    }
    if (balanceDue.present) {
      map['balance_due'] = Variable<double>(balanceDue.value);
    }
    if (filingStatus.present) {
      map['filing_status'] = Variable<String>(filingStatus.value);
    }
    if (filingDate.present) {
      map['filing_date'] = Variable<DateTime>(filingDate.value);
    }
    if (returnFilePath.present) {
      map['return_file_path'] = Variable<String>(returnFilePath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaxRecordsCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('taxYear: $taxYear, ')
          ..write('taxType: $taxType, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('grossIncome: $grossIncome, ')
          ..write('totalDeductions: $totalDeductions, ')
          ..write('taxableIncome: $taxableIncome, ')
          ..write('taxOwed: $taxOwed, ')
          ..write('taxPaid: $taxPaid, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('filingStatus: $filingStatus, ')
          ..write('filingDate: $filingDate, ')
          ..write('returnFilePath: $returnFilePath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TaxBracketsTable extends TaxBrackets
    with TableInfo<$TaxBracketsTable, TaxBracket> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaxBracketsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _thresholdMeta =
      const VerificationMeta('threshold');
  @override
  late final GeneratedColumn<double> threshold = GeneratedColumn<double>(
      'threshold', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
      'rate', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, threshold, rate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tax_brackets';
  @override
  VerificationContext validateIntegrity(Insertable<TaxBracket> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('threshold')) {
      context.handle(_thresholdMeta,
          threshold.isAcceptableOrUnknown(data['threshold']!, _thresholdMeta));
    } else if (isInserting) {
      context.missing(_thresholdMeta);
    }
    if (data.containsKey('rate')) {
      context.handle(
          _rateMeta, rate.isAcceptableOrUnknown(data['rate']!, _rateMeta));
    } else if (isInserting) {
      context.missing(_rateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaxBracket map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaxBracket(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      threshold: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}threshold'])!,
      rate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rate'])!,
    );
  }

  @override
  $TaxBracketsTable createAlias(String alias) {
    return $TaxBracketsTable(attachedDatabase, alias);
  }
}

class TaxBracket extends DataClass implements Insertable<TaxBracket> {
  final int id;
  final double threshold;
  final double rate;
  const TaxBracket(
      {required this.id, required this.threshold, required this.rate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['threshold'] = Variable<double>(threshold);
    map['rate'] = Variable<double>(rate);
    return map;
  }

  TaxBracketsCompanion toCompanion(bool nullToAbsent) {
    return TaxBracketsCompanion(
      id: Value(id),
      threshold: Value(threshold),
      rate: Value(rate),
    );
  }

  factory TaxBracket.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaxBracket(
      id: serializer.fromJson<int>(json['id']),
      threshold: serializer.fromJson<double>(json['threshold']),
      rate: serializer.fromJson<double>(json['rate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'threshold': serializer.toJson<double>(threshold),
      'rate': serializer.toJson<double>(rate),
    };
  }

  TaxBracket copyWith({int? id, double? threshold, double? rate}) => TaxBracket(
        id: id ?? this.id,
        threshold: threshold ?? this.threshold,
        rate: rate ?? this.rate,
      );
  TaxBracket copyWithCompanion(TaxBracketsCompanion data) {
    return TaxBracket(
      id: data.id.present ? data.id.value : this.id,
      threshold: data.threshold.present ? data.threshold.value : this.threshold,
      rate: data.rate.present ? data.rate.value : this.rate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaxBracket(')
          ..write('id: $id, ')
          ..write('threshold: $threshold, ')
          ..write('rate: $rate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, threshold, rate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaxBracket &&
          other.id == this.id &&
          other.threshold == this.threshold &&
          other.rate == this.rate);
}

class TaxBracketsCompanion extends UpdateCompanion<TaxBracket> {
  final Value<int> id;
  final Value<double> threshold;
  final Value<double> rate;
  const TaxBracketsCompanion({
    this.id = const Value.absent(),
    this.threshold = const Value.absent(),
    this.rate = const Value.absent(),
  });
  TaxBracketsCompanion.insert({
    this.id = const Value.absent(),
    required double threshold,
    required double rate,
  })  : threshold = Value(threshold),
        rate = Value(rate);
  static Insertable<TaxBracket> custom({
    Expression<int>? id,
    Expression<double>? threshold,
    Expression<double>? rate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (threshold != null) 'threshold': threshold,
      if (rate != null) 'rate': rate,
    });
  }

  TaxBracketsCompanion copyWith(
      {Value<int>? id, Value<double>? threshold, Value<double>? rate}) {
    return TaxBracketsCompanion(
      id: id ?? this.id,
      threshold: threshold ?? this.threshold,
      rate: rate ?? this.rate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (threshold.present) {
      map['threshold'] = Variable<double>(threshold.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaxBracketsCompanion(')
          ..write('id: $id, ')
          ..write('threshold: $threshold, ')
          ..write('rate: $rate')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(Insertable<Setting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory Setting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) => Setting(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClientsTable clients = $ClientsTable(this);
  late final $ClientDocumentsTable clientDocuments =
      $ClientDocumentsTable(this);
  late final $InvoicesTable invoices = $InvoicesTable(this);
  late final $InvoiceItemsTable invoiceItems = $InvoiceItemsTable(this);
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $TaxRecordsTable taxRecords = $TaxRecordsTable(this);
  late final $TaxBracketsTable taxBrackets = $TaxBracketsTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final ClientsDao clientsDao = ClientsDao(this as AppDatabase);
  late final ClientDocumentsDao clientDocumentsDao =
      ClientDocumentsDao(this as AppDatabase);
  late final InvoicesDao invoicesDao = InvoicesDao(this as AppDatabase);
  late final ExpensesDao expensesDao = ExpensesDao(this as AppDatabase);
  late final TaxDao taxDao = TaxDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        clients,
        clientDocuments,
        invoices,
        invoiceItems,
        expenses,
        taxRecords,
        taxBrackets,
        settings
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('clients',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('client_documents', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('invoices',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('invoice_items', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('clients',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('expenses', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('clients',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('tax_records', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$ClientsTableCreateCompanionBuilder = ClientsCompanion Function({
  Value<int> id,
  required String fullName,
  required String clientType,
  required String personalId,
  required String taxId,
  required String phones,
  Value<String?> email,
  Value<String?> address,
  Value<String?> industry,
  Value<int> fiscalYearStart,
  Value<bool> vatRegistered,
  Value<String?> vatNumber,
  Value<DateTime?> clientSince,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$ClientsTableUpdateCompanionBuilder = ClientsCompanion Function({
  Value<int> id,
  Value<String> fullName,
  Value<String> clientType,
  Value<String> personalId,
  Value<String> taxId,
  Value<String> phones,
  Value<String?> email,
  Value<String?> address,
  Value<String?> industry,
  Value<int> fiscalYearStart,
  Value<bool> vatRegistered,
  Value<String?> vatNumber,
  Value<DateTime?> clientSince,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$ClientsTableReferences
    extends BaseReferences<_$AppDatabase, $ClientsTable, Client> {
  $$ClientsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ClientDocumentsTable, List<ClientDocument>>
      _clientDocumentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.clientDocuments,
              aliasName: $_aliasNameGenerator(
                  db.clients.id, db.clientDocuments.clientId));

  $$ClientDocumentsTableProcessedTableManager get clientDocumentsRefs {
    final manager =
        $$ClientDocumentsTableTableManager($_db, $_db.clientDocuments)
            .filter((f) => f.clientId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_clientDocumentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InvoicesTable, List<Invoice>> _invoicesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.invoices,
          aliasName: $_aliasNameGenerator(db.clients.id, db.invoices.clientId));

  $$InvoicesTableProcessedTableManager get invoicesRefs {
    final manager = $$InvoicesTableTableManager($_db, $_db.invoices)
        .filter((f) => f.clientId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_invoicesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.expenses,
          aliasName: $_aliasNameGenerator(db.clients.id, db.expenses.clientId));

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager($_db, $_db.expenses)
        .filter((f) => f.clientId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TaxRecordsTable, List<TaxRecord>>
      _taxRecordsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.taxRecords,
              aliasName:
                  $_aliasNameGenerator(db.clients.id, db.taxRecords.clientId));

  $$TaxRecordsTableProcessedTableManager get taxRecordsRefs {
    final manager = $$TaxRecordsTableTableManager($_db, $_db.taxRecords)
        .filter((f) => f.clientId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_taxRecordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ClientsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientType => $composableBuilder(
      column: $table.clientType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get personalId => $composableBuilder(
      column: $table.personalId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get taxId => $composableBuilder(
      column: $table.taxId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phones => $composableBuilder(
      column: $table.phones, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get industry => $composableBuilder(
      column: $table.industry, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fiscalYearStart => $composableBuilder(
      column: $table.fiscalYearStart,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get vatRegistered => $composableBuilder(
      column: $table.vatRegistered, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get vatNumber => $composableBuilder(
      column: $table.vatNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get clientSince => $composableBuilder(
      column: $table.clientSince, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> clientDocumentsRefs(
      Expression<bool> Function($$ClientDocumentsTableFilterComposer f) f) {
    final $$ClientDocumentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.clientDocuments,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientDocumentsTableFilterComposer(
              $db: $db,
              $table: $db.clientDocuments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> invoicesRefs(
      Expression<bool> Function($$InvoicesTableFilterComposer f) f) {
    final $$InvoicesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.invoices,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoicesTableFilterComposer(
              $db: $db,
              $table: $db.invoices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> expensesRefs(
      Expression<bool> Function($$ExpensesTableFilterComposer f) f) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> taxRecordsRefs(
      Expression<bool> Function($$TaxRecordsTableFilterComposer f) f) {
    final $$TaxRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taxRecords,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaxRecordsTableFilterComposer(
              $db: $db,
              $table: $db.taxRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ClientsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientType => $composableBuilder(
      column: $table.clientType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get personalId => $composableBuilder(
      column: $table.personalId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get taxId => $composableBuilder(
      column: $table.taxId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phones => $composableBuilder(
      column: $table.phones, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get industry => $composableBuilder(
      column: $table.industry, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fiscalYearStart => $composableBuilder(
      column: $table.fiscalYearStart,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get vatRegistered => $composableBuilder(
      column: $table.vatRegistered,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get vatNumber => $composableBuilder(
      column: $table.vatNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get clientSince => $composableBuilder(
      column: $table.clientSince, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$ClientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get clientType => $composableBuilder(
      column: $table.clientType, builder: (column) => column);

  GeneratedColumn<String> get personalId => $composableBuilder(
      column: $table.personalId, builder: (column) => column);

  GeneratedColumn<String> get taxId =>
      $composableBuilder(column: $table.taxId, builder: (column) => column);

  GeneratedColumn<String> get phones =>
      $composableBuilder(column: $table.phones, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get industry =>
      $composableBuilder(column: $table.industry, builder: (column) => column);

  GeneratedColumn<int> get fiscalYearStart => $composableBuilder(
      column: $table.fiscalYearStart, builder: (column) => column);

  GeneratedColumn<bool> get vatRegistered => $composableBuilder(
      column: $table.vatRegistered, builder: (column) => column);

  GeneratedColumn<String> get vatNumber =>
      $composableBuilder(column: $table.vatNumber, builder: (column) => column);

  GeneratedColumn<DateTime> get clientSince => $composableBuilder(
      column: $table.clientSince, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> clientDocumentsRefs<T extends Object>(
      Expression<T> Function($$ClientDocumentsTableAnnotationComposer a) f) {
    final $$ClientDocumentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.clientDocuments,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientDocumentsTableAnnotationComposer(
              $db: $db,
              $table: $db.clientDocuments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> invoicesRefs<T extends Object>(
      Expression<T> Function($$InvoicesTableAnnotationComposer a) f) {
    final $$InvoicesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.invoices,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoicesTableAnnotationComposer(
              $db: $db,
              $table: $db.invoices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> expensesRefs<T extends Object>(
      Expression<T> Function($$ExpensesTableAnnotationComposer a) f) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> taxRecordsRefs<T extends Object>(
      Expression<T> Function($$TaxRecordsTableAnnotationComposer a) f) {
    final $$TaxRecordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taxRecords,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaxRecordsTableAnnotationComposer(
              $db: $db,
              $table: $db.taxRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ClientsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClientsTable,
    Client,
    $$ClientsTableFilterComposer,
    $$ClientsTableOrderingComposer,
    $$ClientsTableAnnotationComposer,
    $$ClientsTableCreateCompanionBuilder,
    $$ClientsTableUpdateCompanionBuilder,
    (Client, $$ClientsTableReferences),
    Client,
    PrefetchHooks Function(
        {bool clientDocumentsRefs,
        bool invoicesRefs,
        bool expensesRefs,
        bool taxRecordsRefs})> {
  $$ClientsTableTableManager(_$AppDatabase db, $ClientsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> fullName = const Value.absent(),
            Value<String> clientType = const Value.absent(),
            Value<String> personalId = const Value.absent(),
            Value<String> taxId = const Value.absent(),
            Value<String> phones = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> industry = const Value.absent(),
            Value<int> fiscalYearStart = const Value.absent(),
            Value<bool> vatRegistered = const Value.absent(),
            Value<String?> vatNumber = const Value.absent(),
            Value<DateTime?> clientSince = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              ClientsCompanion(
            id: id,
            fullName: fullName,
            clientType: clientType,
            personalId: personalId,
            taxId: taxId,
            phones: phones,
            email: email,
            address: address,
            industry: industry,
            fiscalYearStart: fiscalYearStart,
            vatRegistered: vatRegistered,
            vatNumber: vatNumber,
            clientSince: clientSince,
            status: status,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String fullName,
            required String clientType,
            required String personalId,
            required String taxId,
            required String phones,
            Value<String?> email = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> industry = const Value.absent(),
            Value<int> fiscalYearStart = const Value.absent(),
            Value<bool> vatRegistered = const Value.absent(),
            Value<String?> vatNumber = const Value.absent(),
            Value<DateTime?> clientSince = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              ClientsCompanion.insert(
            id: id,
            fullName: fullName,
            clientType: clientType,
            personalId: personalId,
            taxId: taxId,
            phones: phones,
            email: email,
            address: address,
            industry: industry,
            fiscalYearStart: fiscalYearStart,
            vatRegistered: vatRegistered,
            vatNumber: vatNumber,
            clientSince: clientSince,
            status: status,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$ClientsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {clientDocumentsRefs = false,
              invoicesRefs = false,
              expensesRefs = false,
              taxRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (clientDocumentsRefs) db.clientDocuments,
                if (invoicesRefs) db.invoices,
                if (expensesRefs) db.expenses,
                if (taxRecordsRefs) db.taxRecords
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (clientDocumentsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$ClientsTableReferences
                            ._clientDocumentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableReferences(db, table, p0)
                                .clientDocumentsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items),
                  if (invoicesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$ClientsTableReferences._invoicesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableReferences(db, table, p0)
                                .invoicesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items),
                  if (expensesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$ClientsTableReferences._expensesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableReferences(db, table, p0)
                                .expensesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items),
                  if (taxRecordsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$ClientsTableReferences._taxRecordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableReferences(db, table, p0)
                                .taxRecordsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ClientsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ClientsTable,
    Client,
    $$ClientsTableFilterComposer,
    $$ClientsTableOrderingComposer,
    $$ClientsTableAnnotationComposer,
    $$ClientsTableCreateCompanionBuilder,
    $$ClientsTableUpdateCompanionBuilder,
    (Client, $$ClientsTableReferences),
    Client,
    PrefetchHooks Function(
        {bool clientDocumentsRefs,
        bool invoicesRefs,
        bool expensesRefs,
        bool taxRecordsRefs})>;
typedef $$ClientDocumentsTableCreateCompanionBuilder = ClientDocumentsCompanion
    Function({
  Value<int> id,
  required int clientId,
  required String category,
  required String displayName,
  required String originalFilename,
  required String filePath,
  required int fileSizeBytes,
  Value<String?> notes,
  Value<DateTime> uploadedAt,
});
typedef $$ClientDocumentsTableUpdateCompanionBuilder = ClientDocumentsCompanion
    Function({
  Value<int> id,
  Value<int> clientId,
  Value<String> category,
  Value<String> displayName,
  Value<String> originalFilename,
  Value<String> filePath,
  Value<int> fileSizeBytes,
  Value<String?> notes,
  Value<DateTime> uploadedAt,
});

final class $$ClientDocumentsTableReferences extends BaseReferences<
    _$AppDatabase, $ClientDocumentsTable, ClientDocument> {
  $$ClientDocumentsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ClientsTable _clientIdTable(_$AppDatabase db) =>
      db.clients.createAlias(
          $_aliasNameGenerator(db.clientDocuments.clientId, db.clients.id));

  $$ClientsTableProcessedTableManager? get clientId {
    if ($_item.clientId == null) return null;
    final manager = $$ClientsTableTableManager($_db, $_db.clients)
        .filter((f) => f.id($_item.clientId!));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ClientDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientDocumentsTable> {
  $$ClientDocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get originalFilename => $composableBuilder(
      column: $table.originalFilename,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
      column: $table.fileSizeBytes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => ColumnFilters(column));

  $$ClientsTableFilterComposer get clientId {
    final $$ClientsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableFilterComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClientDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientDocumentsTable> {
  $$ClientDocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get originalFilename => $composableBuilder(
      column: $table.originalFilename,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
      column: $table.fileSizeBytes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => ColumnOrderings(column));

  $$ClientsTableOrderingComposer get clientId {
    final $$ClientsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableOrderingComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClientDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientDocumentsTable> {
  $$ClientDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get originalFilename => $composableBuilder(
      column: $table.originalFilename, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
      column: $table.fileSizeBytes, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => column);

  $$ClientsTableAnnotationComposer get clientId {
    final $$ClientsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableAnnotationComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClientDocumentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClientDocumentsTable,
    ClientDocument,
    $$ClientDocumentsTableFilterComposer,
    $$ClientDocumentsTableOrderingComposer,
    $$ClientDocumentsTableAnnotationComposer,
    $$ClientDocumentsTableCreateCompanionBuilder,
    $$ClientDocumentsTableUpdateCompanionBuilder,
    (ClientDocument, $$ClientDocumentsTableReferences),
    ClientDocument,
    PrefetchHooks Function({bool clientId})> {
  $$ClientDocumentsTableTableManager(
      _$AppDatabase db, $ClientDocumentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> clientId = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<String> originalFilename = const Value.absent(),
            Value<String> filePath = const Value.absent(),
            Value<int> fileSizeBytes = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> uploadedAt = const Value.absent(),
          }) =>
              ClientDocumentsCompanion(
            id: id,
            clientId: clientId,
            category: category,
            displayName: displayName,
            originalFilename: originalFilename,
            filePath: filePath,
            fileSizeBytes: fileSizeBytes,
            notes: notes,
            uploadedAt: uploadedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int clientId,
            required String category,
            required String displayName,
            required String originalFilename,
            required String filePath,
            required int fileSizeBytes,
            Value<String?> notes = const Value.absent(),
            Value<DateTime> uploadedAt = const Value.absent(),
          }) =>
              ClientDocumentsCompanion.insert(
            id: id,
            clientId: clientId,
            category: category,
            displayName: displayName,
            originalFilename: originalFilename,
            filePath: filePath,
            fileSizeBytes: fileSizeBytes,
            notes: notes,
            uploadedAt: uploadedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ClientDocumentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({clientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable:
                        $$ClientDocumentsTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$ClientDocumentsTableReferences._clientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ClientDocumentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ClientDocumentsTable,
    ClientDocument,
    $$ClientDocumentsTableFilterComposer,
    $$ClientDocumentsTableOrderingComposer,
    $$ClientDocumentsTableAnnotationComposer,
    $$ClientDocumentsTableCreateCompanionBuilder,
    $$ClientDocumentsTableUpdateCompanionBuilder,
    (ClientDocument, $$ClientDocumentsTableReferences),
    ClientDocument,
    PrefetchHooks Function({bool clientId})>;
typedef $$InvoicesTableCreateCompanionBuilder = InvoicesCompanion Function({
  Value<int> id,
  required String invoiceNumber,
  required int clientId,
  required DateTime issueDate,
  required DateTime dueDate,
  Value<String> currency,
  Value<double> discountAmount,
  Value<bool> discountIsPercent,
  Value<double> subtotal,
  Value<double> totalVat,
  Value<double> total,
  Value<String> paymentStatus,
  Value<double> amountPaid,
  Value<DateTime?> paymentDate,
  Value<String?> notesInternal,
  Value<String?> notesClient,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$InvoicesTableUpdateCompanionBuilder = InvoicesCompanion Function({
  Value<int> id,
  Value<String> invoiceNumber,
  Value<int> clientId,
  Value<DateTime> issueDate,
  Value<DateTime> dueDate,
  Value<String> currency,
  Value<double> discountAmount,
  Value<bool> discountIsPercent,
  Value<double> subtotal,
  Value<double> totalVat,
  Value<double> total,
  Value<String> paymentStatus,
  Value<double> amountPaid,
  Value<DateTime?> paymentDate,
  Value<String?> notesInternal,
  Value<String?> notesClient,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$InvoicesTableReferences
    extends BaseReferences<_$AppDatabase, $InvoicesTable, Invoice> {
  $$InvoicesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientsTable _clientIdTable(_$AppDatabase db) => db.clients
      .createAlias($_aliasNameGenerator(db.invoices.clientId, db.clients.id));

  $$ClientsTableProcessedTableManager? get clientId {
    if ($_item.clientId == null) return null;
    final manager = $$ClientsTableTableManager($_db, $_db.clients)
        .filter((f) => f.id($_item.clientId!));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$InvoiceItemsTable, List<InvoiceItem>>
      _invoiceItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.invoiceItems,
          aliasName:
              $_aliasNameGenerator(db.invoices.id, db.invoiceItems.invoiceId));

  $$InvoiceItemsTableProcessedTableManager get invoiceItemsRefs {
    final manager = $$InvoiceItemsTableTableManager($_db, $_db.invoiceItems)
        .filter((f) => f.invoiceId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_invoiceItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$InvoicesTableFilterComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get invoiceNumber => $composableBuilder(
      column: $table.invoiceNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get issueDate => $composableBuilder(
      column: $table.issueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get discountAmount => $composableBuilder(
      column: $table.discountAmount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get discountIsPercent => $composableBuilder(
      column: $table.discountIsPercent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get subtotal => $composableBuilder(
      column: $table.subtotal, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalVat => $composableBuilder(
      column: $table.totalVat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get total => $composableBuilder(
      column: $table.total, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amountPaid => $composableBuilder(
      column: $table.amountPaid, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notesInternal => $composableBuilder(
      column: $table.notesInternal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notesClient => $composableBuilder(
      column: $table.notesClient, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$ClientsTableFilterComposer get clientId {
    final $$ClientsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableFilterComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> invoiceItemsRefs(
      Expression<bool> Function($$InvoiceItemsTableFilterComposer f) f) {
    final $$InvoiceItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.invoiceItems,
        getReferencedColumn: (t) => t.invoiceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoiceItemsTableFilterComposer(
              $db: $db,
              $table: $db.invoiceItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$InvoicesTableOrderingComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get invoiceNumber => $composableBuilder(
      column: $table.invoiceNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get issueDate => $composableBuilder(
      column: $table.issueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get discountAmount => $composableBuilder(
      column: $table.discountAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get discountIsPercent => $composableBuilder(
      column: $table.discountIsPercent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get subtotal => $composableBuilder(
      column: $table.subtotal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalVat => $composableBuilder(
      column: $table.totalVat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get total => $composableBuilder(
      column: $table.total, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amountPaid => $composableBuilder(
      column: $table.amountPaid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notesInternal => $composableBuilder(
      column: $table.notesInternal,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notesClient => $composableBuilder(
      column: $table.notesClient, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$ClientsTableOrderingComposer get clientId {
    final $$ClientsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableOrderingComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InvoicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get invoiceNumber => $composableBuilder(
      column: $table.invoiceNumber, builder: (column) => column);

  GeneratedColumn<DateTime> get issueDate =>
      $composableBuilder(column: $table.issueDate, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<double> get discountAmount => $composableBuilder(
      column: $table.discountAmount, builder: (column) => column);

  GeneratedColumn<bool> get discountIsPercent => $composableBuilder(
      column: $table.discountIsPercent, builder: (column) => column);

  GeneratedColumn<double> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<double> get totalVat =>
      $composableBuilder(column: $table.totalVat, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus, builder: (column) => column);

  GeneratedColumn<double> get amountPaid => $composableBuilder(
      column: $table.amountPaid, builder: (column) => column);

  GeneratedColumn<DateTime> get paymentDate => $composableBuilder(
      column: $table.paymentDate, builder: (column) => column);

  GeneratedColumn<String> get notesInternal => $composableBuilder(
      column: $table.notesInternal, builder: (column) => column);

  GeneratedColumn<String> get notesClient => $composableBuilder(
      column: $table.notesClient, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ClientsTableAnnotationComposer get clientId {
    final $$ClientsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableAnnotationComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> invoiceItemsRefs<T extends Object>(
      Expression<T> Function($$InvoiceItemsTableAnnotationComposer a) f) {
    final $$InvoiceItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.invoiceItems,
        getReferencedColumn: (t) => t.invoiceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoiceItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.invoiceItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$InvoicesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InvoicesTable,
    Invoice,
    $$InvoicesTableFilterComposer,
    $$InvoicesTableOrderingComposer,
    $$InvoicesTableAnnotationComposer,
    $$InvoicesTableCreateCompanionBuilder,
    $$InvoicesTableUpdateCompanionBuilder,
    (Invoice, $$InvoicesTableReferences),
    Invoice,
    PrefetchHooks Function({bool clientId, bool invoiceItemsRefs})> {
  $$InvoicesTableTableManager(_$AppDatabase db, $InvoicesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvoicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvoicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InvoicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> invoiceNumber = const Value.absent(),
            Value<int> clientId = const Value.absent(),
            Value<DateTime> issueDate = const Value.absent(),
            Value<DateTime> dueDate = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<double> discountAmount = const Value.absent(),
            Value<bool> discountIsPercent = const Value.absent(),
            Value<double> subtotal = const Value.absent(),
            Value<double> totalVat = const Value.absent(),
            Value<double> total = const Value.absent(),
            Value<String> paymentStatus = const Value.absent(),
            Value<double> amountPaid = const Value.absent(),
            Value<DateTime?> paymentDate = const Value.absent(),
            Value<String?> notesInternal = const Value.absent(),
            Value<String?> notesClient = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              InvoicesCompanion(
            id: id,
            invoiceNumber: invoiceNumber,
            clientId: clientId,
            issueDate: issueDate,
            dueDate: dueDate,
            currency: currency,
            discountAmount: discountAmount,
            discountIsPercent: discountIsPercent,
            subtotal: subtotal,
            totalVat: totalVat,
            total: total,
            paymentStatus: paymentStatus,
            amountPaid: amountPaid,
            paymentDate: paymentDate,
            notesInternal: notesInternal,
            notesClient: notesClient,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String invoiceNumber,
            required int clientId,
            required DateTime issueDate,
            required DateTime dueDate,
            Value<String> currency = const Value.absent(),
            Value<double> discountAmount = const Value.absent(),
            Value<bool> discountIsPercent = const Value.absent(),
            Value<double> subtotal = const Value.absent(),
            Value<double> totalVat = const Value.absent(),
            Value<double> total = const Value.absent(),
            Value<String> paymentStatus = const Value.absent(),
            Value<double> amountPaid = const Value.absent(),
            Value<DateTime?> paymentDate = const Value.absent(),
            Value<String?> notesInternal = const Value.absent(),
            Value<String?> notesClient = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              InvoicesCompanion.insert(
            id: id,
            invoiceNumber: invoiceNumber,
            clientId: clientId,
            issueDate: issueDate,
            dueDate: dueDate,
            currency: currency,
            discountAmount: discountAmount,
            discountIsPercent: discountIsPercent,
            subtotal: subtotal,
            totalVat: totalVat,
            total: total,
            paymentStatus: paymentStatus,
            amountPaid: amountPaid,
            paymentDate: paymentDate,
            notesInternal: notesInternal,
            notesClient: notesClient,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$InvoicesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {clientId = false, invoiceItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (invoiceItemsRefs) db.invoiceItems],
              addJoins: <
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
                      dynamic>>(state) {
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable:
                        $$InvoicesTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$InvoicesTableReferences._clientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (invoiceItemsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$InvoicesTableReferences
                            ._invoiceItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$InvoicesTableReferences(db, table, p0)
                                .invoiceItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.invoiceId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$InvoicesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InvoicesTable,
    Invoice,
    $$InvoicesTableFilterComposer,
    $$InvoicesTableOrderingComposer,
    $$InvoicesTableAnnotationComposer,
    $$InvoicesTableCreateCompanionBuilder,
    $$InvoicesTableUpdateCompanionBuilder,
    (Invoice, $$InvoicesTableReferences),
    Invoice,
    PrefetchHooks Function({bool clientId, bool invoiceItemsRefs})>;
typedef $$InvoiceItemsTableCreateCompanionBuilder = InvoiceItemsCompanion
    Function({
  Value<int> id,
  required int invoiceId,
  required String description,
  Value<double> quantity,
  required double unitPrice,
  Value<double> vatRate,
  required double lineTotal,
  Value<int> sortOrder,
});
typedef $$InvoiceItemsTableUpdateCompanionBuilder = InvoiceItemsCompanion
    Function({
  Value<int> id,
  Value<int> invoiceId,
  Value<String> description,
  Value<double> quantity,
  Value<double> unitPrice,
  Value<double> vatRate,
  Value<double> lineTotal,
  Value<int> sortOrder,
});

final class $$InvoiceItemsTableReferences
    extends BaseReferences<_$AppDatabase, $InvoiceItemsTable, InvoiceItem> {
  $$InvoiceItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $InvoicesTable _invoiceIdTable(_$AppDatabase db) =>
      db.invoices.createAlias(
          $_aliasNameGenerator(db.invoiceItems.invoiceId, db.invoices.id));

  $$InvoicesTableProcessedTableManager? get invoiceId {
    if ($_item.invoiceId == null) return null;
    final manager = $$InvoicesTableTableManager($_db, $_db.invoices)
        .filter((f) => f.id($_item.invoiceId!));
    final item = $_typedResult.readTableOrNull(_invoiceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$InvoiceItemsTableFilterComposer
    extends Composer<_$AppDatabase, $InvoiceItemsTable> {
  $$InvoiceItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get unitPrice => $composableBuilder(
      column: $table.unitPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get vatRate => $composableBuilder(
      column: $table.vatRate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lineTotal => $composableBuilder(
      column: $table.lineTotal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  $$InvoicesTableFilterComposer get invoiceId {
    final $$InvoicesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.invoiceId,
        referencedTable: $db.invoices,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoicesTableFilterComposer(
              $db: $db,
              $table: $db.invoices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InvoiceItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $InvoiceItemsTable> {
  $$InvoiceItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get unitPrice => $composableBuilder(
      column: $table.unitPrice, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get vatRate => $composableBuilder(
      column: $table.vatRate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lineTotal => $composableBuilder(
      column: $table.lineTotal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  $$InvoicesTableOrderingComposer get invoiceId {
    final $$InvoicesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.invoiceId,
        referencedTable: $db.invoices,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoicesTableOrderingComposer(
              $db: $db,
              $table: $db.invoices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InvoiceItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvoiceItemsTable> {
  $$InvoiceItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<double> get vatRate =>
      $composableBuilder(column: $table.vatRate, builder: (column) => column);

  GeneratedColumn<double> get lineTotal =>
      $composableBuilder(column: $table.lineTotal, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$InvoicesTableAnnotationComposer get invoiceId {
    final $$InvoicesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.invoiceId,
        referencedTable: $db.invoices,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoicesTableAnnotationComposer(
              $db: $db,
              $table: $db.invoices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InvoiceItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InvoiceItemsTable,
    InvoiceItem,
    $$InvoiceItemsTableFilterComposer,
    $$InvoiceItemsTableOrderingComposer,
    $$InvoiceItemsTableAnnotationComposer,
    $$InvoiceItemsTableCreateCompanionBuilder,
    $$InvoiceItemsTableUpdateCompanionBuilder,
    (InvoiceItem, $$InvoiceItemsTableReferences),
    InvoiceItem,
    PrefetchHooks Function({bool invoiceId})> {
  $$InvoiceItemsTableTableManager(_$AppDatabase db, $InvoiceItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvoiceItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvoiceItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InvoiceItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> invoiceId = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<double> quantity = const Value.absent(),
            Value<double> unitPrice = const Value.absent(),
            Value<double> vatRate = const Value.absent(),
            Value<double> lineTotal = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
          }) =>
              InvoiceItemsCompanion(
            id: id,
            invoiceId: invoiceId,
            description: description,
            quantity: quantity,
            unitPrice: unitPrice,
            vatRate: vatRate,
            lineTotal: lineTotal,
            sortOrder: sortOrder,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int invoiceId,
            required String description,
            Value<double> quantity = const Value.absent(),
            required double unitPrice,
            Value<double> vatRate = const Value.absent(),
            required double lineTotal,
            Value<int> sortOrder = const Value.absent(),
          }) =>
              InvoiceItemsCompanion.insert(
            id: id,
            invoiceId: invoiceId,
            description: description,
            quantity: quantity,
            unitPrice: unitPrice,
            vatRate: vatRate,
            lineTotal: lineTotal,
            sortOrder: sortOrder,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InvoiceItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({invoiceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (invoiceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.invoiceId,
                    referencedTable:
                        $$InvoiceItemsTableReferences._invoiceIdTable(db),
                    referencedColumn:
                        $$InvoiceItemsTableReferences._invoiceIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$InvoiceItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InvoiceItemsTable,
    InvoiceItem,
    $$InvoiceItemsTableFilterComposer,
    $$InvoiceItemsTableOrderingComposer,
    $$InvoiceItemsTableAnnotationComposer,
    $$InvoiceItemsTableCreateCompanionBuilder,
    $$InvoiceItemsTableUpdateCompanionBuilder,
    (InvoiceItem, $$InvoiceItemsTableReferences),
    InvoiceItem,
    PrefetchHooks Function({bool invoiceId})>;
typedef $$ExpensesTableCreateCompanionBuilder = ExpensesCompanion Function({
  Value<int> id,
  required DateTime expenseDate,
  required String category,
  Value<String?> subcategory,
  required String description,
  required double amount,
  Value<String> currency,
  Value<int?> clientId,
  Value<bool> isBillable,
  Value<bool> isBilled,
  Value<String?> receiptFilePath,
  Value<String> paymentMethod,
  Value<bool> isTaxDeductible,
  Value<String?> notes,
  Value<DateTime> createdAt,
});
typedef $$ExpensesTableUpdateCompanionBuilder = ExpensesCompanion Function({
  Value<int> id,
  Value<DateTime> expenseDate,
  Value<String> category,
  Value<String?> subcategory,
  Value<String> description,
  Value<double> amount,
  Value<String> currency,
  Value<int?> clientId,
  Value<bool> isBillable,
  Value<bool> isBilled,
  Value<String?> receiptFilePath,
  Value<String> paymentMethod,
  Value<bool> isTaxDeductible,
  Value<String?> notes,
  Value<DateTime> createdAt,
});

final class $$ExpensesTableReferences
    extends BaseReferences<_$AppDatabase, $ExpensesTable, Expense> {
  $$ExpensesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientsTable _clientIdTable(_$AppDatabase db) => db.clients
      .createAlias($_aliasNameGenerator(db.expenses.clientId, db.clients.id));

  $$ClientsTableProcessedTableManager? get clientId {
    if ($_item.clientId == null) return null;
    final manager = $$ClientsTableTableManager($_db, $_db.clients)
        .filter((f) => f.id($_item.clientId!));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expenseDate => $composableBuilder(
      column: $table.expenseDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subcategory => $composableBuilder(
      column: $table.subcategory, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isBillable => $composableBuilder(
      column: $table.isBillable, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isBilled => $composableBuilder(
      column: $table.isBilled, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get receiptFilePath => $composableBuilder(
      column: $table.receiptFilePath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isTaxDeductible => $composableBuilder(
      column: $table.isTaxDeductible,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$ClientsTableFilterComposer get clientId {
    final $$ClientsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableFilterComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expenseDate => $composableBuilder(
      column: $table.expenseDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subcategory => $composableBuilder(
      column: $table.subcategory, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isBillable => $composableBuilder(
      column: $table.isBillable, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isBilled => $composableBuilder(
      column: $table.isBilled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get receiptFilePath => $composableBuilder(
      column: $table.receiptFilePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isTaxDeductible => $composableBuilder(
      column: $table.isTaxDeductible,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$ClientsTableOrderingComposer get clientId {
    final $$ClientsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableOrderingComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get expenseDate => $composableBuilder(
      column: $table.expenseDate, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get subcategory => $composableBuilder(
      column: $table.subcategory, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<bool> get isBillable => $composableBuilder(
      column: $table.isBillable, builder: (column) => column);

  GeneratedColumn<bool> get isBilled =>
      $composableBuilder(column: $table.isBilled, builder: (column) => column);

  GeneratedColumn<String> get receiptFilePath => $composableBuilder(
      column: $table.receiptFilePath, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => column);

  GeneratedColumn<bool> get isTaxDeductible => $composableBuilder(
      column: $table.isTaxDeductible, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ClientsTableAnnotationComposer get clientId {
    final $$ClientsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableAnnotationComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpensesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExpensesTable,
    Expense,
    $$ExpensesTableFilterComposer,
    $$ExpensesTableOrderingComposer,
    $$ExpensesTableAnnotationComposer,
    $$ExpensesTableCreateCompanionBuilder,
    $$ExpensesTableUpdateCompanionBuilder,
    (Expense, $$ExpensesTableReferences),
    Expense,
    PrefetchHooks Function({bool clientId})> {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> expenseDate = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String?> subcategory = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<int?> clientId = const Value.absent(),
            Value<bool> isBillable = const Value.absent(),
            Value<bool> isBilled = const Value.absent(),
            Value<String?> receiptFilePath = const Value.absent(),
            Value<String> paymentMethod = const Value.absent(),
            Value<bool> isTaxDeductible = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ExpensesCompanion(
            id: id,
            expenseDate: expenseDate,
            category: category,
            subcategory: subcategory,
            description: description,
            amount: amount,
            currency: currency,
            clientId: clientId,
            isBillable: isBillable,
            isBilled: isBilled,
            receiptFilePath: receiptFilePath,
            paymentMethod: paymentMethod,
            isTaxDeductible: isTaxDeductible,
            notes: notes,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime expenseDate,
            required String category,
            Value<String?> subcategory = const Value.absent(),
            required String description,
            required double amount,
            Value<String> currency = const Value.absent(),
            Value<int?> clientId = const Value.absent(),
            Value<bool> isBillable = const Value.absent(),
            Value<bool> isBilled = const Value.absent(),
            Value<String?> receiptFilePath = const Value.absent(),
            Value<String> paymentMethod = const Value.absent(),
            Value<bool> isTaxDeductible = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ExpensesCompanion.insert(
            id: id,
            expenseDate: expenseDate,
            category: category,
            subcategory: subcategory,
            description: description,
            amount: amount,
            currency: currency,
            clientId: clientId,
            isBillable: isBillable,
            isBilled: isBilled,
            receiptFilePath: receiptFilePath,
            paymentMethod: paymentMethod,
            isTaxDeductible: isTaxDeductible,
            notes: notes,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$ExpensesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({clientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable:
                        $$ExpensesTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$ExpensesTableReferences._clientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ExpensesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ExpensesTable,
    Expense,
    $$ExpensesTableFilterComposer,
    $$ExpensesTableOrderingComposer,
    $$ExpensesTableAnnotationComposer,
    $$ExpensesTableCreateCompanionBuilder,
    $$ExpensesTableUpdateCompanionBuilder,
    (Expense, $$ExpensesTableReferences),
    Expense,
    PrefetchHooks Function({bool clientId})>;
typedef $$TaxRecordsTableCreateCompanionBuilder = TaxRecordsCompanion Function({
  Value<int> id,
  required int clientId,
  required int taxYear,
  required String taxType,
  Value<double> amount,
  Value<String> currency,
  Value<double> grossIncome,
  Value<double> totalDeductions,
  Value<double> taxableIncome,
  Value<double> taxOwed,
  Value<double> taxPaid,
  Value<double> balanceDue,
  Value<String> filingStatus,
  Value<DateTime?> filingDate,
  Value<String?> returnFilePath,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$TaxRecordsTableUpdateCompanionBuilder = TaxRecordsCompanion Function({
  Value<int> id,
  Value<int> clientId,
  Value<int> taxYear,
  Value<String> taxType,
  Value<double> amount,
  Value<String> currency,
  Value<double> grossIncome,
  Value<double> totalDeductions,
  Value<double> taxableIncome,
  Value<double> taxOwed,
  Value<double> taxPaid,
  Value<double> balanceDue,
  Value<String> filingStatus,
  Value<DateTime?> filingDate,
  Value<String?> returnFilePath,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$TaxRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $TaxRecordsTable, TaxRecord> {
  $$TaxRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientsTable _clientIdTable(_$AppDatabase db) => db.clients
      .createAlias($_aliasNameGenerator(db.taxRecords.clientId, db.clients.id));

  $$ClientsTableProcessedTableManager? get clientId {
    if ($_item.clientId == null) return null;
    final manager = $$ClientsTableTableManager($_db, $_db.clients)
        .filter((f) => f.id($_item.clientId!));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TaxRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $TaxRecordsTable> {
  $$TaxRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get taxYear => $composableBuilder(
      column: $table.taxYear, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get taxType => $composableBuilder(
      column: $table.taxType, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get grossIncome => $composableBuilder(
      column: $table.grossIncome, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalDeductions => $composableBuilder(
      column: $table.totalDeductions,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get taxableIncome => $composableBuilder(
      column: $table.taxableIncome, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get taxOwed => $composableBuilder(
      column: $table.taxOwed, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get taxPaid => $composableBuilder(
      column: $table.taxPaid, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get balanceDue => $composableBuilder(
      column: $table.balanceDue, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get filingStatus => $composableBuilder(
      column: $table.filingStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get filingDate => $composableBuilder(
      column: $table.filingDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get returnFilePath => $composableBuilder(
      column: $table.returnFilePath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$ClientsTableFilterComposer get clientId {
    final $$ClientsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableFilterComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaxRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $TaxRecordsTable> {
  $$TaxRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get taxYear => $composableBuilder(
      column: $table.taxYear, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get taxType => $composableBuilder(
      column: $table.taxType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get grossIncome => $composableBuilder(
      column: $table.grossIncome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalDeductions => $composableBuilder(
      column: $table.totalDeductions,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get taxableIncome => $composableBuilder(
      column: $table.taxableIncome,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get taxOwed => $composableBuilder(
      column: $table.taxOwed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get taxPaid => $composableBuilder(
      column: $table.taxPaid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get balanceDue => $composableBuilder(
      column: $table.balanceDue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get filingStatus => $composableBuilder(
      column: $table.filingStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get filingDate => $composableBuilder(
      column: $table.filingDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get returnFilePath => $composableBuilder(
      column: $table.returnFilePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$ClientsTableOrderingComposer get clientId {
    final $$ClientsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableOrderingComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaxRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaxRecordsTable> {
  $$TaxRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get taxYear =>
      $composableBuilder(column: $table.taxYear, builder: (column) => column);

  GeneratedColumn<String> get taxType =>
      $composableBuilder(column: $table.taxType, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<double> get grossIncome => $composableBuilder(
      column: $table.grossIncome, builder: (column) => column);

  GeneratedColumn<double> get totalDeductions => $composableBuilder(
      column: $table.totalDeductions, builder: (column) => column);

  GeneratedColumn<double> get taxableIncome => $composableBuilder(
      column: $table.taxableIncome, builder: (column) => column);

  GeneratedColumn<double> get taxOwed =>
      $composableBuilder(column: $table.taxOwed, builder: (column) => column);

  GeneratedColumn<double> get taxPaid =>
      $composableBuilder(column: $table.taxPaid, builder: (column) => column);

  GeneratedColumn<double> get balanceDue => $composableBuilder(
      column: $table.balanceDue, builder: (column) => column);

  GeneratedColumn<String> get filingStatus => $composableBuilder(
      column: $table.filingStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get filingDate => $composableBuilder(
      column: $table.filingDate, builder: (column) => column);

  GeneratedColumn<String> get returnFilePath => $composableBuilder(
      column: $table.returnFilePath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ClientsTableAnnotationComposer get clientId {
    final $$ClientsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableAnnotationComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaxRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TaxRecordsTable,
    TaxRecord,
    $$TaxRecordsTableFilterComposer,
    $$TaxRecordsTableOrderingComposer,
    $$TaxRecordsTableAnnotationComposer,
    $$TaxRecordsTableCreateCompanionBuilder,
    $$TaxRecordsTableUpdateCompanionBuilder,
    (TaxRecord, $$TaxRecordsTableReferences),
    TaxRecord,
    PrefetchHooks Function({bool clientId})> {
  $$TaxRecordsTableTableManager(_$AppDatabase db, $TaxRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaxRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaxRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaxRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> clientId = const Value.absent(),
            Value<int> taxYear = const Value.absent(),
            Value<String> taxType = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<double> grossIncome = const Value.absent(),
            Value<double> totalDeductions = const Value.absent(),
            Value<double> taxableIncome = const Value.absent(),
            Value<double> taxOwed = const Value.absent(),
            Value<double> taxPaid = const Value.absent(),
            Value<double> balanceDue = const Value.absent(),
            Value<String> filingStatus = const Value.absent(),
            Value<DateTime?> filingDate = const Value.absent(),
            Value<String?> returnFilePath = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              TaxRecordsCompanion(
            id: id,
            clientId: clientId,
            taxYear: taxYear,
            taxType: taxType,
            amount: amount,
            currency: currency,
            grossIncome: grossIncome,
            totalDeductions: totalDeductions,
            taxableIncome: taxableIncome,
            taxOwed: taxOwed,
            taxPaid: taxPaid,
            balanceDue: balanceDue,
            filingStatus: filingStatus,
            filingDate: filingDate,
            returnFilePath: returnFilePath,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int clientId,
            required int taxYear,
            required String taxType,
            Value<double> amount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<double> grossIncome = const Value.absent(),
            Value<double> totalDeductions = const Value.absent(),
            Value<double> taxableIncome = const Value.absent(),
            Value<double> taxOwed = const Value.absent(),
            Value<double> taxPaid = const Value.absent(),
            Value<double> balanceDue = const Value.absent(),
            Value<String> filingStatus = const Value.absent(),
            Value<DateTime?> filingDate = const Value.absent(),
            Value<String?> returnFilePath = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              TaxRecordsCompanion.insert(
            id: id,
            clientId: clientId,
            taxYear: taxYear,
            taxType: taxType,
            amount: amount,
            currency: currency,
            grossIncome: grossIncome,
            totalDeductions: totalDeductions,
            taxableIncome: taxableIncome,
            taxOwed: taxOwed,
            taxPaid: taxPaid,
            balanceDue: balanceDue,
            filingStatus: filingStatus,
            filingDate: filingDate,
            returnFilePath: returnFilePath,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TaxRecordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({clientId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable:
                        $$TaxRecordsTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$TaxRecordsTableReferences._clientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TaxRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TaxRecordsTable,
    TaxRecord,
    $$TaxRecordsTableFilterComposer,
    $$TaxRecordsTableOrderingComposer,
    $$TaxRecordsTableAnnotationComposer,
    $$TaxRecordsTableCreateCompanionBuilder,
    $$TaxRecordsTableUpdateCompanionBuilder,
    (TaxRecord, $$TaxRecordsTableReferences),
    TaxRecord,
    PrefetchHooks Function({bool clientId})>;
typedef $$TaxBracketsTableCreateCompanionBuilder = TaxBracketsCompanion
    Function({
  Value<int> id,
  required double threshold,
  required double rate,
});
typedef $$TaxBracketsTableUpdateCompanionBuilder = TaxBracketsCompanion
    Function({
  Value<int> id,
  Value<double> threshold,
  Value<double> rate,
});

class $$TaxBracketsTableFilterComposer
    extends Composer<_$AppDatabase, $TaxBracketsTable> {
  $$TaxBracketsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get threshold => $composableBuilder(
      column: $table.threshold, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnFilters(column));
}

class $$TaxBracketsTableOrderingComposer
    extends Composer<_$AppDatabase, $TaxBracketsTable> {
  $$TaxBracketsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get threshold => $composableBuilder(
      column: $table.threshold, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnOrderings(column));
}

class $$TaxBracketsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaxBracketsTable> {
  $$TaxBracketsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get threshold =>
      $composableBuilder(column: $table.threshold, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);
}

class $$TaxBracketsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TaxBracketsTable,
    TaxBracket,
    $$TaxBracketsTableFilterComposer,
    $$TaxBracketsTableOrderingComposer,
    $$TaxBracketsTableAnnotationComposer,
    $$TaxBracketsTableCreateCompanionBuilder,
    $$TaxBracketsTableUpdateCompanionBuilder,
    (TaxBracket, BaseReferences<_$AppDatabase, $TaxBracketsTable, TaxBracket>),
    TaxBracket,
    PrefetchHooks Function()> {
  $$TaxBracketsTableTableManager(_$AppDatabase db, $TaxBracketsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaxBracketsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaxBracketsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaxBracketsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<double> threshold = const Value.absent(),
            Value<double> rate = const Value.absent(),
          }) =>
              TaxBracketsCompanion(
            id: id,
            threshold: threshold,
            rate: rate,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required double threshold,
            required double rate,
          }) =>
              TaxBracketsCompanion.insert(
            id: id,
            threshold: threshold,
            rate: rate,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TaxBracketsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TaxBracketsTable,
    TaxBracket,
    $$TaxBracketsTableFilterComposer,
    $$TaxBracketsTableOrderingComposer,
    $$TaxBracketsTableAnnotationComposer,
    $$TaxBracketsTableCreateCompanionBuilder,
    $$TaxBracketsTableUpdateCompanionBuilder,
    (TaxBracket, BaseReferences<_$AppDatabase, $TaxBracketsTable, TaxBracket>),
    TaxBracket,
    PrefetchHooks Function()>;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SettingsTable,
    Setting,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
    Setting,
    PrefetchHooks Function()> {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SettingsCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) =>
              SettingsCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SettingsTable,
    Setting,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
    Setting,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClientsTableTableManager get clients =>
      $$ClientsTableTableManager(_db, _db.clients);
  $$ClientDocumentsTableTableManager get clientDocuments =>
      $$ClientDocumentsTableTableManager(_db, _db.clientDocuments);
  $$InvoicesTableTableManager get invoices =>
      $$InvoicesTableTableManager(_db, _db.invoices);
  $$InvoiceItemsTableTableManager get invoiceItems =>
      $$InvoiceItemsTableTableManager(_db, _db.invoiceItems);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$TaxRecordsTableTableManager get taxRecords =>
      $$TaxRecordsTableTableManager(_db, _db.taxRecords);
  $$TaxBracketsTableTableManager get taxBrackets =>
      $$TaxBracketsTableTableManager(_db, _db.taxBrackets);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
