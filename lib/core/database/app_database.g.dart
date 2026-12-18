// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CustomerTable extends Customer
    with TableInfo<$CustomerTable, CustomerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nicMeta = const VerificationMeta('nic');
  @override
  late final GeneratedColumn<String> nic = GeneratedColumn<String>(
    'nic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telephoneMeta = const VerificationMeta(
    'telephone',
  );
  @override
  late final GeneratedColumn<String> telephone = GeneratedColumn<String>(
    'telephone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isMobileCusMeta = const VerificationMeta(
    'isMobileCus',
  );
  @override
  late final GeneratedColumn<bool> isMobileCus = GeneratedColumn<bool>(
    'is_mobile_cus',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_mobile_cus" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isTaxMeta = const VerificationMeta('isTax');
  @override
  late final GeneratedColumn<bool> isTax = GeneratedColumn<bool>(
    'is_tax',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_tax" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _taxRegNoMeta = const VerificationMeta(
    'taxRegNo',
  );
  @override
  late final GeneratedColumn<String> taxRegNo = GeneratedColumn<String>(
    'tax_reg_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    code,
    nic,
    name,
    address,
    telephone,
    isMobileCus,
    isTax,
    taxRegNo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customer';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('nic')) {
      context.handle(
        _nicMeta,
        nic.isAcceptableOrUnknown(data['nic']!, _nicMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('telephone')) {
      context.handle(
        _telephoneMeta,
        telephone.isAcceptableOrUnknown(data['telephone']!, _telephoneMeta),
      );
    }
    if (data.containsKey('is_mobile_cus')) {
      context.handle(
        _isMobileCusMeta,
        isMobileCus.isAcceptableOrUnknown(
          data['is_mobile_cus']!,
          _isMobileCusMeta,
        ),
      );
    }
    if (data.containsKey('is_tax')) {
      context.handle(
        _isTaxMeta,
        isTax.isAcceptableOrUnknown(data['is_tax']!, _isTaxMeta),
      );
    }
    if (data.containsKey('tax_reg_no')) {
      context.handle(
        _taxRegNoMeta,
        taxRegNo.isAcceptableOrUnknown(data['tax_reg_no']!, _taxRegNoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  CustomerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerData(
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      nic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nic'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      telephone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telephone'],
      ),
      isMobileCus: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_mobile_cus'],
      )!,
      isTax: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_tax'],
      )!,
      taxRegNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tax_reg_no'],
      ),
    );
  }

  @override
  $CustomerTable createAlias(String alias) {
    return $CustomerTable(attachedDatabase, alias);
  }
}

class CustomerData extends DataClass implements Insertable<CustomerData> {
  final String code;
  final String? nic;
  final String name;
  final String? address;
  final String? telephone;
  final bool isMobileCus;
  final bool isTax;
  final String? taxRegNo;
  const CustomerData({
    required this.code,
    this.nic,
    required this.name,
    this.address,
    this.telephone,
    required this.isMobileCus,
    required this.isTax,
    this.taxRegNo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    if (!nullToAbsent || nic != null) {
      map['nic'] = Variable<String>(nic);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || telephone != null) {
      map['telephone'] = Variable<String>(telephone);
    }
    map['is_mobile_cus'] = Variable<bool>(isMobileCus);
    map['is_tax'] = Variable<bool>(isTax);
    if (!nullToAbsent || taxRegNo != null) {
      map['tax_reg_no'] = Variable<String>(taxRegNo);
    }
    return map;
  }

  CustomerCompanion toCompanion(bool nullToAbsent) {
    return CustomerCompanion(
      code: Value(code),
      nic: nic == null && nullToAbsent ? const Value.absent() : Value(nic),
      name: Value(name),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      telephone: telephone == null && nullToAbsent
          ? const Value.absent()
          : Value(telephone),
      isMobileCus: Value(isMobileCus),
      isTax: Value(isTax),
      taxRegNo: taxRegNo == null && nullToAbsent
          ? const Value.absent()
          : Value(taxRegNo),
    );
  }

  factory CustomerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerData(
      code: serializer.fromJson<String>(json['code']),
      nic: serializer.fromJson<String?>(json['nic']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String?>(json['address']),
      telephone: serializer.fromJson<String?>(json['telephone']),
      isMobileCus: serializer.fromJson<bool>(json['isMobileCus']),
      isTax: serializer.fromJson<bool>(json['isTax']),
      taxRegNo: serializer.fromJson<String?>(json['taxRegNo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'nic': serializer.toJson<String?>(nic),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String?>(address),
      'telephone': serializer.toJson<String?>(telephone),
      'isMobileCus': serializer.toJson<bool>(isMobileCus),
      'isTax': serializer.toJson<bool>(isTax),
      'taxRegNo': serializer.toJson<String?>(taxRegNo),
    };
  }

  CustomerData copyWith({
    String? code,
    Value<String?> nic = const Value.absent(),
    String? name,
    Value<String?> address = const Value.absent(),
    Value<String?> telephone = const Value.absent(),
    bool? isMobileCus,
    bool? isTax,
    Value<String?> taxRegNo = const Value.absent(),
  }) => CustomerData(
    code: code ?? this.code,
    nic: nic.present ? nic.value : this.nic,
    name: name ?? this.name,
    address: address.present ? address.value : this.address,
    telephone: telephone.present ? telephone.value : this.telephone,
    isMobileCus: isMobileCus ?? this.isMobileCus,
    isTax: isTax ?? this.isTax,
    taxRegNo: taxRegNo.present ? taxRegNo.value : this.taxRegNo,
  );
  CustomerData copyWithCompanion(CustomerCompanion data) {
    return CustomerData(
      code: data.code.present ? data.code.value : this.code,
      nic: data.nic.present ? data.nic.value : this.nic,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      telephone: data.telephone.present ? data.telephone.value : this.telephone,
      isMobileCus: data.isMobileCus.present
          ? data.isMobileCus.value
          : this.isMobileCus,
      isTax: data.isTax.present ? data.isTax.value : this.isTax,
      taxRegNo: data.taxRegNo.present ? data.taxRegNo.value : this.taxRegNo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerData(')
          ..write('code: $code, ')
          ..write('nic: $nic, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('telephone: $telephone, ')
          ..write('isMobileCus: $isMobileCus, ')
          ..write('isTax: $isTax, ')
          ..write('taxRegNo: $taxRegNo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    code,
    nic,
    name,
    address,
    telephone,
    isMobileCus,
    isTax,
    taxRegNo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerData &&
          other.code == this.code &&
          other.nic == this.nic &&
          other.name == this.name &&
          other.address == this.address &&
          other.telephone == this.telephone &&
          other.isMobileCus == this.isMobileCus &&
          other.isTax == this.isTax &&
          other.taxRegNo == this.taxRegNo);
}

class CustomerCompanion extends UpdateCompanion<CustomerData> {
  final Value<String> code;
  final Value<String?> nic;
  final Value<String> name;
  final Value<String?> address;
  final Value<String?> telephone;
  final Value<bool> isMobileCus;
  final Value<bool> isTax;
  final Value<String?> taxRegNo;
  final Value<int> rowid;
  const CustomerCompanion({
    this.code = const Value.absent(),
    this.nic = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.telephone = const Value.absent(),
    this.isMobileCus = const Value.absent(),
    this.isTax = const Value.absent(),
    this.taxRegNo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomerCompanion.insert({
    required String code,
    this.nic = const Value.absent(),
    required String name,
    this.address = const Value.absent(),
    this.telephone = const Value.absent(),
    this.isMobileCus = const Value.absent(),
    this.isTax = const Value.absent(),
    this.taxRegNo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<CustomerData> custom({
    Expression<String>? code,
    Expression<String>? nic,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? telephone,
    Expression<bool>? isMobileCus,
    Expression<bool>? isTax,
    Expression<String>? taxRegNo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (nic != null) 'nic': nic,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (telephone != null) 'telephone': telephone,
      if (isMobileCus != null) 'is_mobile_cus': isMobileCus,
      if (isTax != null) 'is_tax': isTax,
      if (taxRegNo != null) 'tax_reg_no': taxRegNo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomerCompanion copyWith({
    Value<String>? code,
    Value<String?>? nic,
    Value<String>? name,
    Value<String?>? address,
    Value<String?>? telephone,
    Value<bool>? isMobileCus,
    Value<bool>? isTax,
    Value<String?>? taxRegNo,
    Value<int>? rowid,
  }) {
    return CustomerCompanion(
      code: code ?? this.code,
      nic: nic ?? this.nic,
      name: name ?? this.name,
      address: address ?? this.address,
      telephone: telephone ?? this.telephone,
      isMobileCus: isMobileCus ?? this.isMobileCus,
      isTax: isTax ?? this.isTax,
      taxRegNo: taxRegNo ?? this.taxRegNo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (nic.present) {
      map['nic'] = Variable<String>(nic.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (telephone.present) {
      map['telephone'] = Variable<String>(telephone.value);
    }
    if (isMobileCus.present) {
      map['is_mobile_cus'] = Variable<bool>(isMobileCus.value);
    }
    if (isTax.present) {
      map['is_tax'] = Variable<bool>(isTax.value);
    }
    if (taxRegNo.present) {
      map['tax_reg_no'] = Variable<String>(taxRegNo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomerCompanion(')
          ..write('code: $code, ')
          ..write('nic: $nic, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('telephone: $telephone, ')
          ..write('isMobileCus: $isMobileCus, ')
          ..write('isTax: $isTax, ')
          ..write('taxRegNo: $taxRegNo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItemTableTable extends ItemTable
    with TableInfo<$ItemTableTable, ItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minPriceMeta = const VerificationMeta(
    'minPrice',
  );
  @override
  late final GeneratedColumn<double> minPrice = GeneratedColumn<double>(
    'min_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxPriceMeta = const VerificationMeta(
    'maxPrice',
  );
  @override
  late final GeneratedColumn<double> maxPrice = GeneratedColumn<double>(
    'max_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batchNoMeta = const VerificationMeta(
    'batchNo',
  );
  @override
  late final GeneratedColumn<String> batchNo = GeneratedColumn<String>(
    'batch_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storeCodeMeta = const VerificationMeta(
    'storeCode',
  );
  @override
  late final GeneratedColumn<String> storeCode = GeneratedColumn<String>(
    'store_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _taxRateMeta = const VerificationMeta(
    'taxRate',
  );
  @override
  late final GeneratedColumn<double> taxRate = GeneratedColumn<double>(
    'tax_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clMeta = const VerificationMeta('cl');
  @override
  late final GeneratedColumn<String> cl = GeneratedColumn<String>(
    'cl',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bcMeta = const VerificationMeta('bc');
  @override
  late final GeneratedColumn<String> bc = GeneratedColumn<String>(
    'bc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _mainCategoryIdMeta = const VerificationMeta(
    'mainCategoryId',
  );
  @override
  late final GeneratedColumn<int> mainCategoryId = GeneratedColumn<int>(
    'main_category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mainCategoryCodeMeta = const VerificationMeta(
    'mainCategoryCode',
  );
  @override
  late final GeneratedColumn<String> mainCategoryCode = GeneratedColumn<String>(
    'main_category_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    itemId,
    code,
    name,
    model,
    minPrice,
    maxPrice,
    batchNo,
    storeCode,
    taxRate,
    cl,
    bc,
    qty,
    mainCategoryId,
    mainCategoryCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('min_price')) {
      context.handle(
        _minPriceMeta,
        minPrice.isAcceptableOrUnknown(data['min_price']!, _minPriceMeta),
      );
    }
    if (data.containsKey('max_price')) {
      context.handle(
        _maxPriceMeta,
        maxPrice.isAcceptableOrUnknown(data['max_price']!, _maxPriceMeta),
      );
    }
    if (data.containsKey('batch_no')) {
      context.handle(
        _batchNoMeta,
        batchNo.isAcceptableOrUnknown(data['batch_no']!, _batchNoMeta),
      );
    }
    if (data.containsKey('store_code')) {
      context.handle(
        _storeCodeMeta,
        storeCode.isAcceptableOrUnknown(data['store_code']!, _storeCodeMeta),
      );
    }
    if (data.containsKey('tax_rate')) {
      context.handle(
        _taxRateMeta,
        taxRate.isAcceptableOrUnknown(data['tax_rate']!, _taxRateMeta),
      );
    }
    if (data.containsKey('cl')) {
      context.handle(_clMeta, cl.isAcceptableOrUnknown(data['cl']!, _clMeta));
    }
    if (data.containsKey('bc')) {
      context.handle(_bcMeta, bc.isAcceptableOrUnknown(data['bc']!, _bcMeta));
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    }
    if (data.containsKey('main_category_id')) {
      context.handle(
        _mainCategoryIdMeta,
        mainCategoryId.isAcceptableOrUnknown(
          data['main_category_id']!,
          _mainCategoryIdMeta,
        ),
      );
    }
    if (data.containsKey('main_category_code')) {
      context.handle(
        _mainCategoryCodeMeta,
        mainCategoryCode.isAcceptableOrUnknown(
          data['main_category_code']!,
          _mainCategoryCodeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  ItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemTableData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      ),
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      minPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_price'],
      ),
      maxPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_price'],
      ),
      batchNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_no'],
      ),
      storeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_code'],
      ),
      taxRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax_rate'],
      ),
      cl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cl'],
      ),
      bc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bc'],
      ),
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      mainCategoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}main_category_id'],
      ),
      mainCategoryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}main_category_code'],
      ),
    );
  }

  @override
  $ItemTableTable createAlias(String alias) {
    return $ItemTableTable(attachedDatabase, alias);
  }
}

class ItemTableData extends DataClass implements Insertable<ItemTableData> {
  final int indexNo;
  final int? itemId;
  final String code;
  final String name;
  final String? model;
  final double? minPrice;
  final double? maxPrice;
  final String? batchNo;
  final String? storeCode;
  final double? taxRate;
  final String? cl;
  final String? bc;
  final int qty;
  final int? mainCategoryId;
  final String? mainCategoryCode;
  const ItemTableData({
    required this.indexNo,
    this.itemId,
    required this.code,
    required this.name,
    this.model,
    this.minPrice,
    this.maxPrice,
    this.batchNo,
    this.storeCode,
    this.taxRate,
    this.cl,
    this.bc,
    required this.qty,
    this.mainCategoryId,
    this.mainCategoryCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<int>(itemId);
    }
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || minPrice != null) {
      map['min_price'] = Variable<double>(minPrice);
    }
    if (!nullToAbsent || maxPrice != null) {
      map['max_price'] = Variable<double>(maxPrice);
    }
    if (!nullToAbsent || batchNo != null) {
      map['batch_no'] = Variable<String>(batchNo);
    }
    if (!nullToAbsent || storeCode != null) {
      map['store_code'] = Variable<String>(storeCode);
    }
    if (!nullToAbsent || taxRate != null) {
      map['tax_rate'] = Variable<double>(taxRate);
    }
    if (!nullToAbsent || cl != null) {
      map['cl'] = Variable<String>(cl);
    }
    if (!nullToAbsent || bc != null) {
      map['bc'] = Variable<String>(bc);
    }
    map['qty'] = Variable<int>(qty);
    if (!nullToAbsent || mainCategoryId != null) {
      map['main_category_id'] = Variable<int>(mainCategoryId);
    }
    if (!nullToAbsent || mainCategoryCode != null) {
      map['main_category_code'] = Variable<String>(mainCategoryCode);
    }
    return map;
  }

  ItemTableCompanion toCompanion(bool nullToAbsent) {
    return ItemTableCompanion(
      indexNo: Value(indexNo),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      code: Value(code),
      name: Value(name),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      minPrice: minPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(minPrice),
      maxPrice: maxPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(maxPrice),
      batchNo: batchNo == null && nullToAbsent
          ? const Value.absent()
          : Value(batchNo),
      storeCode: storeCode == null && nullToAbsent
          ? const Value.absent()
          : Value(storeCode),
      taxRate: taxRate == null && nullToAbsent
          ? const Value.absent()
          : Value(taxRate),
      cl: cl == null && nullToAbsent ? const Value.absent() : Value(cl),
      bc: bc == null && nullToAbsent ? const Value.absent() : Value(bc),
      qty: Value(qty),
      mainCategoryId: mainCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(mainCategoryId),
      mainCategoryCode: mainCategoryCode == null && nullToAbsent
          ? const Value.absent()
          : Value(mainCategoryCode),
    );
  }

  factory ItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemTableData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      itemId: serializer.fromJson<int?>(json['itemId']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      model: serializer.fromJson<String?>(json['model']),
      minPrice: serializer.fromJson<double?>(json['minPrice']),
      maxPrice: serializer.fromJson<double?>(json['maxPrice']),
      batchNo: serializer.fromJson<String?>(json['batchNo']),
      storeCode: serializer.fromJson<String?>(json['storeCode']),
      taxRate: serializer.fromJson<double?>(json['taxRate']),
      cl: serializer.fromJson<String?>(json['cl']),
      bc: serializer.fromJson<String?>(json['bc']),
      qty: serializer.fromJson<int>(json['qty']),
      mainCategoryId: serializer.fromJson<int?>(json['mainCategoryId']),
      mainCategoryCode: serializer.fromJson<String?>(json['mainCategoryCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'itemId': serializer.toJson<int?>(itemId),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'model': serializer.toJson<String?>(model),
      'minPrice': serializer.toJson<double?>(minPrice),
      'maxPrice': serializer.toJson<double?>(maxPrice),
      'batchNo': serializer.toJson<String?>(batchNo),
      'storeCode': serializer.toJson<String?>(storeCode),
      'taxRate': serializer.toJson<double?>(taxRate),
      'cl': serializer.toJson<String?>(cl),
      'bc': serializer.toJson<String?>(bc),
      'qty': serializer.toJson<int>(qty),
      'mainCategoryId': serializer.toJson<int?>(mainCategoryId),
      'mainCategoryCode': serializer.toJson<String?>(mainCategoryCode),
    };
  }

  ItemTableData copyWith({
    int? indexNo,
    Value<int?> itemId = const Value.absent(),
    String? code,
    String? name,
    Value<String?> model = const Value.absent(),
    Value<double?> minPrice = const Value.absent(),
    Value<double?> maxPrice = const Value.absent(),
    Value<String?> batchNo = const Value.absent(),
    Value<String?> storeCode = const Value.absent(),
    Value<double?> taxRate = const Value.absent(),
    Value<String?> cl = const Value.absent(),
    Value<String?> bc = const Value.absent(),
    int? qty,
    Value<int?> mainCategoryId = const Value.absent(),
    Value<String?> mainCategoryCode = const Value.absent(),
  }) => ItemTableData(
    indexNo: indexNo ?? this.indexNo,
    itemId: itemId.present ? itemId.value : this.itemId,
    code: code ?? this.code,
    name: name ?? this.name,
    model: model.present ? model.value : this.model,
    minPrice: minPrice.present ? minPrice.value : this.minPrice,
    maxPrice: maxPrice.present ? maxPrice.value : this.maxPrice,
    batchNo: batchNo.present ? batchNo.value : this.batchNo,
    storeCode: storeCode.present ? storeCode.value : this.storeCode,
    taxRate: taxRate.present ? taxRate.value : this.taxRate,
    cl: cl.present ? cl.value : this.cl,
    bc: bc.present ? bc.value : this.bc,
    qty: qty ?? this.qty,
    mainCategoryId: mainCategoryId.present
        ? mainCategoryId.value
        : this.mainCategoryId,
    mainCategoryCode: mainCategoryCode.present
        ? mainCategoryCode.value
        : this.mainCategoryCode,
  );
  ItemTableData copyWithCompanion(ItemTableCompanion data) {
    return ItemTableData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      model: data.model.present ? data.model.value : this.model,
      minPrice: data.minPrice.present ? data.minPrice.value : this.minPrice,
      maxPrice: data.maxPrice.present ? data.maxPrice.value : this.maxPrice,
      batchNo: data.batchNo.present ? data.batchNo.value : this.batchNo,
      storeCode: data.storeCode.present ? data.storeCode.value : this.storeCode,
      taxRate: data.taxRate.present ? data.taxRate.value : this.taxRate,
      cl: data.cl.present ? data.cl.value : this.cl,
      bc: data.bc.present ? data.bc.value : this.bc,
      qty: data.qty.present ? data.qty.value : this.qty,
      mainCategoryId: data.mainCategoryId.present
          ? data.mainCategoryId.value
          : this.mainCategoryId,
      mainCategoryCode: data.mainCategoryCode.present
          ? data.mainCategoryCode.value
          : this.mainCategoryCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemTableData(')
          ..write('indexNo: $indexNo, ')
          ..write('itemId: $itemId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('model: $model, ')
          ..write('minPrice: $minPrice, ')
          ..write('maxPrice: $maxPrice, ')
          ..write('batchNo: $batchNo, ')
          ..write('storeCode: $storeCode, ')
          ..write('taxRate: $taxRate, ')
          ..write('cl: $cl, ')
          ..write('bc: $bc, ')
          ..write('qty: $qty, ')
          ..write('mainCategoryId: $mainCategoryId, ')
          ..write('mainCategoryCode: $mainCategoryCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    itemId,
    code,
    name,
    model,
    minPrice,
    maxPrice,
    batchNo,
    storeCode,
    taxRate,
    cl,
    bc,
    qty,
    mainCategoryId,
    mainCategoryCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemTableData &&
          other.indexNo == this.indexNo &&
          other.itemId == this.itemId &&
          other.code == this.code &&
          other.name == this.name &&
          other.model == this.model &&
          other.minPrice == this.minPrice &&
          other.maxPrice == this.maxPrice &&
          other.batchNo == this.batchNo &&
          other.storeCode == this.storeCode &&
          other.taxRate == this.taxRate &&
          other.cl == this.cl &&
          other.bc == this.bc &&
          other.qty == this.qty &&
          other.mainCategoryId == this.mainCategoryId &&
          other.mainCategoryCode == this.mainCategoryCode);
}

class ItemTableCompanion extends UpdateCompanion<ItemTableData> {
  final Value<int> indexNo;
  final Value<int?> itemId;
  final Value<String> code;
  final Value<String> name;
  final Value<String?> model;
  final Value<double?> minPrice;
  final Value<double?> maxPrice;
  final Value<String?> batchNo;
  final Value<String?> storeCode;
  final Value<double?> taxRate;
  final Value<String?> cl;
  final Value<String?> bc;
  final Value<int> qty;
  final Value<int?> mainCategoryId;
  final Value<String?> mainCategoryCode;
  const ItemTableCompanion({
    this.indexNo = const Value.absent(),
    this.itemId = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.model = const Value.absent(),
    this.minPrice = const Value.absent(),
    this.maxPrice = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.storeCode = const Value.absent(),
    this.taxRate = const Value.absent(),
    this.cl = const Value.absent(),
    this.bc = const Value.absent(),
    this.qty = const Value.absent(),
    this.mainCategoryId = const Value.absent(),
    this.mainCategoryCode = const Value.absent(),
  });
  ItemTableCompanion.insert({
    this.indexNo = const Value.absent(),
    this.itemId = const Value.absent(),
    required String code,
    required String name,
    this.model = const Value.absent(),
    this.minPrice = const Value.absent(),
    this.maxPrice = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.storeCode = const Value.absent(),
    this.taxRate = const Value.absent(),
    this.cl = const Value.absent(),
    this.bc = const Value.absent(),
    this.qty = const Value.absent(),
    this.mainCategoryId = const Value.absent(),
    this.mainCategoryCode = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<ItemTableData> custom({
    Expression<int>? indexNo,
    Expression<int>? itemId,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? model,
    Expression<double>? minPrice,
    Expression<double>? maxPrice,
    Expression<String>? batchNo,
    Expression<String>? storeCode,
    Expression<double>? taxRate,
    Expression<String>? cl,
    Expression<String>? bc,
    Expression<int>? qty,
    Expression<int>? mainCategoryId,
    Expression<String>? mainCategoryCode,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (itemId != null) 'item_id': itemId,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (model != null) 'model': model,
      if (minPrice != null) 'min_price': minPrice,
      if (maxPrice != null) 'max_price': maxPrice,
      if (batchNo != null) 'batch_no': batchNo,
      if (storeCode != null) 'store_code': storeCode,
      if (taxRate != null) 'tax_rate': taxRate,
      if (cl != null) 'cl': cl,
      if (bc != null) 'bc': bc,
      if (qty != null) 'qty': qty,
      if (mainCategoryId != null) 'main_category_id': mainCategoryId,
      if (mainCategoryCode != null) 'main_category_code': mainCategoryCode,
    });
  }

  ItemTableCompanion copyWith({
    Value<int>? indexNo,
    Value<int?>? itemId,
    Value<String>? code,
    Value<String>? name,
    Value<String?>? model,
    Value<double?>? minPrice,
    Value<double?>? maxPrice,
    Value<String?>? batchNo,
    Value<String?>? storeCode,
    Value<double?>? taxRate,
    Value<String?>? cl,
    Value<String?>? bc,
    Value<int>? qty,
    Value<int?>? mainCategoryId,
    Value<String?>? mainCategoryCode,
  }) {
    return ItemTableCompanion(
      indexNo: indexNo ?? this.indexNo,
      itemId: itemId ?? this.itemId,
      code: code ?? this.code,
      name: name ?? this.name,
      model: model ?? this.model,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      batchNo: batchNo ?? this.batchNo,
      storeCode: storeCode ?? this.storeCode,
      taxRate: taxRate ?? this.taxRate,
      cl: cl ?? this.cl,
      bc: bc ?? this.bc,
      qty: qty ?? this.qty,
      mainCategoryId: mainCategoryId ?? this.mainCategoryId,
      mainCategoryCode: mainCategoryCode ?? this.mainCategoryCode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (minPrice.present) {
      map['min_price'] = Variable<double>(minPrice.value);
    }
    if (maxPrice.present) {
      map['max_price'] = Variable<double>(maxPrice.value);
    }
    if (batchNo.present) {
      map['batch_no'] = Variable<String>(batchNo.value);
    }
    if (storeCode.present) {
      map['store_code'] = Variable<String>(storeCode.value);
    }
    if (taxRate.present) {
      map['tax_rate'] = Variable<double>(taxRate.value);
    }
    if (cl.present) {
      map['cl'] = Variable<String>(cl.value);
    }
    if (bc.present) {
      map['bc'] = Variable<String>(bc.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (mainCategoryId.present) {
      map['main_category_id'] = Variable<int>(mainCategoryId.value);
    }
    if (mainCategoryCode.present) {
      map['main_category_code'] = Variable<String>(mainCategoryCode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemTableCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('itemId: $itemId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('model: $model, ')
          ..write('minPrice: $minPrice, ')
          ..write('maxPrice: $maxPrice, ')
          ..write('batchNo: $batchNo, ')
          ..write('storeCode: $storeCode, ')
          ..write('taxRate: $taxRate, ')
          ..write('cl: $cl, ')
          ..write('bc: $bc, ')
          ..write('qty: $qty, ')
          ..write('mainCategoryId: $mainCategoryId, ')
          ..write('mainCategoryCode: $mainCategoryCode')
          ..write(')'))
        .toString();
  }
}

class $RootTableTable extends RootTable
    with TableInfo<$RootTableTable, RootTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RootTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [code, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'm_root';
  @override
  VerificationContext validateIntegrity(
    Insertable<RootTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  RootTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RootTableData(
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $RootTableTable createAlias(String alias) {
    return $RootTableTable(attachedDatabase, alias);
  }
}

class RootTableData extends DataClass implements Insertable<RootTableData> {
  final String code;
  final String? description;
  const RootTableData({required this.code, this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  RootTableCompanion toCompanion(bool nullToAbsent) {
    return RootTableCompanion(
      code: Value(code),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory RootTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RootTableData(
      code: serializer.fromJson<String>(json['code']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'description': serializer.toJson<String?>(description),
    };
  }

  RootTableData copyWith({
    String? code,
    Value<String?> description = const Value.absent(),
  }) => RootTableData(
    code: code ?? this.code,
    description: description.present ? description.value : this.description,
  );
  RootTableData copyWithCompanion(RootTableCompanion data) {
    return RootTableData(
      code: data.code.present ? data.code.value : this.code,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RootTableData(')
          ..write('code: $code, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(code, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RootTableData &&
          other.code == this.code &&
          other.description == this.description);
}

class RootTableCompanion extends UpdateCompanion<RootTableData> {
  final Value<String> code;
  final Value<String?> description;
  final Value<int> rowid;
  const RootTableCompanion({
    this.code = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RootTableCompanion.insert({
    required String code,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : code = Value(code);
  static Insertable<RootTableData> custom({
    Expression<String>? code,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RootTableCompanion copyWith({
    Value<String>? code,
    Value<String?>? description,
    Value<int>? rowid,
  }) {
    return RootTableCompanion(
      code: code ?? this.code,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RootTableCompanion(')
          ..write('code: $code, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StoreTable extends db_store.Store
    with TableInfo<$StoreTable, StoreData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StoreTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [code, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'm_store';
  @override
  VerificationContext validateIntegrity(
    Insertable<StoreData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  StoreData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StoreData(
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $StoreTable createAlias(String alias) {
    return $StoreTable(attachedDatabase, alias);
  }
}

class StoreData extends DataClass implements Insertable<StoreData> {
  final String code;
  final String? description;
  const StoreData({required this.code, this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  StoreCompanion toCompanion(bool nullToAbsent) {
    return StoreCompanion(
      code: Value(code),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory StoreData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StoreData(
      code: serializer.fromJson<String>(json['code']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'description': serializer.toJson<String?>(description),
    };
  }

  StoreData copyWith({
    String? code,
    Value<String?> description = const Value.absent(),
  }) => StoreData(
    code: code ?? this.code,
    description: description.present ? description.value : this.description,
  );
  StoreData copyWithCompanion(StoreCompanion data) {
    return StoreData(
      code: data.code.present ? data.code.value : this.code,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StoreData(')
          ..write('code: $code, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(code, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StoreData &&
          other.code == this.code &&
          other.description == this.description);
}

class StoreCompanion extends UpdateCompanion<StoreData> {
  final Value<String> code;
  final Value<String?> description;
  final Value<int> rowid;
  const StoreCompanion({
    this.code = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StoreCompanion.insert({
    required String code,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : code = Value(code);
  static Insertable<StoreData> custom({
    Expression<String>? code,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StoreCompanion copyWith({
    Value<String>? code,
    Value<String?>? description,
    Value<int>? rowid,
  }) {
    return StoreCompanion(
      code: code ?? this.code,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StoreCompanion(')
          ..write('code: $code, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OperatorTable extends Operator
    with TableInfo<$OperatorTable, OperatorData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OperatorTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _macAddressMeta = const VerificationMeta(
    'macAddress',
  );
  @override
  late final GeneratedColumn<String> macAddress = GeneratedColumn<String>(
    'mac_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opCodeMeta = const VerificationMeta('opCode');
  @override
  late final GeneratedColumn<String> opCode = GeneratedColumn<String>(
    'op_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opNameMeta = const VerificationMeta('opName');
  @override
  late final GeneratedColumn<String> opName = GeneratedColumn<String>(
    'op_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [macAddress, opCode, opName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'operatorDb';
  @override
  VerificationContext validateIntegrity(
    Insertable<OperatorData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('mac_address')) {
      context.handle(
        _macAddressMeta,
        macAddress.isAcceptableOrUnknown(data['mac_address']!, _macAddressMeta),
      );
    } else if (isInserting) {
      context.missing(_macAddressMeta);
    }
    if (data.containsKey('op_code')) {
      context.handle(
        _opCodeMeta,
        opCode.isAcceptableOrUnknown(data['op_code']!, _opCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_opCodeMeta);
    }
    if (data.containsKey('op_name')) {
      context.handle(
        _opNameMeta,
        opName.isAcceptableOrUnknown(data['op_name']!, _opNameMeta),
      );
    } else if (isInserting) {
      context.missing(_opNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {macAddress};
  @override
  OperatorData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OperatorData(
      macAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mac_address'],
      )!,
      opCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_code'],
      )!,
      opName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_name'],
      )!,
    );
  }

  @override
  $OperatorTable createAlias(String alias) {
    return $OperatorTable(attachedDatabase, alias);
  }
}

class OperatorData extends DataClass implements Insertable<OperatorData> {
  final String macAddress;
  final String opCode;
  final String opName;
  const OperatorData({
    required this.macAddress,
    required this.opCode,
    required this.opName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['mac_address'] = Variable<String>(macAddress);
    map['op_code'] = Variable<String>(opCode);
    map['op_name'] = Variable<String>(opName);
    return map;
  }

  OperatorCompanion toCompanion(bool nullToAbsent) {
    return OperatorCompanion(
      macAddress: Value(macAddress),
      opCode: Value(opCode),
      opName: Value(opName),
    );
  }

  factory OperatorData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OperatorData(
      macAddress: serializer.fromJson<String>(json['macAddress']),
      opCode: serializer.fromJson<String>(json['opCode']),
      opName: serializer.fromJson<String>(json['opName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'macAddress': serializer.toJson<String>(macAddress),
      'opCode': serializer.toJson<String>(opCode),
      'opName': serializer.toJson<String>(opName),
    };
  }

  OperatorData copyWith({String? macAddress, String? opCode, String? opName}) =>
      OperatorData(
        macAddress: macAddress ?? this.macAddress,
        opCode: opCode ?? this.opCode,
        opName: opName ?? this.opName,
      );
  OperatorData copyWithCompanion(OperatorCompanion data) {
    return OperatorData(
      macAddress: data.macAddress.present
          ? data.macAddress.value
          : this.macAddress,
      opCode: data.opCode.present ? data.opCode.value : this.opCode,
      opName: data.opName.present ? data.opName.value : this.opName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OperatorData(')
          ..write('macAddress: $macAddress, ')
          ..write('opCode: $opCode, ')
          ..write('opName: $opName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(macAddress, opCode, opName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OperatorData &&
          other.macAddress == this.macAddress &&
          other.opCode == this.opCode &&
          other.opName == this.opName);
}

class OperatorCompanion extends UpdateCompanion<OperatorData> {
  final Value<String> macAddress;
  final Value<String> opCode;
  final Value<String> opName;
  final Value<int> rowid;
  const OperatorCompanion({
    this.macAddress = const Value.absent(),
    this.opCode = const Value.absent(),
    this.opName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OperatorCompanion.insert({
    required String macAddress,
    required String opCode,
    required String opName,
    this.rowid = const Value.absent(),
  }) : macAddress = Value(macAddress),
       opCode = Value(opCode),
       opName = Value(opName);
  static Insertable<OperatorData> custom({
    Expression<String>? macAddress,
    Expression<String>? opCode,
    Expression<String>? opName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (macAddress != null) 'mac_address': macAddress,
      if (opCode != null) 'op_code': opCode,
      if (opName != null) 'op_name': opName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OperatorCompanion copyWith({
    Value<String>? macAddress,
    Value<String>? opCode,
    Value<String>? opName,
    Value<int>? rowid,
  }) {
    return OperatorCompanion(
      macAddress: macAddress ?? this.macAddress,
      opCode: opCode ?? this.opCode,
      opName: opName ?? this.opName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (macAddress.present) {
      map['mac_address'] = Variable<String>(macAddress.value);
    }
    if (opCode.present) {
      map['op_code'] = Variable<String>(opCode.value);
    }
    if (opName.present) {
      map['op_name'] = Variable<String>(opName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OperatorCompanion(')
          ..write('macAddress: $macAddress, ')
          ..write('opCode: $opCode, ')
          ..write('opName: $opName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfileTable extends UserProfile
    with TableInfo<$UserProfileTable, UserProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _macAddressMeta = const VerificationMeta(
    'macAddress',
  );
  @override
  late final GeneratedColumn<String> macAddress = GeneratedColumn<String>(
    'mac_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nicNoMeta = const VerificationMeta('nicNo');
  @override
  late final GeneratedColumn<String> nicNo = GeneratedColumn<String>(
    'nic_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mobileNoMeta = const VerificationMeta(
    'mobileNo',
  );
  @override
  late final GeneratedColumn<String> mobileNo = GeneratedColumn<String>(
    'mobile_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    macAddress,
    userName,
    nicNo,
    address,
    email,
    mobileNo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('mac_address')) {
      context.handle(
        _macAddressMeta,
        macAddress.isAcceptableOrUnknown(data['mac_address']!, _macAddressMeta),
      );
    } else if (isInserting) {
      context.missing(_macAddressMeta);
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    } else if (isInserting) {
      context.missing(_userNameMeta);
    }
    if (data.containsKey('nic_no')) {
      context.handle(
        _nicNoMeta,
        nicNo.isAcceptableOrUnknown(data['nic_no']!, _nicNoMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('mobile_no')) {
      context.handle(
        _mobileNoMeta,
        mobileNo.isAcceptableOrUnknown(data['mobile_no']!, _mobileNoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {macAddress};
  @override
  UserProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileData(
      macAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mac_address'],
      )!,
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
      nicNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nic_no'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      mobileNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mobile_no'],
      ),
    );
  }

  @override
  $UserProfileTable createAlias(String alias) {
    return $UserProfileTable(attachedDatabase, alias);
  }
}

class UserProfileData extends DataClass implements Insertable<UserProfileData> {
  final String macAddress;
  final String userName;
  final String? nicNo;
  final String? address;
  final String? email;
  final String? mobileNo;
  const UserProfileData({
    required this.macAddress,
    required this.userName,
    this.nicNo,
    this.address,
    this.email,
    this.mobileNo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['mac_address'] = Variable<String>(macAddress);
    map['user_name'] = Variable<String>(userName);
    if (!nullToAbsent || nicNo != null) {
      map['nic_no'] = Variable<String>(nicNo);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || mobileNo != null) {
      map['mobile_no'] = Variable<String>(mobileNo);
    }
    return map;
  }

  UserProfileCompanion toCompanion(bool nullToAbsent) {
    return UserProfileCompanion(
      macAddress: Value(macAddress),
      userName: Value(userName),
      nicNo: nicNo == null && nullToAbsent
          ? const Value.absent()
          : Value(nicNo),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      mobileNo: mobileNo == null && nullToAbsent
          ? const Value.absent()
          : Value(mobileNo),
    );
  }

  factory UserProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileData(
      macAddress: serializer.fromJson<String>(json['macAddress']),
      userName: serializer.fromJson<String>(json['userName']),
      nicNo: serializer.fromJson<String?>(json['nicNo']),
      address: serializer.fromJson<String?>(json['address']),
      email: serializer.fromJson<String?>(json['email']),
      mobileNo: serializer.fromJson<String?>(json['mobileNo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'macAddress': serializer.toJson<String>(macAddress),
      'userName': serializer.toJson<String>(userName),
      'nicNo': serializer.toJson<String?>(nicNo),
      'address': serializer.toJson<String?>(address),
      'email': serializer.toJson<String?>(email),
      'mobileNo': serializer.toJson<String?>(mobileNo),
    };
  }

  UserProfileData copyWith({
    String? macAddress,
    String? userName,
    Value<String?> nicNo = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> mobileNo = const Value.absent(),
  }) => UserProfileData(
    macAddress: macAddress ?? this.macAddress,
    userName: userName ?? this.userName,
    nicNo: nicNo.present ? nicNo.value : this.nicNo,
    address: address.present ? address.value : this.address,
    email: email.present ? email.value : this.email,
    mobileNo: mobileNo.present ? mobileNo.value : this.mobileNo,
  );
  UserProfileData copyWithCompanion(UserProfileCompanion data) {
    return UserProfileData(
      macAddress: data.macAddress.present
          ? data.macAddress.value
          : this.macAddress,
      userName: data.userName.present ? data.userName.value : this.userName,
      nicNo: data.nicNo.present ? data.nicNo.value : this.nicNo,
      address: data.address.present ? data.address.value : this.address,
      email: data.email.present ? data.email.value : this.email,
      mobileNo: data.mobileNo.present ? data.mobileNo.value : this.mobileNo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileData(')
          ..write('macAddress: $macAddress, ')
          ..write('userName: $userName, ')
          ..write('nicNo: $nicNo, ')
          ..write('address: $address, ')
          ..write('email: $email, ')
          ..write('mobileNo: $mobileNo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(macAddress, userName, nicNo, address, email, mobileNo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileData &&
          other.macAddress == this.macAddress &&
          other.userName == this.userName &&
          other.nicNo == this.nicNo &&
          other.address == this.address &&
          other.email == this.email &&
          other.mobileNo == this.mobileNo);
}

class UserProfileCompanion extends UpdateCompanion<UserProfileData> {
  final Value<String> macAddress;
  final Value<String> userName;
  final Value<String?> nicNo;
  final Value<String?> address;
  final Value<String?> email;
  final Value<String?> mobileNo;
  final Value<int> rowid;
  const UserProfileCompanion({
    this.macAddress = const Value.absent(),
    this.userName = const Value.absent(),
    this.nicNo = const Value.absent(),
    this.address = const Value.absent(),
    this.email = const Value.absent(),
    this.mobileNo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfileCompanion.insert({
    required String macAddress,
    required String userName,
    this.nicNo = const Value.absent(),
    this.address = const Value.absent(),
    this.email = const Value.absent(),
    this.mobileNo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : macAddress = Value(macAddress),
       userName = Value(userName);
  static Insertable<UserProfileData> custom({
    Expression<String>? macAddress,
    Expression<String>? userName,
    Expression<String>? nicNo,
    Expression<String>? address,
    Expression<String>? email,
    Expression<String>? mobileNo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (macAddress != null) 'mac_address': macAddress,
      if (userName != null) 'user_name': userName,
      if (nicNo != null) 'nic_no': nicNo,
      if (address != null) 'address': address,
      if (email != null) 'email': email,
      if (mobileNo != null) 'mobile_no': mobileNo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfileCompanion copyWith({
    Value<String>? macAddress,
    Value<String>? userName,
    Value<String?>? nicNo,
    Value<String?>? address,
    Value<String?>? email,
    Value<String?>? mobileNo,
    Value<int>? rowid,
  }) {
    return UserProfileCompanion(
      macAddress: macAddress ?? this.macAddress,
      userName: userName ?? this.userName,
      nicNo: nicNo ?? this.nicNo,
      address: address ?? this.address,
      email: email ?? this.email,
      mobileNo: mobileNo ?? this.mobileNo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (macAddress.present) {
      map['mac_address'] = Variable<String>(macAddress.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (nicNo.present) {
      map['nic_no'] = Variable<String>(nicNo.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (mobileNo.present) {
      map['mobile_no'] = Variable<String>(mobileNo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileCompanion(')
          ..write('macAddress: $macAddress, ')
          ..write('userName: $userName, ')
          ..write('nicNo: $nicNo, ')
          ..write('address: $address, ')
          ..write('email: $email, ')
          ..write('mobileNo: $mobileNo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItemMovementTable extends ItemMovement
    with TableInfo<$ItemMovementTable, ItemMovementData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemMovementTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchMeta = const VerificationMeta('batch');
  @override
  late final GeneratedColumn<String> batch = GeneratedColumn<String>(
    'batch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qinMeta = const VerificationMeta('qin');
  @override
  late final GeneratedColumn<double> qin = GeneratedColumn<double>(
    'qin',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qoutMeta = const VerificationMeta('qout');
  @override
  late final GeneratedColumn<double> qout = GeneratedColumn<double>(
    'qout',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    code,
    batch,
    qin,
    qout,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_movement';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemMovementData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('batch')) {
      context.handle(
        _batchMeta,
        batch.isAcceptableOrUnknown(data['batch']!, _batchMeta),
      );
    } else if (isInserting) {
      context.missing(_batchMeta);
    }
    if (data.containsKey('qin')) {
      context.handle(
        _qinMeta,
        qin.isAcceptableOrUnknown(data['qin']!, _qinMeta),
      );
    } else if (isInserting) {
      context.missing(_qinMeta);
    }
    if (data.containsKey('qout')) {
      context.handle(
        _qoutMeta,
        qout.isAcceptableOrUnknown(data['qout']!, _qoutMeta),
      );
    } else if (isInserting) {
      context.missing(_qoutMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  ItemMovementData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemMovementData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      batch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch'],
      )!,
      qin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qin'],
      )!,
      qout: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qout'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $ItemMovementTable createAlias(String alias) {
    return $ItemMovementTable(attachedDatabase, alias);
  }
}

class ItemMovementData extends DataClass
    implements Insertable<ItemMovementData> {
  final int indexNo;
  final String code;
  final String batch;
  final double qin;
  final double qout;
  final String status;
  const ItemMovementData({
    required this.indexNo,
    required this.code,
    required this.batch,
    required this.qin,
    required this.qout,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['code'] = Variable<String>(code);
    map['batch'] = Variable<String>(batch);
    map['qin'] = Variable<double>(qin);
    map['qout'] = Variable<double>(qout);
    map['status'] = Variable<String>(status);
    return map;
  }

  ItemMovementCompanion toCompanion(bool nullToAbsent) {
    return ItemMovementCompanion(
      indexNo: Value(indexNo),
      code: Value(code),
      batch: Value(batch),
      qin: Value(qin),
      qout: Value(qout),
      status: Value(status),
    );
  }

  factory ItemMovementData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemMovementData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      code: serializer.fromJson<String>(json['code']),
      batch: serializer.fromJson<String>(json['batch']),
      qin: serializer.fromJson<double>(json['qin']),
      qout: serializer.fromJson<double>(json['qout']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'code': serializer.toJson<String>(code),
      'batch': serializer.toJson<String>(batch),
      'qin': serializer.toJson<double>(qin),
      'qout': serializer.toJson<double>(qout),
      'status': serializer.toJson<String>(status),
    };
  }

  ItemMovementData copyWith({
    int? indexNo,
    String? code,
    String? batch,
    double? qin,
    double? qout,
    String? status,
  }) => ItemMovementData(
    indexNo: indexNo ?? this.indexNo,
    code: code ?? this.code,
    batch: batch ?? this.batch,
    qin: qin ?? this.qin,
    qout: qout ?? this.qout,
    status: status ?? this.status,
  );
  ItemMovementData copyWithCompanion(ItemMovementCompanion data) {
    return ItemMovementData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      code: data.code.present ? data.code.value : this.code,
      batch: data.batch.present ? data.batch.value : this.batch,
      qin: data.qin.present ? data.qin.value : this.qin,
      qout: data.qout.present ? data.qout.value : this.qout,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemMovementData(')
          ..write('indexNo: $indexNo, ')
          ..write('code: $code, ')
          ..write('batch: $batch, ')
          ..write('qin: $qin, ')
          ..write('qout: $qout, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(indexNo, code, batch, qin, qout, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemMovementData &&
          other.indexNo == this.indexNo &&
          other.code == this.code &&
          other.batch == this.batch &&
          other.qin == this.qin &&
          other.qout == this.qout &&
          other.status == this.status);
}

class ItemMovementCompanion extends UpdateCompanion<ItemMovementData> {
  final Value<int> indexNo;
  final Value<String> code;
  final Value<String> batch;
  final Value<double> qin;
  final Value<double> qout;
  final Value<String> status;
  const ItemMovementCompanion({
    this.indexNo = const Value.absent(),
    this.code = const Value.absent(),
    this.batch = const Value.absent(),
    this.qin = const Value.absent(),
    this.qout = const Value.absent(),
    this.status = const Value.absent(),
  });
  ItemMovementCompanion.insert({
    this.indexNo = const Value.absent(),
    required String code,
    required String batch,
    required double qin,
    required double qout,
    required String status,
  }) : code = Value(code),
       batch = Value(batch),
       qin = Value(qin),
       qout = Value(qout),
       status = Value(status);
  static Insertable<ItemMovementData> custom({
    Expression<int>? indexNo,
    Expression<String>? code,
    Expression<String>? batch,
    Expression<double>? qin,
    Expression<double>? qout,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (code != null) 'code': code,
      if (batch != null) 'batch': batch,
      if (qin != null) 'qin': qin,
      if (qout != null) 'qout': qout,
      if (status != null) 'status': status,
    });
  }

  ItemMovementCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? code,
    Value<String>? batch,
    Value<double>? qin,
    Value<double>? qout,
    Value<String>? status,
  }) {
    return ItemMovementCompanion(
      indexNo: indexNo ?? this.indexNo,
      code: code ?? this.code,
      batch: batch ?? this.batch,
      qin: qin ?? this.qin,
      qout: qout ?? this.qout,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (batch.present) {
      map['batch'] = Variable<String>(batch.value);
    }
    if (qin.present) {
      map['qin'] = Variable<double>(qin.value);
    }
    if (qout.present) {
      map['qout'] = Variable<double>(qout.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemMovementCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('code: $code, ')
          ..write('batch: $batch, ')
          ..write('qin: $qin, ')
          ..write('qout: $qout, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $ItemFreeTable extends ItemFree
    with TableInfo<$ItemFreeTable, ItemFreeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemFreeTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noOfItemsFreeMeta = const VerificationMeta(
    'noOfItemsFree',
  );
  @override
  late final GeneratedColumn<int> noOfItemsFree = GeneratedColumn<int>(
    'no_of_items_free',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    code,
    description,
    qty,
    noOfItemsFree,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_free';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemFreeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('no_of_items_free')) {
      context.handle(
        _noOfItemsFreeMeta,
        noOfItemsFree.isAcceptableOrUnknown(
          data['no_of_items_free']!,
          _noOfItemsFreeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_noOfItemsFreeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  ItemFreeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemFreeData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      )!,
      noOfItemsFree: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}no_of_items_free'],
      )!,
    );
  }

  @override
  $ItemFreeTable createAlias(String alias) {
    return $ItemFreeTable(attachedDatabase, alias);
  }
}

class ItemFreeData extends DataClass implements Insertable<ItemFreeData> {
  final int indexNo;
  final String code;
  final String description;
  final double qty;
  final int noOfItemsFree;
  const ItemFreeData({
    required this.indexNo,
    required this.code,
    required this.description,
    required this.qty,
    required this.noOfItemsFree,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['code'] = Variable<String>(code);
    map['description'] = Variable<String>(description);
    map['qty'] = Variable<double>(qty);
    map['no_of_items_free'] = Variable<int>(noOfItemsFree);
    return map;
  }

  ItemFreeCompanion toCompanion(bool nullToAbsent) {
    return ItemFreeCompanion(
      indexNo: Value(indexNo),
      code: Value(code),
      description: Value(description),
      qty: Value(qty),
      noOfItemsFree: Value(noOfItemsFree),
    );
  }

  factory ItemFreeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemFreeData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      code: serializer.fromJson<String>(json['code']),
      description: serializer.fromJson<String>(json['description']),
      qty: serializer.fromJson<double>(json['qty']),
      noOfItemsFree: serializer.fromJson<int>(json['noOfItemsFree']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'code': serializer.toJson<String>(code),
      'description': serializer.toJson<String>(description),
      'qty': serializer.toJson<double>(qty),
      'noOfItemsFree': serializer.toJson<int>(noOfItemsFree),
    };
  }

  ItemFreeData copyWith({
    int? indexNo,
    String? code,
    String? description,
    double? qty,
    int? noOfItemsFree,
  }) => ItemFreeData(
    indexNo: indexNo ?? this.indexNo,
    code: code ?? this.code,
    description: description ?? this.description,
    qty: qty ?? this.qty,
    noOfItemsFree: noOfItemsFree ?? this.noOfItemsFree,
  );
  ItemFreeData copyWithCompanion(ItemFreeCompanion data) {
    return ItemFreeData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      code: data.code.present ? data.code.value : this.code,
      description: data.description.present
          ? data.description.value
          : this.description,
      qty: data.qty.present ? data.qty.value : this.qty,
      noOfItemsFree: data.noOfItemsFree.present
          ? data.noOfItemsFree.value
          : this.noOfItemsFree,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemFreeData(')
          ..write('indexNo: $indexNo, ')
          ..write('code: $code, ')
          ..write('description: $description, ')
          ..write('qty: $qty, ')
          ..write('noOfItemsFree: $noOfItemsFree')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(indexNo, code, description, qty, noOfItemsFree);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemFreeData &&
          other.indexNo == this.indexNo &&
          other.code == this.code &&
          other.description == this.description &&
          other.qty == this.qty &&
          other.noOfItemsFree == this.noOfItemsFree);
}

class ItemFreeCompanion extends UpdateCompanion<ItemFreeData> {
  final Value<int> indexNo;
  final Value<String> code;
  final Value<String> description;
  final Value<double> qty;
  final Value<int> noOfItemsFree;
  const ItemFreeCompanion({
    this.indexNo = const Value.absent(),
    this.code = const Value.absent(),
    this.description = const Value.absent(),
    this.qty = const Value.absent(),
    this.noOfItemsFree = const Value.absent(),
  });
  ItemFreeCompanion.insert({
    this.indexNo = const Value.absent(),
    required String code,
    required String description,
    required double qty,
    required int noOfItemsFree,
  }) : code = Value(code),
       description = Value(description),
       qty = Value(qty),
       noOfItemsFree = Value(noOfItemsFree);
  static Insertable<ItemFreeData> custom({
    Expression<int>? indexNo,
    Expression<String>? code,
    Expression<String>? description,
    Expression<double>? qty,
    Expression<int>? noOfItemsFree,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (code != null) 'code': code,
      if (description != null) 'description': description,
      if (qty != null) 'qty': qty,
      if (noOfItemsFree != null) 'no_of_items_free': noOfItemsFree,
    });
  }

  ItemFreeCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? code,
    Value<String>? description,
    Value<double>? qty,
    Value<int>? noOfItemsFree,
  }) {
    return ItemFreeCompanion(
      indexNo: indexNo ?? this.indexNo,
      code: code ?? this.code,
      description: description ?? this.description,
      qty: qty ?? this.qty,
      noOfItemsFree: noOfItemsFree ?? this.noOfItemsFree,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (noOfItemsFree.present) {
      map['no_of_items_free'] = Variable<int>(noOfItemsFree.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemFreeCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('code: $code, ')
          ..write('description: $description, ')
          ..write('qty: $qty, ')
          ..write('noOfItemsFree: $noOfItemsFree')
          ..write(')'))
        .toString();
  }
}

class $TSLSumTable extends TSLSum with TableInfo<$TSLSumTable, TSLSumData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TSLSumTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _slNoMeta = const VerificationMeta('slNo');
  @override
  late final GeneratedColumn<String> slNo = GeneratedColumn<String>(
    'sl_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slDateMeta = const VerificationMeta('slDate');
  @override
  late final GeneratedColumn<String> slDate = GeneratedColumn<String>(
    'sl_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invNoMeta = const VerificationMeta('invNo');
  @override
  late final GeneratedColumn<String> invNo = GeneratedColumn<String>(
    'inv_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totAmountMeta = const VerificationMeta(
    'totAmount',
  );
  @override
  late final GeneratedColumn<double> totAmount = GeneratedColumn<double>(
    'tot_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netAmountMeta = const VerificationMeta(
    'netAmount',
  );
  @override
  late final GeneratedColumn<double> netAmount = GeneratedColumn<double>(
    'net_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _returnTotalMeta = const VerificationMeta(
    'returnTotal',
  );
  @override
  late final GeneratedColumn<double> returnTotal = GeneratedColumn<double>(
    'return_total',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cashAmountMeta = const VerificationMeta(
    'cashAmount',
  );
  @override
  late final GeneratedColumn<double> cashAmount = GeneratedColumn<double>(
    'cash_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chqAmountMeta = const VerificationMeta(
    'chqAmount',
  );
  @override
  late final GeneratedColumn<double> chqAmount = GeneratedColumn<double>(
    'chq_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creditAmountMeta = const VerificationMeta(
    'creditAmount',
  );
  @override
  late final GeneratedColumn<double> creditAmount = GeneratedColumn<double>(
    'credit_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountTypeMeta = const VerificationMeta(
    'discountType',
  );
  @override
  late final GeneratedColumn<String> discountType = GeneratedColumn<String>(
    'discount_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountAmountMeta = const VerificationMeta(
    'discountAmount',
  );
  @override
  late final GeneratedColumn<double> discountAmount = GeneratedColumn<double>(
    'discount_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Active'),
  );
  static const VerificationMeta _isUploadMeta = const VerificationMeta(
    'isUpload',
  );
  @override
  late final GeneratedColumn<bool> isUpload = GeneratedColumn<bool>(
    'is_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _operatorMeta = const VerificationMeta(
    'operator',
  );
  @override
  late final GeneratedColumn<String> operator = GeneratedColumn<String>(
    'operator',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clMeta = const VerificationMeta('cl');
  @override
  late final GeneratedColumn<String> cl = GeneratedColumn<String>(
    'cl',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bcMeta = const VerificationMeta('bc');
  @override
  late final GeneratedColumn<String> bc = GeneratedColumn<String>(
    'bc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<String> latitude = GeneratedColumn<String>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<String> longitude = GeneratedColumn<String>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storeCodeMeta = const VerificationMeta(
    'storeCode',
  );
  @override
  late final GeneratedColumn<String> storeCode = GeneratedColumn<String>(
    'store_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refNoMeta = const VerificationMeta('refNo');
  @override
  late final GeneratedColumn<String> refNo = GeneratedColumn<String>(
    'ref_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    slNo,
    slDate,
    invNo,
    totAmount,
    netAmount,
    returnTotal,
    cashAmount,
    chqAmount,
    creditAmount,
    discountType,
    discountAmount,
    customerCode,
    status,
    isUpload,
    operator,
    cl,
    bc,
    latitude,
    longitude,
    storeCode,
    refNo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 't_sl_sum';
  @override
  VerificationContext validateIntegrity(
    Insertable<TSLSumData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('sl_no')) {
      context.handle(
        _slNoMeta,
        slNo.isAcceptableOrUnknown(data['sl_no']!, _slNoMeta),
      );
    } else if (isInserting) {
      context.missing(_slNoMeta);
    }
    if (data.containsKey('sl_date')) {
      context.handle(
        _slDateMeta,
        slDate.isAcceptableOrUnknown(data['sl_date']!, _slDateMeta),
      );
    } else if (isInserting) {
      context.missing(_slDateMeta);
    }
    if (data.containsKey('inv_no')) {
      context.handle(
        _invNoMeta,
        invNo.isAcceptableOrUnknown(data['inv_no']!, _invNoMeta),
      );
    } else if (isInserting) {
      context.missing(_invNoMeta);
    }
    if (data.containsKey('tot_amount')) {
      context.handle(
        _totAmountMeta,
        totAmount.isAcceptableOrUnknown(data['tot_amount']!, _totAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_totAmountMeta);
    }
    if (data.containsKey('net_amount')) {
      context.handle(
        _netAmountMeta,
        netAmount.isAcceptableOrUnknown(data['net_amount']!, _netAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_netAmountMeta);
    }
    if (data.containsKey('return_total')) {
      context.handle(
        _returnTotalMeta,
        returnTotal.isAcceptableOrUnknown(
          data['return_total']!,
          _returnTotalMeta,
        ),
      );
    }
    if (data.containsKey('cash_amount')) {
      context.handle(
        _cashAmountMeta,
        cashAmount.isAcceptableOrUnknown(data['cash_amount']!, _cashAmountMeta),
      );
    }
    if (data.containsKey('chq_amount')) {
      context.handle(
        _chqAmountMeta,
        chqAmount.isAcceptableOrUnknown(data['chq_amount']!, _chqAmountMeta),
      );
    }
    if (data.containsKey('credit_amount')) {
      context.handle(
        _creditAmountMeta,
        creditAmount.isAcceptableOrUnknown(
          data['credit_amount']!,
          _creditAmountMeta,
        ),
      );
    }
    if (data.containsKey('discount_type')) {
      context.handle(
        _discountTypeMeta,
        discountType.isAcceptableOrUnknown(
          data['discount_type']!,
          _discountTypeMeta,
        ),
      );
    }
    if (data.containsKey('discount_amount')) {
      context.handle(
        _discountAmountMeta,
        discountAmount.isAcceptableOrUnknown(
          data['discount_amount']!,
          _discountAmountMeta,
        ),
      );
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerCodeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_upload')) {
      context.handle(
        _isUploadMeta,
        isUpload.isAcceptableOrUnknown(data['is_upload']!, _isUploadMeta),
      );
    }
    if (data.containsKey('operator')) {
      context.handle(
        _operatorMeta,
        operator.isAcceptableOrUnknown(data['operator']!, _operatorMeta),
      );
    } else if (isInserting) {
      context.missing(_operatorMeta);
    }
    if (data.containsKey('cl')) {
      context.handle(_clMeta, cl.isAcceptableOrUnknown(data['cl']!, _clMeta));
    }
    if (data.containsKey('bc')) {
      context.handle(_bcMeta, bc.isAcceptableOrUnknown(data['bc']!, _bcMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('store_code')) {
      context.handle(
        _storeCodeMeta,
        storeCode.isAcceptableOrUnknown(data['store_code']!, _storeCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_storeCodeMeta);
    }
    if (data.containsKey('ref_no')) {
      context.handle(
        _refNoMeta,
        refNo.isAcceptableOrUnknown(data['ref_no']!, _refNoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  TSLSumData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TSLSumData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      slNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sl_no'],
      )!,
      slDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sl_date'],
      )!,
      invNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inv_no'],
      )!,
      totAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tot_amount'],
      )!,
      netAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_amount'],
      )!,
      returnTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}return_total'],
      ),
      cashAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cash_amount'],
      ),
      chqAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}chq_amount'],
      ),
      creditAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_amount'],
      ),
      discountType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discount_type'],
      ),
      discountAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount_amount'],
      ),
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      isUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upload'],
      )!,
      operator: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator'],
      )!,
      cl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cl'],
      ),
      bc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bc'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}longitude'],
      ),
      storeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_code'],
      )!,
      refNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_no'],
      ),
    );
  }

  @override
  $TSLSumTable createAlias(String alias) {
    return $TSLSumTable(attachedDatabase, alias);
  }
}

class TSLSumData extends DataClass implements Insertable<TSLSumData> {
  final int indexNo;
  final String slNo;
  final String slDate;
  final String invNo;
  final double totAmount;
  final double netAmount;
  final double? returnTotal;
  final double? cashAmount;
  final double? chqAmount;
  final double? creditAmount;
  final String? discountType;
  final double? discountAmount;
  final String customerCode;
  final String status;
  final bool isUpload;
  final String operator;
  final String? cl;
  final String? bc;
  final String? latitude;
  final String? longitude;
  final String storeCode;
  final String? refNo;
  const TSLSumData({
    required this.indexNo,
    required this.slNo,
    required this.slDate,
    required this.invNo,
    required this.totAmount,
    required this.netAmount,
    this.returnTotal,
    this.cashAmount,
    this.chqAmount,
    this.creditAmount,
    this.discountType,
    this.discountAmount,
    required this.customerCode,
    required this.status,
    required this.isUpload,
    required this.operator,
    this.cl,
    this.bc,
    this.latitude,
    this.longitude,
    required this.storeCode,
    this.refNo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['sl_no'] = Variable<String>(slNo);
    map['sl_date'] = Variable<String>(slDate);
    map['inv_no'] = Variable<String>(invNo);
    map['tot_amount'] = Variable<double>(totAmount);
    map['net_amount'] = Variable<double>(netAmount);
    if (!nullToAbsent || returnTotal != null) {
      map['return_total'] = Variable<double>(returnTotal);
    }
    if (!nullToAbsent || cashAmount != null) {
      map['cash_amount'] = Variable<double>(cashAmount);
    }
    if (!nullToAbsent || chqAmount != null) {
      map['chq_amount'] = Variable<double>(chqAmount);
    }
    if (!nullToAbsent || creditAmount != null) {
      map['credit_amount'] = Variable<double>(creditAmount);
    }
    if (!nullToAbsent || discountType != null) {
      map['discount_type'] = Variable<String>(discountType);
    }
    if (!nullToAbsent || discountAmount != null) {
      map['discount_amount'] = Variable<double>(discountAmount);
    }
    map['customer_code'] = Variable<String>(customerCode);
    map['status'] = Variable<String>(status);
    map['is_upload'] = Variable<bool>(isUpload);
    map['operator'] = Variable<String>(operator);
    if (!nullToAbsent || cl != null) {
      map['cl'] = Variable<String>(cl);
    }
    if (!nullToAbsent || bc != null) {
      map['bc'] = Variable<String>(bc);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<String>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<String>(longitude);
    }
    map['store_code'] = Variable<String>(storeCode);
    if (!nullToAbsent || refNo != null) {
      map['ref_no'] = Variable<String>(refNo);
    }
    return map;
  }

  TSLSumCompanion toCompanion(bool nullToAbsent) {
    return TSLSumCompanion(
      indexNo: Value(indexNo),
      slNo: Value(slNo),
      slDate: Value(slDate),
      invNo: Value(invNo),
      totAmount: Value(totAmount),
      netAmount: Value(netAmount),
      returnTotal: returnTotal == null && nullToAbsent
          ? const Value.absent()
          : Value(returnTotal),
      cashAmount: cashAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(cashAmount),
      chqAmount: chqAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(chqAmount),
      creditAmount: creditAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(creditAmount),
      discountType: discountType == null && nullToAbsent
          ? const Value.absent()
          : Value(discountType),
      discountAmount: discountAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(discountAmount),
      customerCode: Value(customerCode),
      status: Value(status),
      isUpload: Value(isUpload),
      operator: Value(operator),
      cl: cl == null && nullToAbsent ? const Value.absent() : Value(cl),
      bc: bc == null && nullToAbsent ? const Value.absent() : Value(bc),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      storeCode: Value(storeCode),
      refNo: refNo == null && nullToAbsent
          ? const Value.absent()
          : Value(refNo),
    );
  }

  factory TSLSumData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TSLSumData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      slNo: serializer.fromJson<String>(json['slNo']),
      slDate: serializer.fromJson<String>(json['slDate']),
      invNo: serializer.fromJson<String>(json['invNo']),
      totAmount: serializer.fromJson<double>(json['totAmount']),
      netAmount: serializer.fromJson<double>(json['netAmount']),
      returnTotal: serializer.fromJson<double?>(json['returnTotal']),
      cashAmount: serializer.fromJson<double?>(json['cashAmount']),
      chqAmount: serializer.fromJson<double?>(json['chqAmount']),
      creditAmount: serializer.fromJson<double?>(json['creditAmount']),
      discountType: serializer.fromJson<String?>(json['discountType']),
      discountAmount: serializer.fromJson<double?>(json['discountAmount']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      status: serializer.fromJson<String>(json['status']),
      isUpload: serializer.fromJson<bool>(json['isUpload']),
      operator: serializer.fromJson<String>(json['operator']),
      cl: serializer.fromJson<String?>(json['cl']),
      bc: serializer.fromJson<String?>(json['bc']),
      latitude: serializer.fromJson<String?>(json['latitude']),
      longitude: serializer.fromJson<String?>(json['longitude']),
      storeCode: serializer.fromJson<String>(json['storeCode']),
      refNo: serializer.fromJson<String?>(json['refNo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'slNo': serializer.toJson<String>(slNo),
      'slDate': serializer.toJson<String>(slDate),
      'invNo': serializer.toJson<String>(invNo),
      'totAmount': serializer.toJson<double>(totAmount),
      'netAmount': serializer.toJson<double>(netAmount),
      'returnTotal': serializer.toJson<double?>(returnTotal),
      'cashAmount': serializer.toJson<double?>(cashAmount),
      'chqAmount': serializer.toJson<double?>(chqAmount),
      'creditAmount': serializer.toJson<double?>(creditAmount),
      'discountType': serializer.toJson<String?>(discountType),
      'discountAmount': serializer.toJson<double?>(discountAmount),
      'customerCode': serializer.toJson<String>(customerCode),
      'status': serializer.toJson<String>(status),
      'isUpload': serializer.toJson<bool>(isUpload),
      'operator': serializer.toJson<String>(operator),
      'cl': serializer.toJson<String?>(cl),
      'bc': serializer.toJson<String?>(bc),
      'latitude': serializer.toJson<String?>(latitude),
      'longitude': serializer.toJson<String?>(longitude),
      'storeCode': serializer.toJson<String>(storeCode),
      'refNo': serializer.toJson<String?>(refNo),
    };
  }

  TSLSumData copyWith({
    int? indexNo,
    String? slNo,
    String? slDate,
    String? invNo,
    double? totAmount,
    double? netAmount,
    Value<double?> returnTotal = const Value.absent(),
    Value<double?> cashAmount = const Value.absent(),
    Value<double?> chqAmount = const Value.absent(),
    Value<double?> creditAmount = const Value.absent(),
    Value<String?> discountType = const Value.absent(),
    Value<double?> discountAmount = const Value.absent(),
    String? customerCode,
    String? status,
    bool? isUpload,
    String? operator,
    Value<String?> cl = const Value.absent(),
    Value<String?> bc = const Value.absent(),
    Value<String?> latitude = const Value.absent(),
    Value<String?> longitude = const Value.absent(),
    String? storeCode,
    Value<String?> refNo = const Value.absent(),
  }) => TSLSumData(
    indexNo: indexNo ?? this.indexNo,
    slNo: slNo ?? this.slNo,
    slDate: slDate ?? this.slDate,
    invNo: invNo ?? this.invNo,
    totAmount: totAmount ?? this.totAmount,
    netAmount: netAmount ?? this.netAmount,
    returnTotal: returnTotal.present ? returnTotal.value : this.returnTotal,
    cashAmount: cashAmount.present ? cashAmount.value : this.cashAmount,
    chqAmount: chqAmount.present ? chqAmount.value : this.chqAmount,
    creditAmount: creditAmount.present ? creditAmount.value : this.creditAmount,
    discountType: discountType.present ? discountType.value : this.discountType,
    discountAmount: discountAmount.present
        ? discountAmount.value
        : this.discountAmount,
    customerCode: customerCode ?? this.customerCode,
    status: status ?? this.status,
    isUpload: isUpload ?? this.isUpload,
    operator: operator ?? this.operator,
    cl: cl.present ? cl.value : this.cl,
    bc: bc.present ? bc.value : this.bc,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    storeCode: storeCode ?? this.storeCode,
    refNo: refNo.present ? refNo.value : this.refNo,
  );
  TSLSumData copyWithCompanion(TSLSumCompanion data) {
    return TSLSumData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      slNo: data.slNo.present ? data.slNo.value : this.slNo,
      slDate: data.slDate.present ? data.slDate.value : this.slDate,
      invNo: data.invNo.present ? data.invNo.value : this.invNo,
      totAmount: data.totAmount.present ? data.totAmount.value : this.totAmount,
      netAmount: data.netAmount.present ? data.netAmount.value : this.netAmount,
      returnTotal: data.returnTotal.present
          ? data.returnTotal.value
          : this.returnTotal,
      cashAmount: data.cashAmount.present
          ? data.cashAmount.value
          : this.cashAmount,
      chqAmount: data.chqAmount.present ? data.chqAmount.value : this.chqAmount,
      creditAmount: data.creditAmount.present
          ? data.creditAmount.value
          : this.creditAmount,
      discountType: data.discountType.present
          ? data.discountType.value
          : this.discountType,
      discountAmount: data.discountAmount.present
          ? data.discountAmount.value
          : this.discountAmount,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      status: data.status.present ? data.status.value : this.status,
      isUpload: data.isUpload.present ? data.isUpload.value : this.isUpload,
      operator: data.operator.present ? data.operator.value : this.operator,
      cl: data.cl.present ? data.cl.value : this.cl,
      bc: data.bc.present ? data.bc.value : this.bc,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      storeCode: data.storeCode.present ? data.storeCode.value : this.storeCode,
      refNo: data.refNo.present ? data.refNo.value : this.refNo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TSLSumData(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('slDate: $slDate, ')
          ..write('invNo: $invNo, ')
          ..write('totAmount: $totAmount, ')
          ..write('netAmount: $netAmount, ')
          ..write('returnTotal: $returnTotal, ')
          ..write('cashAmount: $cashAmount, ')
          ..write('chqAmount: $chqAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('discountType: $discountType, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('customerCode: $customerCode, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('operator: $operator, ')
          ..write('cl: $cl, ')
          ..write('bc: $bc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('storeCode: $storeCode, ')
          ..write('refNo: $refNo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    indexNo,
    slNo,
    slDate,
    invNo,
    totAmount,
    netAmount,
    returnTotal,
    cashAmount,
    chqAmount,
    creditAmount,
    discountType,
    discountAmount,
    customerCode,
    status,
    isUpload,
    operator,
    cl,
    bc,
    latitude,
    longitude,
    storeCode,
    refNo,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TSLSumData &&
          other.indexNo == this.indexNo &&
          other.slNo == this.slNo &&
          other.slDate == this.slDate &&
          other.invNo == this.invNo &&
          other.totAmount == this.totAmount &&
          other.netAmount == this.netAmount &&
          other.returnTotal == this.returnTotal &&
          other.cashAmount == this.cashAmount &&
          other.chqAmount == this.chqAmount &&
          other.creditAmount == this.creditAmount &&
          other.discountType == this.discountType &&
          other.discountAmount == this.discountAmount &&
          other.customerCode == this.customerCode &&
          other.status == this.status &&
          other.isUpload == this.isUpload &&
          other.operator == this.operator &&
          other.cl == this.cl &&
          other.bc == this.bc &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.storeCode == this.storeCode &&
          other.refNo == this.refNo);
}

class TSLSumCompanion extends UpdateCompanion<TSLSumData> {
  final Value<int> indexNo;
  final Value<String> slNo;
  final Value<String> slDate;
  final Value<String> invNo;
  final Value<double> totAmount;
  final Value<double> netAmount;
  final Value<double?> returnTotal;
  final Value<double?> cashAmount;
  final Value<double?> chqAmount;
  final Value<double?> creditAmount;
  final Value<String?> discountType;
  final Value<double?> discountAmount;
  final Value<String> customerCode;
  final Value<String> status;
  final Value<bool> isUpload;
  final Value<String> operator;
  final Value<String?> cl;
  final Value<String?> bc;
  final Value<String?> latitude;
  final Value<String?> longitude;
  final Value<String> storeCode;
  final Value<String?> refNo;
  const TSLSumCompanion({
    this.indexNo = const Value.absent(),
    this.slNo = const Value.absent(),
    this.slDate = const Value.absent(),
    this.invNo = const Value.absent(),
    this.totAmount = const Value.absent(),
    this.netAmount = const Value.absent(),
    this.returnTotal = const Value.absent(),
    this.cashAmount = const Value.absent(),
    this.chqAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.discountType = const Value.absent(),
    this.discountAmount = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.operator = const Value.absent(),
    this.cl = const Value.absent(),
    this.bc = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.storeCode = const Value.absent(),
    this.refNo = const Value.absent(),
  });
  TSLSumCompanion.insert({
    this.indexNo = const Value.absent(),
    required String slNo,
    required String slDate,
    required String invNo,
    required double totAmount,
    required double netAmount,
    this.returnTotal = const Value.absent(),
    this.cashAmount = const Value.absent(),
    this.chqAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.discountType = const Value.absent(),
    this.discountAmount = const Value.absent(),
    required String customerCode,
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    required String operator,
    this.cl = const Value.absent(),
    this.bc = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    required String storeCode,
    this.refNo = const Value.absent(),
  }) : slNo = Value(slNo),
       slDate = Value(slDate),
       invNo = Value(invNo),
       totAmount = Value(totAmount),
       netAmount = Value(netAmount),
       customerCode = Value(customerCode),
       operator = Value(operator),
       storeCode = Value(storeCode);
  static Insertable<TSLSumData> custom({
    Expression<int>? indexNo,
    Expression<String>? slNo,
    Expression<String>? slDate,
    Expression<String>? invNo,
    Expression<double>? totAmount,
    Expression<double>? netAmount,
    Expression<double>? returnTotal,
    Expression<double>? cashAmount,
    Expression<double>? chqAmount,
    Expression<double>? creditAmount,
    Expression<String>? discountType,
    Expression<double>? discountAmount,
    Expression<String>? customerCode,
    Expression<String>? status,
    Expression<bool>? isUpload,
    Expression<String>? operator,
    Expression<String>? cl,
    Expression<String>? bc,
    Expression<String>? latitude,
    Expression<String>? longitude,
    Expression<String>? storeCode,
    Expression<String>? refNo,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (slNo != null) 'sl_no': slNo,
      if (slDate != null) 'sl_date': slDate,
      if (invNo != null) 'inv_no': invNo,
      if (totAmount != null) 'tot_amount': totAmount,
      if (netAmount != null) 'net_amount': netAmount,
      if (returnTotal != null) 'return_total': returnTotal,
      if (cashAmount != null) 'cash_amount': cashAmount,
      if (chqAmount != null) 'chq_amount': chqAmount,
      if (creditAmount != null) 'credit_amount': creditAmount,
      if (discountType != null) 'discount_type': discountType,
      if (discountAmount != null) 'discount_amount': discountAmount,
      if (customerCode != null) 'customer_code': customerCode,
      if (status != null) 'status': status,
      if (isUpload != null) 'is_upload': isUpload,
      if (operator != null) 'operator': operator,
      if (cl != null) 'cl': cl,
      if (bc != null) 'bc': bc,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (storeCode != null) 'store_code': storeCode,
      if (refNo != null) 'ref_no': refNo,
    });
  }

  TSLSumCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? slNo,
    Value<String>? slDate,
    Value<String>? invNo,
    Value<double>? totAmount,
    Value<double>? netAmount,
    Value<double?>? returnTotal,
    Value<double?>? cashAmount,
    Value<double?>? chqAmount,
    Value<double?>? creditAmount,
    Value<String?>? discountType,
    Value<double?>? discountAmount,
    Value<String>? customerCode,
    Value<String>? status,
    Value<bool>? isUpload,
    Value<String>? operator,
    Value<String?>? cl,
    Value<String?>? bc,
    Value<String?>? latitude,
    Value<String?>? longitude,
    Value<String>? storeCode,
    Value<String?>? refNo,
  }) {
    return TSLSumCompanion(
      indexNo: indexNo ?? this.indexNo,
      slNo: slNo ?? this.slNo,
      slDate: slDate ?? this.slDate,
      invNo: invNo ?? this.invNo,
      totAmount: totAmount ?? this.totAmount,
      netAmount: netAmount ?? this.netAmount,
      returnTotal: returnTotal ?? this.returnTotal,
      cashAmount: cashAmount ?? this.cashAmount,
      chqAmount: chqAmount ?? this.chqAmount,
      creditAmount: creditAmount ?? this.creditAmount,
      discountType: discountType ?? this.discountType,
      discountAmount: discountAmount ?? this.discountAmount,
      customerCode: customerCode ?? this.customerCode,
      status: status ?? this.status,
      isUpload: isUpload ?? this.isUpload,
      operator: operator ?? this.operator,
      cl: cl ?? this.cl,
      bc: bc ?? this.bc,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      storeCode: storeCode ?? this.storeCode,
      refNo: refNo ?? this.refNo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (slNo.present) {
      map['sl_no'] = Variable<String>(slNo.value);
    }
    if (slDate.present) {
      map['sl_date'] = Variable<String>(slDate.value);
    }
    if (invNo.present) {
      map['inv_no'] = Variable<String>(invNo.value);
    }
    if (totAmount.present) {
      map['tot_amount'] = Variable<double>(totAmount.value);
    }
    if (netAmount.present) {
      map['net_amount'] = Variable<double>(netAmount.value);
    }
    if (returnTotal.present) {
      map['return_total'] = Variable<double>(returnTotal.value);
    }
    if (cashAmount.present) {
      map['cash_amount'] = Variable<double>(cashAmount.value);
    }
    if (chqAmount.present) {
      map['chq_amount'] = Variable<double>(chqAmount.value);
    }
    if (creditAmount.present) {
      map['credit_amount'] = Variable<double>(creditAmount.value);
    }
    if (discountType.present) {
      map['discount_type'] = Variable<String>(discountType.value);
    }
    if (discountAmount.present) {
      map['discount_amount'] = Variable<double>(discountAmount.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isUpload.present) {
      map['is_upload'] = Variable<bool>(isUpload.value);
    }
    if (operator.present) {
      map['operator'] = Variable<String>(operator.value);
    }
    if (cl.present) {
      map['cl'] = Variable<String>(cl.value);
    }
    if (bc.present) {
      map['bc'] = Variable<String>(bc.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<String>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<String>(longitude.value);
    }
    if (storeCode.present) {
      map['store_code'] = Variable<String>(storeCode.value);
    }
    if (refNo.present) {
      map['ref_no'] = Variable<String>(refNo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TSLSumCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('slDate: $slDate, ')
          ..write('invNo: $invNo, ')
          ..write('totAmount: $totAmount, ')
          ..write('netAmount: $netAmount, ')
          ..write('returnTotal: $returnTotal, ')
          ..write('cashAmount: $cashAmount, ')
          ..write('chqAmount: $chqAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('discountType: $discountType, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('customerCode: $customerCode, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('operator: $operator, ')
          ..write('cl: $cl, ')
          ..write('bc: $bc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('storeCode: $storeCode, ')
          ..write('refNo: $refNo')
          ..write(')'))
        .toString();
  }
}

class $TSLSumTempTable extends TSLSumTemp
    with TableInfo<$TSLSumTempTable, TSLSumTempData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TSLSumTempTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _slNoMeta = const VerificationMeta('slNo');
  @override
  late final GeneratedColumn<String> slNo = GeneratedColumn<String>(
    'sl_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slDateMeta = const VerificationMeta('slDate');
  @override
  late final GeneratedColumn<String> slDate = GeneratedColumn<String>(
    'sl_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invNoMeta = const VerificationMeta('invNo');
  @override
  late final GeneratedColumn<String> invNo = GeneratedColumn<String>(
    'inv_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totAmountMeta = const VerificationMeta(
    'totAmount',
  );
  @override
  late final GeneratedColumn<double> totAmount = GeneratedColumn<double>(
    'tot_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netAmountMeta = const VerificationMeta(
    'netAmount',
  );
  @override
  late final GeneratedColumn<double> netAmount = GeneratedColumn<double>(
    'net_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _returnTotalMeta = const VerificationMeta(
    'returnTotal',
  );
  @override
  late final GeneratedColumn<double> returnTotal = GeneratedColumn<double>(
    'return_total',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cashAmountMeta = const VerificationMeta(
    'cashAmount',
  );
  @override
  late final GeneratedColumn<double> cashAmount = GeneratedColumn<double>(
    'cash_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chqAmountMeta = const VerificationMeta(
    'chqAmount',
  );
  @override
  late final GeneratedColumn<double> chqAmount = GeneratedColumn<double>(
    'chq_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creditAmountMeta = const VerificationMeta(
    'creditAmount',
  );
  @override
  late final GeneratedColumn<double> creditAmount = GeneratedColumn<double>(
    'credit_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountTypeMeta = const VerificationMeta(
    'discountType',
  );
  @override
  late final GeneratedColumn<String> discountType = GeneratedColumn<String>(
    'discount_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountAmountMeta = const VerificationMeta(
    'discountAmount',
  );
  @override
  late final GeneratedColumn<double> discountAmount = GeneratedColumn<double>(
    'discount_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isUploadMeta = const VerificationMeta(
    'isUpload',
  );
  @override
  late final GeneratedColumn<bool> isUpload = GeneratedColumn<bool>(
    'is_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _operatorMeta = const VerificationMeta(
    'operator',
  );
  @override
  late final GeneratedColumn<String> operator = GeneratedColumn<String>(
    'operator',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clMeta = const VerificationMeta('cl');
  @override
  late final GeneratedColumn<String> cl = GeneratedColumn<String>(
    'cl',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bcMeta = const VerificationMeta('bc');
  @override
  late final GeneratedColumn<String> bc = GeneratedColumn<String>(
    'bc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<String> latitude = GeneratedColumn<String>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<String> longitude = GeneratedColumn<String>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storeCodeMeta = const VerificationMeta(
    'storeCode',
  );
  @override
  late final GeneratedColumn<String> storeCode = GeneratedColumn<String>(
    'store_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refNoMeta = const VerificationMeta('refNo');
  @override
  late final GeneratedColumn<String> refNo = GeneratedColumn<String>(
    'ref_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    slNo,
    slDate,
    invNo,
    totAmount,
    netAmount,
    returnTotal,
    cashAmount,
    chqAmount,
    creditAmount,
    discountType,
    discountAmount,
    customerCode,
    status,
    isUpload,
    operator,
    cl,
    bc,
    latitude,
    longitude,
    storeCode,
    refNo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 't_sl_sum_temp';
  @override
  VerificationContext validateIntegrity(
    Insertable<TSLSumTempData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('sl_no')) {
      context.handle(
        _slNoMeta,
        slNo.isAcceptableOrUnknown(data['sl_no']!, _slNoMeta),
      );
    } else if (isInserting) {
      context.missing(_slNoMeta);
    }
    if (data.containsKey('sl_date')) {
      context.handle(
        _slDateMeta,
        slDate.isAcceptableOrUnknown(data['sl_date']!, _slDateMeta),
      );
    } else if (isInserting) {
      context.missing(_slDateMeta);
    }
    if (data.containsKey('inv_no')) {
      context.handle(
        _invNoMeta,
        invNo.isAcceptableOrUnknown(data['inv_no']!, _invNoMeta),
      );
    } else if (isInserting) {
      context.missing(_invNoMeta);
    }
    if (data.containsKey('tot_amount')) {
      context.handle(
        _totAmountMeta,
        totAmount.isAcceptableOrUnknown(data['tot_amount']!, _totAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_totAmountMeta);
    }
    if (data.containsKey('net_amount')) {
      context.handle(
        _netAmountMeta,
        netAmount.isAcceptableOrUnknown(data['net_amount']!, _netAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_netAmountMeta);
    }
    if (data.containsKey('return_total')) {
      context.handle(
        _returnTotalMeta,
        returnTotal.isAcceptableOrUnknown(
          data['return_total']!,
          _returnTotalMeta,
        ),
      );
    }
    if (data.containsKey('cash_amount')) {
      context.handle(
        _cashAmountMeta,
        cashAmount.isAcceptableOrUnknown(data['cash_amount']!, _cashAmountMeta),
      );
    }
    if (data.containsKey('chq_amount')) {
      context.handle(
        _chqAmountMeta,
        chqAmount.isAcceptableOrUnknown(data['chq_amount']!, _chqAmountMeta),
      );
    }
    if (data.containsKey('credit_amount')) {
      context.handle(
        _creditAmountMeta,
        creditAmount.isAcceptableOrUnknown(
          data['credit_amount']!,
          _creditAmountMeta,
        ),
      );
    }
    if (data.containsKey('discount_type')) {
      context.handle(
        _discountTypeMeta,
        discountType.isAcceptableOrUnknown(
          data['discount_type']!,
          _discountTypeMeta,
        ),
      );
    }
    if (data.containsKey('discount_amount')) {
      context.handle(
        _discountAmountMeta,
        discountAmount.isAcceptableOrUnknown(
          data['discount_amount']!,
          _discountAmountMeta,
        ),
      );
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerCodeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('is_upload')) {
      context.handle(
        _isUploadMeta,
        isUpload.isAcceptableOrUnknown(data['is_upload']!, _isUploadMeta),
      );
    }
    if (data.containsKey('operator')) {
      context.handle(
        _operatorMeta,
        operator.isAcceptableOrUnknown(data['operator']!, _operatorMeta),
      );
    } else if (isInserting) {
      context.missing(_operatorMeta);
    }
    if (data.containsKey('cl')) {
      context.handle(_clMeta, cl.isAcceptableOrUnknown(data['cl']!, _clMeta));
    }
    if (data.containsKey('bc')) {
      context.handle(_bcMeta, bc.isAcceptableOrUnknown(data['bc']!, _bcMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('store_code')) {
      context.handle(
        _storeCodeMeta,
        storeCode.isAcceptableOrUnknown(data['store_code']!, _storeCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_storeCodeMeta);
    }
    if (data.containsKey('ref_no')) {
      context.handle(
        _refNoMeta,
        refNo.isAcceptableOrUnknown(data['ref_no']!, _refNoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  TSLSumTempData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TSLSumTempData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      slNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sl_no'],
      )!,
      slDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sl_date'],
      )!,
      invNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inv_no'],
      )!,
      totAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tot_amount'],
      )!,
      netAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_amount'],
      )!,
      returnTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}return_total'],
      ),
      cashAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cash_amount'],
      ),
      chqAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}chq_amount'],
      ),
      creditAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_amount'],
      ),
      discountType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discount_type'],
      ),
      discountAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount_amount'],
      ),
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      isUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upload'],
      )!,
      operator: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator'],
      )!,
      cl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cl'],
      ),
      bc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bc'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}longitude'],
      ),
      storeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_code'],
      )!,
      refNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_no'],
      ),
    );
  }

  @override
  $TSLSumTempTable createAlias(String alias) {
    return $TSLSumTempTable(attachedDatabase, alias);
  }
}

class TSLSumTempData extends DataClass implements Insertable<TSLSumTempData> {
  final int indexNo;
  final String slNo;
  final String slDate;
  final String invNo;
  final double totAmount;
  final double netAmount;
  final double? returnTotal;
  final double? cashAmount;
  final double? chqAmount;
  final double? creditAmount;
  final String? discountType;
  final double? discountAmount;
  final String customerCode;
  final String status;
  final bool isUpload;
  final String operator;
  final String? cl;
  final String? bc;
  final String? latitude;
  final String? longitude;
  final String storeCode;
  final String? refNo;
  const TSLSumTempData({
    required this.indexNo,
    required this.slNo,
    required this.slDate,
    required this.invNo,
    required this.totAmount,
    required this.netAmount,
    this.returnTotal,
    this.cashAmount,
    this.chqAmount,
    this.creditAmount,
    this.discountType,
    this.discountAmount,
    required this.customerCode,
    required this.status,
    required this.isUpload,
    required this.operator,
    this.cl,
    this.bc,
    this.latitude,
    this.longitude,
    required this.storeCode,
    this.refNo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['sl_no'] = Variable<String>(slNo);
    map['sl_date'] = Variable<String>(slDate);
    map['inv_no'] = Variable<String>(invNo);
    map['tot_amount'] = Variable<double>(totAmount);
    map['net_amount'] = Variable<double>(netAmount);
    if (!nullToAbsent || returnTotal != null) {
      map['return_total'] = Variable<double>(returnTotal);
    }
    if (!nullToAbsent || cashAmount != null) {
      map['cash_amount'] = Variable<double>(cashAmount);
    }
    if (!nullToAbsent || chqAmount != null) {
      map['chq_amount'] = Variable<double>(chqAmount);
    }
    if (!nullToAbsent || creditAmount != null) {
      map['credit_amount'] = Variable<double>(creditAmount);
    }
    if (!nullToAbsent || discountType != null) {
      map['discount_type'] = Variable<String>(discountType);
    }
    if (!nullToAbsent || discountAmount != null) {
      map['discount_amount'] = Variable<double>(discountAmount);
    }
    map['customer_code'] = Variable<String>(customerCode);
    map['status'] = Variable<String>(status);
    map['is_upload'] = Variable<bool>(isUpload);
    map['operator'] = Variable<String>(operator);
    if (!nullToAbsent || cl != null) {
      map['cl'] = Variable<String>(cl);
    }
    if (!nullToAbsent || bc != null) {
      map['bc'] = Variable<String>(bc);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<String>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<String>(longitude);
    }
    map['store_code'] = Variable<String>(storeCode);
    if (!nullToAbsent || refNo != null) {
      map['ref_no'] = Variable<String>(refNo);
    }
    return map;
  }

  TSLSumTempCompanion toCompanion(bool nullToAbsent) {
    return TSLSumTempCompanion(
      indexNo: Value(indexNo),
      slNo: Value(slNo),
      slDate: Value(slDate),
      invNo: Value(invNo),
      totAmount: Value(totAmount),
      netAmount: Value(netAmount),
      returnTotal: returnTotal == null && nullToAbsent
          ? const Value.absent()
          : Value(returnTotal),
      cashAmount: cashAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(cashAmount),
      chqAmount: chqAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(chqAmount),
      creditAmount: creditAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(creditAmount),
      discountType: discountType == null && nullToAbsent
          ? const Value.absent()
          : Value(discountType),
      discountAmount: discountAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(discountAmount),
      customerCode: Value(customerCode),
      status: Value(status),
      isUpload: Value(isUpload),
      operator: Value(operator),
      cl: cl == null && nullToAbsent ? const Value.absent() : Value(cl),
      bc: bc == null && nullToAbsent ? const Value.absent() : Value(bc),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      storeCode: Value(storeCode),
      refNo: refNo == null && nullToAbsent
          ? const Value.absent()
          : Value(refNo),
    );
  }

  factory TSLSumTempData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TSLSumTempData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      slNo: serializer.fromJson<String>(json['slNo']),
      slDate: serializer.fromJson<String>(json['slDate']),
      invNo: serializer.fromJson<String>(json['invNo']),
      totAmount: serializer.fromJson<double>(json['totAmount']),
      netAmount: serializer.fromJson<double>(json['netAmount']),
      returnTotal: serializer.fromJson<double?>(json['returnTotal']),
      cashAmount: serializer.fromJson<double?>(json['cashAmount']),
      chqAmount: serializer.fromJson<double?>(json['chqAmount']),
      creditAmount: serializer.fromJson<double?>(json['creditAmount']),
      discountType: serializer.fromJson<String?>(json['discountType']),
      discountAmount: serializer.fromJson<double?>(json['discountAmount']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      status: serializer.fromJson<String>(json['status']),
      isUpload: serializer.fromJson<bool>(json['isUpload']),
      operator: serializer.fromJson<String>(json['operator']),
      cl: serializer.fromJson<String?>(json['cl']),
      bc: serializer.fromJson<String?>(json['bc']),
      latitude: serializer.fromJson<String?>(json['latitude']),
      longitude: serializer.fromJson<String?>(json['longitude']),
      storeCode: serializer.fromJson<String>(json['storeCode']),
      refNo: serializer.fromJson<String?>(json['refNo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'slNo': serializer.toJson<String>(slNo),
      'slDate': serializer.toJson<String>(slDate),
      'invNo': serializer.toJson<String>(invNo),
      'totAmount': serializer.toJson<double>(totAmount),
      'netAmount': serializer.toJson<double>(netAmount),
      'returnTotal': serializer.toJson<double?>(returnTotal),
      'cashAmount': serializer.toJson<double?>(cashAmount),
      'chqAmount': serializer.toJson<double?>(chqAmount),
      'creditAmount': serializer.toJson<double?>(creditAmount),
      'discountType': serializer.toJson<String?>(discountType),
      'discountAmount': serializer.toJson<double?>(discountAmount),
      'customerCode': serializer.toJson<String>(customerCode),
      'status': serializer.toJson<String>(status),
      'isUpload': serializer.toJson<bool>(isUpload),
      'operator': serializer.toJson<String>(operator),
      'cl': serializer.toJson<String?>(cl),
      'bc': serializer.toJson<String?>(bc),
      'latitude': serializer.toJson<String?>(latitude),
      'longitude': serializer.toJson<String?>(longitude),
      'storeCode': serializer.toJson<String>(storeCode),
      'refNo': serializer.toJson<String?>(refNo),
    };
  }

  TSLSumTempData copyWith({
    int? indexNo,
    String? slNo,
    String? slDate,
    String? invNo,
    double? totAmount,
    double? netAmount,
    Value<double?> returnTotal = const Value.absent(),
    Value<double?> cashAmount = const Value.absent(),
    Value<double?> chqAmount = const Value.absent(),
    Value<double?> creditAmount = const Value.absent(),
    Value<String?> discountType = const Value.absent(),
    Value<double?> discountAmount = const Value.absent(),
    String? customerCode,
    String? status,
    bool? isUpload,
    String? operator,
    Value<String?> cl = const Value.absent(),
    Value<String?> bc = const Value.absent(),
    Value<String?> latitude = const Value.absent(),
    Value<String?> longitude = const Value.absent(),
    String? storeCode,
    Value<String?> refNo = const Value.absent(),
  }) => TSLSumTempData(
    indexNo: indexNo ?? this.indexNo,
    slNo: slNo ?? this.slNo,
    slDate: slDate ?? this.slDate,
    invNo: invNo ?? this.invNo,
    totAmount: totAmount ?? this.totAmount,
    netAmount: netAmount ?? this.netAmount,
    returnTotal: returnTotal.present ? returnTotal.value : this.returnTotal,
    cashAmount: cashAmount.present ? cashAmount.value : this.cashAmount,
    chqAmount: chqAmount.present ? chqAmount.value : this.chqAmount,
    creditAmount: creditAmount.present ? creditAmount.value : this.creditAmount,
    discountType: discountType.present ? discountType.value : this.discountType,
    discountAmount: discountAmount.present
        ? discountAmount.value
        : this.discountAmount,
    customerCode: customerCode ?? this.customerCode,
    status: status ?? this.status,
    isUpload: isUpload ?? this.isUpload,
    operator: operator ?? this.operator,
    cl: cl.present ? cl.value : this.cl,
    bc: bc.present ? bc.value : this.bc,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    storeCode: storeCode ?? this.storeCode,
    refNo: refNo.present ? refNo.value : this.refNo,
  );
  TSLSumTempData copyWithCompanion(TSLSumTempCompanion data) {
    return TSLSumTempData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      slNo: data.slNo.present ? data.slNo.value : this.slNo,
      slDate: data.slDate.present ? data.slDate.value : this.slDate,
      invNo: data.invNo.present ? data.invNo.value : this.invNo,
      totAmount: data.totAmount.present ? data.totAmount.value : this.totAmount,
      netAmount: data.netAmount.present ? data.netAmount.value : this.netAmount,
      returnTotal: data.returnTotal.present
          ? data.returnTotal.value
          : this.returnTotal,
      cashAmount: data.cashAmount.present
          ? data.cashAmount.value
          : this.cashAmount,
      chqAmount: data.chqAmount.present ? data.chqAmount.value : this.chqAmount,
      creditAmount: data.creditAmount.present
          ? data.creditAmount.value
          : this.creditAmount,
      discountType: data.discountType.present
          ? data.discountType.value
          : this.discountType,
      discountAmount: data.discountAmount.present
          ? data.discountAmount.value
          : this.discountAmount,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      status: data.status.present ? data.status.value : this.status,
      isUpload: data.isUpload.present ? data.isUpload.value : this.isUpload,
      operator: data.operator.present ? data.operator.value : this.operator,
      cl: data.cl.present ? data.cl.value : this.cl,
      bc: data.bc.present ? data.bc.value : this.bc,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      storeCode: data.storeCode.present ? data.storeCode.value : this.storeCode,
      refNo: data.refNo.present ? data.refNo.value : this.refNo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TSLSumTempData(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('slDate: $slDate, ')
          ..write('invNo: $invNo, ')
          ..write('totAmount: $totAmount, ')
          ..write('netAmount: $netAmount, ')
          ..write('returnTotal: $returnTotal, ')
          ..write('cashAmount: $cashAmount, ')
          ..write('chqAmount: $chqAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('discountType: $discountType, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('customerCode: $customerCode, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('operator: $operator, ')
          ..write('cl: $cl, ')
          ..write('bc: $bc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('storeCode: $storeCode, ')
          ..write('refNo: $refNo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    indexNo,
    slNo,
    slDate,
    invNo,
    totAmount,
    netAmount,
    returnTotal,
    cashAmount,
    chqAmount,
    creditAmount,
    discountType,
    discountAmount,
    customerCode,
    status,
    isUpload,
    operator,
    cl,
    bc,
    latitude,
    longitude,
    storeCode,
    refNo,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TSLSumTempData &&
          other.indexNo == this.indexNo &&
          other.slNo == this.slNo &&
          other.slDate == this.slDate &&
          other.invNo == this.invNo &&
          other.totAmount == this.totAmount &&
          other.netAmount == this.netAmount &&
          other.returnTotal == this.returnTotal &&
          other.cashAmount == this.cashAmount &&
          other.chqAmount == this.chqAmount &&
          other.creditAmount == this.creditAmount &&
          other.discountType == this.discountType &&
          other.discountAmount == this.discountAmount &&
          other.customerCode == this.customerCode &&
          other.status == this.status &&
          other.isUpload == this.isUpload &&
          other.operator == this.operator &&
          other.cl == this.cl &&
          other.bc == this.bc &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.storeCode == this.storeCode &&
          other.refNo == this.refNo);
}

class TSLSumTempCompanion extends UpdateCompanion<TSLSumTempData> {
  final Value<int> indexNo;
  final Value<String> slNo;
  final Value<String> slDate;
  final Value<String> invNo;
  final Value<double> totAmount;
  final Value<double> netAmount;
  final Value<double?> returnTotal;
  final Value<double?> cashAmount;
  final Value<double?> chqAmount;
  final Value<double?> creditAmount;
  final Value<String?> discountType;
  final Value<double?> discountAmount;
  final Value<String> customerCode;
  final Value<String> status;
  final Value<bool> isUpload;
  final Value<String> operator;
  final Value<String?> cl;
  final Value<String?> bc;
  final Value<String?> latitude;
  final Value<String?> longitude;
  final Value<String> storeCode;
  final Value<String?> refNo;
  const TSLSumTempCompanion({
    this.indexNo = const Value.absent(),
    this.slNo = const Value.absent(),
    this.slDate = const Value.absent(),
    this.invNo = const Value.absent(),
    this.totAmount = const Value.absent(),
    this.netAmount = const Value.absent(),
    this.returnTotal = const Value.absent(),
    this.cashAmount = const Value.absent(),
    this.chqAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.discountType = const Value.absent(),
    this.discountAmount = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.operator = const Value.absent(),
    this.cl = const Value.absent(),
    this.bc = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.storeCode = const Value.absent(),
    this.refNo = const Value.absent(),
  });
  TSLSumTempCompanion.insert({
    this.indexNo = const Value.absent(),
    required String slNo,
    required String slDate,
    required String invNo,
    required double totAmount,
    required double netAmount,
    this.returnTotal = const Value.absent(),
    this.cashAmount = const Value.absent(),
    this.chqAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.discountType = const Value.absent(),
    this.discountAmount = const Value.absent(),
    required String customerCode,
    required String status,
    this.isUpload = const Value.absent(),
    required String operator,
    this.cl = const Value.absent(),
    this.bc = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    required String storeCode,
    this.refNo = const Value.absent(),
  }) : slNo = Value(slNo),
       slDate = Value(slDate),
       invNo = Value(invNo),
       totAmount = Value(totAmount),
       netAmount = Value(netAmount),
       customerCode = Value(customerCode),
       status = Value(status),
       operator = Value(operator),
       storeCode = Value(storeCode);
  static Insertable<TSLSumTempData> custom({
    Expression<int>? indexNo,
    Expression<String>? slNo,
    Expression<String>? slDate,
    Expression<String>? invNo,
    Expression<double>? totAmount,
    Expression<double>? netAmount,
    Expression<double>? returnTotal,
    Expression<double>? cashAmount,
    Expression<double>? chqAmount,
    Expression<double>? creditAmount,
    Expression<String>? discountType,
    Expression<double>? discountAmount,
    Expression<String>? customerCode,
    Expression<String>? status,
    Expression<bool>? isUpload,
    Expression<String>? operator,
    Expression<String>? cl,
    Expression<String>? bc,
    Expression<String>? latitude,
    Expression<String>? longitude,
    Expression<String>? storeCode,
    Expression<String>? refNo,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (slNo != null) 'sl_no': slNo,
      if (slDate != null) 'sl_date': slDate,
      if (invNo != null) 'inv_no': invNo,
      if (totAmount != null) 'tot_amount': totAmount,
      if (netAmount != null) 'net_amount': netAmount,
      if (returnTotal != null) 'return_total': returnTotal,
      if (cashAmount != null) 'cash_amount': cashAmount,
      if (chqAmount != null) 'chq_amount': chqAmount,
      if (creditAmount != null) 'credit_amount': creditAmount,
      if (discountType != null) 'discount_type': discountType,
      if (discountAmount != null) 'discount_amount': discountAmount,
      if (customerCode != null) 'customer_code': customerCode,
      if (status != null) 'status': status,
      if (isUpload != null) 'is_upload': isUpload,
      if (operator != null) 'operator': operator,
      if (cl != null) 'cl': cl,
      if (bc != null) 'bc': bc,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (storeCode != null) 'store_code': storeCode,
      if (refNo != null) 'ref_no': refNo,
    });
  }

  TSLSumTempCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? slNo,
    Value<String>? slDate,
    Value<String>? invNo,
    Value<double>? totAmount,
    Value<double>? netAmount,
    Value<double?>? returnTotal,
    Value<double?>? cashAmount,
    Value<double?>? chqAmount,
    Value<double?>? creditAmount,
    Value<String?>? discountType,
    Value<double?>? discountAmount,
    Value<String>? customerCode,
    Value<String>? status,
    Value<bool>? isUpload,
    Value<String>? operator,
    Value<String?>? cl,
    Value<String?>? bc,
    Value<String?>? latitude,
    Value<String?>? longitude,
    Value<String>? storeCode,
    Value<String?>? refNo,
  }) {
    return TSLSumTempCompanion(
      indexNo: indexNo ?? this.indexNo,
      slNo: slNo ?? this.slNo,
      slDate: slDate ?? this.slDate,
      invNo: invNo ?? this.invNo,
      totAmount: totAmount ?? this.totAmount,
      netAmount: netAmount ?? this.netAmount,
      returnTotal: returnTotal ?? this.returnTotal,
      cashAmount: cashAmount ?? this.cashAmount,
      chqAmount: chqAmount ?? this.chqAmount,
      creditAmount: creditAmount ?? this.creditAmount,
      discountType: discountType ?? this.discountType,
      discountAmount: discountAmount ?? this.discountAmount,
      customerCode: customerCode ?? this.customerCode,
      status: status ?? this.status,
      isUpload: isUpload ?? this.isUpload,
      operator: operator ?? this.operator,
      cl: cl ?? this.cl,
      bc: bc ?? this.bc,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      storeCode: storeCode ?? this.storeCode,
      refNo: refNo ?? this.refNo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (slNo.present) {
      map['sl_no'] = Variable<String>(slNo.value);
    }
    if (slDate.present) {
      map['sl_date'] = Variable<String>(slDate.value);
    }
    if (invNo.present) {
      map['inv_no'] = Variable<String>(invNo.value);
    }
    if (totAmount.present) {
      map['tot_amount'] = Variable<double>(totAmount.value);
    }
    if (netAmount.present) {
      map['net_amount'] = Variable<double>(netAmount.value);
    }
    if (returnTotal.present) {
      map['return_total'] = Variable<double>(returnTotal.value);
    }
    if (cashAmount.present) {
      map['cash_amount'] = Variable<double>(cashAmount.value);
    }
    if (chqAmount.present) {
      map['chq_amount'] = Variable<double>(chqAmount.value);
    }
    if (creditAmount.present) {
      map['credit_amount'] = Variable<double>(creditAmount.value);
    }
    if (discountType.present) {
      map['discount_type'] = Variable<String>(discountType.value);
    }
    if (discountAmount.present) {
      map['discount_amount'] = Variable<double>(discountAmount.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isUpload.present) {
      map['is_upload'] = Variable<bool>(isUpload.value);
    }
    if (operator.present) {
      map['operator'] = Variable<String>(operator.value);
    }
    if (cl.present) {
      map['cl'] = Variable<String>(cl.value);
    }
    if (bc.present) {
      map['bc'] = Variable<String>(bc.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<String>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<String>(longitude.value);
    }
    if (storeCode.present) {
      map['store_code'] = Variable<String>(storeCode.value);
    }
    if (refNo.present) {
      map['ref_no'] = Variable<String>(refNo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TSLSumTempCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('slDate: $slDate, ')
          ..write('invNo: $invNo, ')
          ..write('totAmount: $totAmount, ')
          ..write('netAmount: $netAmount, ')
          ..write('returnTotal: $returnTotal, ')
          ..write('cashAmount: $cashAmount, ')
          ..write('chqAmount: $chqAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('discountType: $discountType, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('customerCode: $customerCode, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('operator: $operator, ')
          ..write('cl: $cl, ')
          ..write('bc: $bc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('storeCode: $storeCode, ')
          ..write('refNo: $refNo')
          ..write(')'))
        .toString();
  }
}

class $TSLSalesDetailTable extends TSLSalesDetail
    with TableInfo<$TSLSalesDetailTable, TSLSalesDetailData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TSLSalesDetailTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _slNoMeta = const VerificationMeta('slNo');
  @override
  late final GeneratedColumn<String> slNo = GeneratedColumn<String>(
    'sl_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemCodeMeta = const VerificationMeta(
    'itemCode',
  );
  @override
  late final GeneratedColumn<String> itemCode = GeneratedColumn<String>(
    'item_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storeCodeMeta = const VerificationMeta(
    'storeCode',
  );
  @override
  late final GeneratedColumn<String> storeCode = GeneratedColumn<String>(
    'store_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batchNoMeta = const VerificationMeta(
    'batchNo',
  );
  @override
  late final GeneratedColumn<String> batchNo = GeneratedColumn<String>(
    'batch_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _salesPriceMeta = const VerificationMeta(
    'salesPrice',
  );
  @override
  late final GeneratedColumn<double> salesPrice = GeneratedColumn<double>(
    'sales_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxPriceMeta = const VerificationMeta(
    'maxPrice',
  );
  @override
  late final GeneratedColumn<double> maxPrice = GeneratedColumn<double>(
    'max_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountMeta = const VerificationMeta(
    'discount',
  );
  @override
  late final GeneratedColumn<double> discount = GeneratedColumn<double>(
    'discount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _disAmountMeta = const VerificationMeta(
    'disAmount',
  );
  @override
  late final GeneratedColumn<double> disAmount = GeneratedColumn<double>(
    'dis_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isUploadMeta = const VerificationMeta(
    'isUpload',
  );
  @override
  late final GeneratedColumn<bool> isUpload = GeneratedColumn<bool>(
    'is_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isReturnMeta = const VerificationMeta(
    'isReturn',
  );
  @override
  late final GeneratedColumn<bool> isReturn = GeneratedColumn<bool>(
    'is_return',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_return" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isFreeMeta = const VerificationMeta('isFree');
  @override
  late final GeneratedColumn<bool> isFree = GeneratedColumn<bool>(
    'is_free',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_free" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _freeQtyMeta = const VerificationMeta(
    'freeQty',
  );
  @override
  late final GeneratedColumn<double> freeQty = GeneratedColumn<double>(
    'free_qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _freeItemMeta = const VerificationMeta(
    'freeItem',
  );
  @override
  late final GeneratedColumn<String> freeItem = GeneratedColumn<String>(
    'free_item',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _returnQtyMeta = const VerificationMeta(
    'returnQty',
  );
  @override
  late final GeneratedColumn<int> returnQty = GeneratedColumn<int>(
    'return_qty',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _returnReasonMeta = const VerificationMeta(
    'returnReason',
  );
  @override
  late final GeneratedColumn<String> returnReason = GeneratedColumn<String>(
    'return_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    slNo,
    itemCode,
    storeCode,
    description,
    batchNo,
    salesPrice,
    maxPrice,
    discount,
    disAmount,
    qty,
    status,
    isUpload,
    isReturn,
    isFree,
    freeQty,
    freeItem,
    returnQty,
    returnReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 't_sl_det';
  @override
  VerificationContext validateIntegrity(
    Insertable<TSLSalesDetailData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('sl_no')) {
      context.handle(
        _slNoMeta,
        slNo.isAcceptableOrUnknown(data['sl_no']!, _slNoMeta),
      );
    } else if (isInserting) {
      context.missing(_slNoMeta);
    }
    if (data.containsKey('item_code')) {
      context.handle(
        _itemCodeMeta,
        itemCode.isAcceptableOrUnknown(data['item_code']!, _itemCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_itemCodeMeta);
    }
    if (data.containsKey('store_code')) {
      context.handle(
        _storeCodeMeta,
        storeCode.isAcceptableOrUnknown(data['store_code']!, _storeCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_storeCodeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('batch_no')) {
      context.handle(
        _batchNoMeta,
        batchNo.isAcceptableOrUnknown(data['batch_no']!, _batchNoMeta),
      );
    }
    if (data.containsKey('sales_price')) {
      context.handle(
        _salesPriceMeta,
        salesPrice.isAcceptableOrUnknown(data['sales_price']!, _salesPriceMeta),
      );
    }
    if (data.containsKey('max_price')) {
      context.handle(
        _maxPriceMeta,
        maxPrice.isAcceptableOrUnknown(data['max_price']!, _maxPriceMeta),
      );
    }
    if (data.containsKey('discount')) {
      context.handle(
        _discountMeta,
        discount.isAcceptableOrUnknown(data['discount']!, _discountMeta),
      );
    }
    if (data.containsKey('dis_amount')) {
      context.handle(
        _disAmountMeta,
        disAmount.isAcceptableOrUnknown(data['dis_amount']!, _disAmountMeta),
      );
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_upload')) {
      context.handle(
        _isUploadMeta,
        isUpload.isAcceptableOrUnknown(data['is_upload']!, _isUploadMeta),
      );
    }
    if (data.containsKey('is_return')) {
      context.handle(
        _isReturnMeta,
        isReturn.isAcceptableOrUnknown(data['is_return']!, _isReturnMeta),
      );
    }
    if (data.containsKey('is_free')) {
      context.handle(
        _isFreeMeta,
        isFree.isAcceptableOrUnknown(data['is_free']!, _isFreeMeta),
      );
    }
    if (data.containsKey('free_qty')) {
      context.handle(
        _freeQtyMeta,
        freeQty.isAcceptableOrUnknown(data['free_qty']!, _freeQtyMeta),
      );
    }
    if (data.containsKey('free_item')) {
      context.handle(
        _freeItemMeta,
        freeItem.isAcceptableOrUnknown(data['free_item']!, _freeItemMeta),
      );
    }
    if (data.containsKey('return_qty')) {
      context.handle(
        _returnQtyMeta,
        returnQty.isAcceptableOrUnknown(data['return_qty']!, _returnQtyMeta),
      );
    }
    if (data.containsKey('return_reason')) {
      context.handle(
        _returnReasonMeta,
        returnReason.isAcceptableOrUnknown(
          data['return_reason']!,
          _returnReasonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  TSLSalesDetailData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TSLSalesDetailData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      slNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sl_no'],
      )!,
      itemCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_code'],
      )!,
      storeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      batchNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_no'],
      ),
      salesPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sales_price'],
      ),
      maxPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_price'],
      ),
      discount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount'],
      ),
      disAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dis_amount'],
      ),
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      isUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upload'],
      )!,
      isReturn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_return'],
      )!,
      isFree: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_free'],
      )!,
      freeQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}free_qty'],
      ),
      freeItem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}free_item'],
      ),
      returnQty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}return_qty'],
      ),
      returnReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_reason'],
      ),
    );
  }

  @override
  $TSLSalesDetailTable createAlias(String alias) {
    return $TSLSalesDetailTable(attachedDatabase, alias);
  }
}

class TSLSalesDetailData extends DataClass
    implements Insertable<TSLSalesDetailData> {
  final int indexNo;
  final String slNo;
  final String itemCode;
  final String storeCode;
  final String? description;
  final String? batchNo;
  final double? salesPrice;
  final double? maxPrice;
  final double? discount;
  final double? disAmount;
  final double? qty;
  final String? status;
  final bool isUpload;
  final bool isReturn;
  final bool isFree;
  final double? freeQty;
  final String? freeItem;
  final int? returnQty;
  final String? returnReason;
  const TSLSalesDetailData({
    required this.indexNo,
    required this.slNo,
    required this.itemCode,
    required this.storeCode,
    this.description,
    this.batchNo,
    this.salesPrice,
    this.maxPrice,
    this.discount,
    this.disAmount,
    this.qty,
    this.status,
    required this.isUpload,
    required this.isReturn,
    required this.isFree,
    this.freeQty,
    this.freeItem,
    this.returnQty,
    this.returnReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['sl_no'] = Variable<String>(slNo);
    map['item_code'] = Variable<String>(itemCode);
    map['store_code'] = Variable<String>(storeCode);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || batchNo != null) {
      map['batch_no'] = Variable<String>(batchNo);
    }
    if (!nullToAbsent || salesPrice != null) {
      map['sales_price'] = Variable<double>(salesPrice);
    }
    if (!nullToAbsent || maxPrice != null) {
      map['max_price'] = Variable<double>(maxPrice);
    }
    if (!nullToAbsent || discount != null) {
      map['discount'] = Variable<double>(discount);
    }
    if (!nullToAbsent || disAmount != null) {
      map['dis_amount'] = Variable<double>(disAmount);
    }
    if (!nullToAbsent || qty != null) {
      map['qty'] = Variable<double>(qty);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    map['is_upload'] = Variable<bool>(isUpload);
    map['is_return'] = Variable<bool>(isReturn);
    map['is_free'] = Variable<bool>(isFree);
    if (!nullToAbsent || freeQty != null) {
      map['free_qty'] = Variable<double>(freeQty);
    }
    if (!nullToAbsent || freeItem != null) {
      map['free_item'] = Variable<String>(freeItem);
    }
    if (!nullToAbsent || returnQty != null) {
      map['return_qty'] = Variable<int>(returnQty);
    }
    if (!nullToAbsent || returnReason != null) {
      map['return_reason'] = Variable<String>(returnReason);
    }
    return map;
  }

  TSLSalesDetailCompanion toCompanion(bool nullToAbsent) {
    return TSLSalesDetailCompanion(
      indexNo: Value(indexNo),
      slNo: Value(slNo),
      itemCode: Value(itemCode),
      storeCode: Value(storeCode),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      batchNo: batchNo == null && nullToAbsent
          ? const Value.absent()
          : Value(batchNo),
      salesPrice: salesPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(salesPrice),
      maxPrice: maxPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(maxPrice),
      discount: discount == null && nullToAbsent
          ? const Value.absent()
          : Value(discount),
      disAmount: disAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(disAmount),
      qty: qty == null && nullToAbsent ? const Value.absent() : Value(qty),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      isUpload: Value(isUpload),
      isReturn: Value(isReturn),
      isFree: Value(isFree),
      freeQty: freeQty == null && nullToAbsent
          ? const Value.absent()
          : Value(freeQty),
      freeItem: freeItem == null && nullToAbsent
          ? const Value.absent()
          : Value(freeItem),
      returnQty: returnQty == null && nullToAbsent
          ? const Value.absent()
          : Value(returnQty),
      returnReason: returnReason == null && nullToAbsent
          ? const Value.absent()
          : Value(returnReason),
    );
  }

  factory TSLSalesDetailData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TSLSalesDetailData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      slNo: serializer.fromJson<String>(json['slNo']),
      itemCode: serializer.fromJson<String>(json['itemCode']),
      storeCode: serializer.fromJson<String>(json['storeCode']),
      description: serializer.fromJson<String?>(json['description']),
      batchNo: serializer.fromJson<String?>(json['batchNo']),
      salesPrice: serializer.fromJson<double?>(json['salesPrice']),
      maxPrice: serializer.fromJson<double?>(json['maxPrice']),
      discount: serializer.fromJson<double?>(json['discount']),
      disAmount: serializer.fromJson<double?>(json['disAmount']),
      qty: serializer.fromJson<double?>(json['qty']),
      status: serializer.fromJson<String?>(json['status']),
      isUpload: serializer.fromJson<bool>(json['isUpload']),
      isReturn: serializer.fromJson<bool>(json['isReturn']),
      isFree: serializer.fromJson<bool>(json['isFree']),
      freeQty: serializer.fromJson<double?>(json['freeQty']),
      freeItem: serializer.fromJson<String?>(json['freeItem']),
      returnQty: serializer.fromJson<int?>(json['returnQty']),
      returnReason: serializer.fromJson<String?>(json['returnReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'slNo': serializer.toJson<String>(slNo),
      'itemCode': serializer.toJson<String>(itemCode),
      'storeCode': serializer.toJson<String>(storeCode),
      'description': serializer.toJson<String?>(description),
      'batchNo': serializer.toJson<String?>(batchNo),
      'salesPrice': serializer.toJson<double?>(salesPrice),
      'maxPrice': serializer.toJson<double?>(maxPrice),
      'discount': serializer.toJson<double?>(discount),
      'disAmount': serializer.toJson<double?>(disAmount),
      'qty': serializer.toJson<double?>(qty),
      'status': serializer.toJson<String?>(status),
      'isUpload': serializer.toJson<bool>(isUpload),
      'isReturn': serializer.toJson<bool>(isReturn),
      'isFree': serializer.toJson<bool>(isFree),
      'freeQty': serializer.toJson<double?>(freeQty),
      'freeItem': serializer.toJson<String?>(freeItem),
      'returnQty': serializer.toJson<int?>(returnQty),
      'returnReason': serializer.toJson<String?>(returnReason),
    };
  }

  TSLSalesDetailData copyWith({
    int? indexNo,
    String? slNo,
    String? itemCode,
    String? storeCode,
    Value<String?> description = const Value.absent(),
    Value<String?> batchNo = const Value.absent(),
    Value<double?> salesPrice = const Value.absent(),
    Value<double?> maxPrice = const Value.absent(),
    Value<double?> discount = const Value.absent(),
    Value<double?> disAmount = const Value.absent(),
    Value<double?> qty = const Value.absent(),
    Value<String?> status = const Value.absent(),
    bool? isUpload,
    bool? isReturn,
    bool? isFree,
    Value<double?> freeQty = const Value.absent(),
    Value<String?> freeItem = const Value.absent(),
    Value<int?> returnQty = const Value.absent(),
    Value<String?> returnReason = const Value.absent(),
  }) => TSLSalesDetailData(
    indexNo: indexNo ?? this.indexNo,
    slNo: slNo ?? this.slNo,
    itemCode: itemCode ?? this.itemCode,
    storeCode: storeCode ?? this.storeCode,
    description: description.present ? description.value : this.description,
    batchNo: batchNo.present ? batchNo.value : this.batchNo,
    salesPrice: salesPrice.present ? salesPrice.value : this.salesPrice,
    maxPrice: maxPrice.present ? maxPrice.value : this.maxPrice,
    discount: discount.present ? discount.value : this.discount,
    disAmount: disAmount.present ? disAmount.value : this.disAmount,
    qty: qty.present ? qty.value : this.qty,
    status: status.present ? status.value : this.status,
    isUpload: isUpload ?? this.isUpload,
    isReturn: isReturn ?? this.isReturn,
    isFree: isFree ?? this.isFree,
    freeQty: freeQty.present ? freeQty.value : this.freeQty,
    freeItem: freeItem.present ? freeItem.value : this.freeItem,
    returnQty: returnQty.present ? returnQty.value : this.returnQty,
    returnReason: returnReason.present ? returnReason.value : this.returnReason,
  );
  TSLSalesDetailData copyWithCompanion(TSLSalesDetailCompanion data) {
    return TSLSalesDetailData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      slNo: data.slNo.present ? data.slNo.value : this.slNo,
      itemCode: data.itemCode.present ? data.itemCode.value : this.itemCode,
      storeCode: data.storeCode.present ? data.storeCode.value : this.storeCode,
      description: data.description.present
          ? data.description.value
          : this.description,
      batchNo: data.batchNo.present ? data.batchNo.value : this.batchNo,
      salesPrice: data.salesPrice.present
          ? data.salesPrice.value
          : this.salesPrice,
      maxPrice: data.maxPrice.present ? data.maxPrice.value : this.maxPrice,
      discount: data.discount.present ? data.discount.value : this.discount,
      disAmount: data.disAmount.present ? data.disAmount.value : this.disAmount,
      qty: data.qty.present ? data.qty.value : this.qty,
      status: data.status.present ? data.status.value : this.status,
      isUpload: data.isUpload.present ? data.isUpload.value : this.isUpload,
      isReturn: data.isReturn.present ? data.isReturn.value : this.isReturn,
      isFree: data.isFree.present ? data.isFree.value : this.isFree,
      freeQty: data.freeQty.present ? data.freeQty.value : this.freeQty,
      freeItem: data.freeItem.present ? data.freeItem.value : this.freeItem,
      returnQty: data.returnQty.present ? data.returnQty.value : this.returnQty,
      returnReason: data.returnReason.present
          ? data.returnReason.value
          : this.returnReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TSLSalesDetailData(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('itemCode: $itemCode, ')
          ..write('storeCode: $storeCode, ')
          ..write('description: $description, ')
          ..write('batchNo: $batchNo, ')
          ..write('salesPrice: $salesPrice, ')
          ..write('maxPrice: $maxPrice, ')
          ..write('discount: $discount, ')
          ..write('disAmount: $disAmount, ')
          ..write('qty: $qty, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('isReturn: $isReturn, ')
          ..write('isFree: $isFree, ')
          ..write('freeQty: $freeQty, ')
          ..write('freeItem: $freeItem, ')
          ..write('returnQty: $returnQty, ')
          ..write('returnReason: $returnReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    slNo,
    itemCode,
    storeCode,
    description,
    batchNo,
    salesPrice,
    maxPrice,
    discount,
    disAmount,
    qty,
    status,
    isUpload,
    isReturn,
    isFree,
    freeQty,
    freeItem,
    returnQty,
    returnReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TSLSalesDetailData &&
          other.indexNo == this.indexNo &&
          other.slNo == this.slNo &&
          other.itemCode == this.itemCode &&
          other.storeCode == this.storeCode &&
          other.description == this.description &&
          other.batchNo == this.batchNo &&
          other.salesPrice == this.salesPrice &&
          other.maxPrice == this.maxPrice &&
          other.discount == this.discount &&
          other.disAmount == this.disAmount &&
          other.qty == this.qty &&
          other.status == this.status &&
          other.isUpload == this.isUpload &&
          other.isReturn == this.isReturn &&
          other.isFree == this.isFree &&
          other.freeQty == this.freeQty &&
          other.freeItem == this.freeItem &&
          other.returnQty == this.returnQty &&
          other.returnReason == this.returnReason);
}

class TSLSalesDetailCompanion extends UpdateCompanion<TSLSalesDetailData> {
  final Value<int> indexNo;
  final Value<String> slNo;
  final Value<String> itemCode;
  final Value<String> storeCode;
  final Value<String?> description;
  final Value<String?> batchNo;
  final Value<double?> salesPrice;
  final Value<double?> maxPrice;
  final Value<double?> discount;
  final Value<double?> disAmount;
  final Value<double?> qty;
  final Value<String?> status;
  final Value<bool> isUpload;
  final Value<bool> isReturn;
  final Value<bool> isFree;
  final Value<double?> freeQty;
  final Value<String?> freeItem;
  final Value<int?> returnQty;
  final Value<String?> returnReason;
  const TSLSalesDetailCompanion({
    this.indexNo = const Value.absent(),
    this.slNo = const Value.absent(),
    this.itemCode = const Value.absent(),
    this.storeCode = const Value.absent(),
    this.description = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.salesPrice = const Value.absent(),
    this.maxPrice = const Value.absent(),
    this.discount = const Value.absent(),
    this.disAmount = const Value.absent(),
    this.qty = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.isReturn = const Value.absent(),
    this.isFree = const Value.absent(),
    this.freeQty = const Value.absent(),
    this.freeItem = const Value.absent(),
    this.returnQty = const Value.absent(),
    this.returnReason = const Value.absent(),
  });
  TSLSalesDetailCompanion.insert({
    this.indexNo = const Value.absent(),
    required String slNo,
    required String itemCode,
    required String storeCode,
    this.description = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.salesPrice = const Value.absent(),
    this.maxPrice = const Value.absent(),
    this.discount = const Value.absent(),
    this.disAmount = const Value.absent(),
    this.qty = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.isReturn = const Value.absent(),
    this.isFree = const Value.absent(),
    this.freeQty = const Value.absent(),
    this.freeItem = const Value.absent(),
    this.returnQty = const Value.absent(),
    this.returnReason = const Value.absent(),
  }) : slNo = Value(slNo),
       itemCode = Value(itemCode),
       storeCode = Value(storeCode);
  static Insertable<TSLSalesDetailData> custom({
    Expression<int>? indexNo,
    Expression<String>? slNo,
    Expression<String>? itemCode,
    Expression<String>? storeCode,
    Expression<String>? description,
    Expression<String>? batchNo,
    Expression<double>? salesPrice,
    Expression<double>? maxPrice,
    Expression<double>? discount,
    Expression<double>? disAmount,
    Expression<double>? qty,
    Expression<String>? status,
    Expression<bool>? isUpload,
    Expression<bool>? isReturn,
    Expression<bool>? isFree,
    Expression<double>? freeQty,
    Expression<String>? freeItem,
    Expression<int>? returnQty,
    Expression<String>? returnReason,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (slNo != null) 'sl_no': slNo,
      if (itemCode != null) 'item_code': itemCode,
      if (storeCode != null) 'store_code': storeCode,
      if (description != null) 'description': description,
      if (batchNo != null) 'batch_no': batchNo,
      if (salesPrice != null) 'sales_price': salesPrice,
      if (maxPrice != null) 'max_price': maxPrice,
      if (discount != null) 'discount': discount,
      if (disAmount != null) 'dis_amount': disAmount,
      if (qty != null) 'qty': qty,
      if (status != null) 'status': status,
      if (isUpload != null) 'is_upload': isUpload,
      if (isReturn != null) 'is_return': isReturn,
      if (isFree != null) 'is_free': isFree,
      if (freeQty != null) 'free_qty': freeQty,
      if (freeItem != null) 'free_item': freeItem,
      if (returnQty != null) 'return_qty': returnQty,
      if (returnReason != null) 'return_reason': returnReason,
    });
  }

  TSLSalesDetailCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? slNo,
    Value<String>? itemCode,
    Value<String>? storeCode,
    Value<String?>? description,
    Value<String?>? batchNo,
    Value<double?>? salesPrice,
    Value<double?>? maxPrice,
    Value<double?>? discount,
    Value<double?>? disAmount,
    Value<double?>? qty,
    Value<String?>? status,
    Value<bool>? isUpload,
    Value<bool>? isReturn,
    Value<bool>? isFree,
    Value<double?>? freeQty,
    Value<String?>? freeItem,
    Value<int?>? returnQty,
    Value<String?>? returnReason,
  }) {
    return TSLSalesDetailCompanion(
      indexNo: indexNo ?? this.indexNo,
      slNo: slNo ?? this.slNo,
      itemCode: itemCode ?? this.itemCode,
      storeCode: storeCode ?? this.storeCode,
      description: description ?? this.description,
      batchNo: batchNo ?? this.batchNo,
      salesPrice: salesPrice ?? this.salesPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      discount: discount ?? this.discount,
      disAmount: disAmount ?? this.disAmount,
      qty: qty ?? this.qty,
      status: status ?? this.status,
      isUpload: isUpload ?? this.isUpload,
      isReturn: isReturn ?? this.isReturn,
      isFree: isFree ?? this.isFree,
      freeQty: freeQty ?? this.freeQty,
      freeItem: freeItem ?? this.freeItem,
      returnQty: returnQty ?? this.returnQty,
      returnReason: returnReason ?? this.returnReason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (slNo.present) {
      map['sl_no'] = Variable<String>(slNo.value);
    }
    if (itemCode.present) {
      map['item_code'] = Variable<String>(itemCode.value);
    }
    if (storeCode.present) {
      map['store_code'] = Variable<String>(storeCode.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (batchNo.present) {
      map['batch_no'] = Variable<String>(batchNo.value);
    }
    if (salesPrice.present) {
      map['sales_price'] = Variable<double>(salesPrice.value);
    }
    if (maxPrice.present) {
      map['max_price'] = Variable<double>(maxPrice.value);
    }
    if (discount.present) {
      map['discount'] = Variable<double>(discount.value);
    }
    if (disAmount.present) {
      map['dis_amount'] = Variable<double>(disAmount.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isUpload.present) {
      map['is_upload'] = Variable<bool>(isUpload.value);
    }
    if (isReturn.present) {
      map['is_return'] = Variable<bool>(isReturn.value);
    }
    if (isFree.present) {
      map['is_free'] = Variable<bool>(isFree.value);
    }
    if (freeQty.present) {
      map['free_qty'] = Variable<double>(freeQty.value);
    }
    if (freeItem.present) {
      map['free_item'] = Variable<String>(freeItem.value);
    }
    if (returnQty.present) {
      map['return_qty'] = Variable<int>(returnQty.value);
    }
    if (returnReason.present) {
      map['return_reason'] = Variable<String>(returnReason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TSLSalesDetailCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('itemCode: $itemCode, ')
          ..write('storeCode: $storeCode, ')
          ..write('description: $description, ')
          ..write('batchNo: $batchNo, ')
          ..write('salesPrice: $salesPrice, ')
          ..write('maxPrice: $maxPrice, ')
          ..write('discount: $discount, ')
          ..write('disAmount: $disAmount, ')
          ..write('qty: $qty, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('isReturn: $isReturn, ')
          ..write('isFree: $isFree, ')
          ..write('freeQty: $freeQty, ')
          ..write('freeItem: $freeItem, ')
          ..write('returnQty: $returnQty, ')
          ..write('returnReason: $returnReason')
          ..write(')'))
        .toString();
  }
}

class $TSLSalesDetailTempTable extends TSLSalesDetailTemp
    with TableInfo<$TSLSalesDetailTempTable, TSLSalesDetailTempData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TSLSalesDetailTempTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _slNoMeta = const VerificationMeta('slNo');
  @override
  late final GeneratedColumn<String> slNo = GeneratedColumn<String>(
    'sl_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemCodeMeta = const VerificationMeta(
    'itemCode',
  );
  @override
  late final GeneratedColumn<String> itemCode = GeneratedColumn<String>(
    'item_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storeCodeMeta = const VerificationMeta(
    'storeCode',
  );
  @override
  late final GeneratedColumn<String> storeCode = GeneratedColumn<String>(
    'store_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batchNoMeta = const VerificationMeta(
    'batchNo',
  );
  @override
  late final GeneratedColumn<String> batchNo = GeneratedColumn<String>(
    'batch_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _salesPriceMeta = const VerificationMeta(
    'salesPrice',
  );
  @override
  late final GeneratedColumn<double> salesPrice = GeneratedColumn<double>(
    'sales_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxPriceMeta = const VerificationMeta(
    'maxPrice',
  );
  @override
  late final GeneratedColumn<double> maxPrice = GeneratedColumn<double>(
    'max_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isUploadMeta = const VerificationMeta(
    'isUpload',
  );
  @override
  late final GeneratedColumn<bool> isUpload = GeneratedColumn<bool>(
    'is_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isReturnMeta = const VerificationMeta(
    'isReturn',
  );
  @override
  late final GeneratedColumn<bool> isReturn = GeneratedColumn<bool>(
    'is_return',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_return" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isFreeMeta = const VerificationMeta('isFree');
  @override
  late final GeneratedColumn<bool> isFree = GeneratedColumn<bool>(
    'is_free',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_free" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _freeQtyMeta = const VerificationMeta(
    'freeQty',
  );
  @override
  late final GeneratedColumn<double> freeQty = GeneratedColumn<double>(
    'free_qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _freeItemMeta = const VerificationMeta(
    'freeItem',
  );
  @override
  late final GeneratedColumn<String> freeItem = GeneratedColumn<String>(
    'free_item',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _returnQtyMeta = const VerificationMeta(
    'returnQty',
  );
  @override
  late final GeneratedColumn<int> returnQty = GeneratedColumn<int>(
    'return_qty',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _returnReasonMeta = const VerificationMeta(
    'returnReason',
  );
  @override
  late final GeneratedColumn<String> returnReason = GeneratedColumn<String>(
    'return_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    slNo,
    itemCode,
    storeCode,
    description,
    batchNo,
    salesPrice,
    maxPrice,
    qty,
    status,
    isUpload,
    isReturn,
    isFree,
    freeQty,
    freeItem,
    returnQty,
    returnReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 't_sl_det_temp';
  @override
  VerificationContext validateIntegrity(
    Insertable<TSLSalesDetailTempData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('sl_no')) {
      context.handle(
        _slNoMeta,
        slNo.isAcceptableOrUnknown(data['sl_no']!, _slNoMeta),
      );
    } else if (isInserting) {
      context.missing(_slNoMeta);
    }
    if (data.containsKey('item_code')) {
      context.handle(
        _itemCodeMeta,
        itemCode.isAcceptableOrUnknown(data['item_code']!, _itemCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_itemCodeMeta);
    }
    if (data.containsKey('store_code')) {
      context.handle(
        _storeCodeMeta,
        storeCode.isAcceptableOrUnknown(data['store_code']!, _storeCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_storeCodeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('batch_no')) {
      context.handle(
        _batchNoMeta,
        batchNo.isAcceptableOrUnknown(data['batch_no']!, _batchNoMeta),
      );
    }
    if (data.containsKey('sales_price')) {
      context.handle(
        _salesPriceMeta,
        salesPrice.isAcceptableOrUnknown(data['sales_price']!, _salesPriceMeta),
      );
    }
    if (data.containsKey('max_price')) {
      context.handle(
        _maxPriceMeta,
        maxPrice.isAcceptableOrUnknown(data['max_price']!, _maxPriceMeta),
      );
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_upload')) {
      context.handle(
        _isUploadMeta,
        isUpload.isAcceptableOrUnknown(data['is_upload']!, _isUploadMeta),
      );
    }
    if (data.containsKey('is_return')) {
      context.handle(
        _isReturnMeta,
        isReturn.isAcceptableOrUnknown(data['is_return']!, _isReturnMeta),
      );
    }
    if (data.containsKey('is_free')) {
      context.handle(
        _isFreeMeta,
        isFree.isAcceptableOrUnknown(data['is_free']!, _isFreeMeta),
      );
    }
    if (data.containsKey('free_qty')) {
      context.handle(
        _freeQtyMeta,
        freeQty.isAcceptableOrUnknown(data['free_qty']!, _freeQtyMeta),
      );
    }
    if (data.containsKey('free_item')) {
      context.handle(
        _freeItemMeta,
        freeItem.isAcceptableOrUnknown(data['free_item']!, _freeItemMeta),
      );
    }
    if (data.containsKey('return_qty')) {
      context.handle(
        _returnQtyMeta,
        returnQty.isAcceptableOrUnknown(data['return_qty']!, _returnQtyMeta),
      );
    }
    if (data.containsKey('return_reason')) {
      context.handle(
        _returnReasonMeta,
        returnReason.isAcceptableOrUnknown(
          data['return_reason']!,
          _returnReasonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  TSLSalesDetailTempData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TSLSalesDetailTempData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      slNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sl_no'],
      )!,
      itemCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_code'],
      )!,
      storeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      batchNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_no'],
      ),
      salesPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sales_price'],
      ),
      maxPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_price'],
      ),
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      isUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upload'],
      )!,
      isReturn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_return'],
      )!,
      isFree: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_free'],
      )!,
      freeQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}free_qty'],
      ),
      freeItem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}free_item'],
      ),
      returnQty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}return_qty'],
      ),
      returnReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_reason'],
      ),
    );
  }

  @override
  $TSLSalesDetailTempTable createAlias(String alias) {
    return $TSLSalesDetailTempTable(attachedDatabase, alias);
  }
}

class TSLSalesDetailTempData extends DataClass
    implements Insertable<TSLSalesDetailTempData> {
  final int indexNo;
  final String slNo;
  final String itemCode;
  final String storeCode;
  final String? description;
  final String? batchNo;
  final double? salesPrice;
  final double? maxPrice;
  final double? qty;
  final String? status;
  final bool isUpload;
  final bool isReturn;
  final bool isFree;
  final double? freeQty;
  final String? freeItem;
  final int? returnQty;
  final String? returnReason;
  const TSLSalesDetailTempData({
    required this.indexNo,
    required this.slNo,
    required this.itemCode,
    required this.storeCode,
    this.description,
    this.batchNo,
    this.salesPrice,
    this.maxPrice,
    this.qty,
    this.status,
    required this.isUpload,
    required this.isReturn,
    required this.isFree,
    this.freeQty,
    this.freeItem,
    this.returnQty,
    this.returnReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['sl_no'] = Variable<String>(slNo);
    map['item_code'] = Variable<String>(itemCode);
    map['store_code'] = Variable<String>(storeCode);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || batchNo != null) {
      map['batch_no'] = Variable<String>(batchNo);
    }
    if (!nullToAbsent || salesPrice != null) {
      map['sales_price'] = Variable<double>(salesPrice);
    }
    if (!nullToAbsent || maxPrice != null) {
      map['max_price'] = Variable<double>(maxPrice);
    }
    if (!nullToAbsent || qty != null) {
      map['qty'] = Variable<double>(qty);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    map['is_upload'] = Variable<bool>(isUpload);
    map['is_return'] = Variable<bool>(isReturn);
    map['is_free'] = Variable<bool>(isFree);
    if (!nullToAbsent || freeQty != null) {
      map['free_qty'] = Variable<double>(freeQty);
    }
    if (!nullToAbsent || freeItem != null) {
      map['free_item'] = Variable<String>(freeItem);
    }
    if (!nullToAbsent || returnQty != null) {
      map['return_qty'] = Variable<int>(returnQty);
    }
    if (!nullToAbsent || returnReason != null) {
      map['return_reason'] = Variable<String>(returnReason);
    }
    return map;
  }

  TSLSalesDetailTempCompanion toCompanion(bool nullToAbsent) {
    return TSLSalesDetailTempCompanion(
      indexNo: Value(indexNo),
      slNo: Value(slNo),
      itemCode: Value(itemCode),
      storeCode: Value(storeCode),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      batchNo: batchNo == null && nullToAbsent
          ? const Value.absent()
          : Value(batchNo),
      salesPrice: salesPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(salesPrice),
      maxPrice: maxPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(maxPrice),
      qty: qty == null && nullToAbsent ? const Value.absent() : Value(qty),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      isUpload: Value(isUpload),
      isReturn: Value(isReturn),
      isFree: Value(isFree),
      freeQty: freeQty == null && nullToAbsent
          ? const Value.absent()
          : Value(freeQty),
      freeItem: freeItem == null && nullToAbsent
          ? const Value.absent()
          : Value(freeItem),
      returnQty: returnQty == null && nullToAbsent
          ? const Value.absent()
          : Value(returnQty),
      returnReason: returnReason == null && nullToAbsent
          ? const Value.absent()
          : Value(returnReason),
    );
  }

  factory TSLSalesDetailTempData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TSLSalesDetailTempData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      slNo: serializer.fromJson<String>(json['slNo']),
      itemCode: serializer.fromJson<String>(json['itemCode']),
      storeCode: serializer.fromJson<String>(json['storeCode']),
      description: serializer.fromJson<String?>(json['description']),
      batchNo: serializer.fromJson<String?>(json['batchNo']),
      salesPrice: serializer.fromJson<double?>(json['salesPrice']),
      maxPrice: serializer.fromJson<double?>(json['maxPrice']),
      qty: serializer.fromJson<double?>(json['qty']),
      status: serializer.fromJson<String?>(json['status']),
      isUpload: serializer.fromJson<bool>(json['isUpload']),
      isReturn: serializer.fromJson<bool>(json['isReturn']),
      isFree: serializer.fromJson<bool>(json['isFree']),
      freeQty: serializer.fromJson<double?>(json['freeQty']),
      freeItem: serializer.fromJson<String?>(json['freeItem']),
      returnQty: serializer.fromJson<int?>(json['returnQty']),
      returnReason: serializer.fromJson<String?>(json['returnReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'slNo': serializer.toJson<String>(slNo),
      'itemCode': serializer.toJson<String>(itemCode),
      'storeCode': serializer.toJson<String>(storeCode),
      'description': serializer.toJson<String?>(description),
      'batchNo': serializer.toJson<String?>(batchNo),
      'salesPrice': serializer.toJson<double?>(salesPrice),
      'maxPrice': serializer.toJson<double?>(maxPrice),
      'qty': serializer.toJson<double?>(qty),
      'status': serializer.toJson<String?>(status),
      'isUpload': serializer.toJson<bool>(isUpload),
      'isReturn': serializer.toJson<bool>(isReturn),
      'isFree': serializer.toJson<bool>(isFree),
      'freeQty': serializer.toJson<double?>(freeQty),
      'freeItem': serializer.toJson<String?>(freeItem),
      'returnQty': serializer.toJson<int?>(returnQty),
      'returnReason': serializer.toJson<String?>(returnReason),
    };
  }

  TSLSalesDetailTempData copyWith({
    int? indexNo,
    String? slNo,
    String? itemCode,
    String? storeCode,
    Value<String?> description = const Value.absent(),
    Value<String?> batchNo = const Value.absent(),
    Value<double?> salesPrice = const Value.absent(),
    Value<double?> maxPrice = const Value.absent(),
    Value<double?> qty = const Value.absent(),
    Value<String?> status = const Value.absent(),
    bool? isUpload,
    bool? isReturn,
    bool? isFree,
    Value<double?> freeQty = const Value.absent(),
    Value<String?> freeItem = const Value.absent(),
    Value<int?> returnQty = const Value.absent(),
    Value<String?> returnReason = const Value.absent(),
  }) => TSLSalesDetailTempData(
    indexNo: indexNo ?? this.indexNo,
    slNo: slNo ?? this.slNo,
    itemCode: itemCode ?? this.itemCode,
    storeCode: storeCode ?? this.storeCode,
    description: description.present ? description.value : this.description,
    batchNo: batchNo.present ? batchNo.value : this.batchNo,
    salesPrice: salesPrice.present ? salesPrice.value : this.salesPrice,
    maxPrice: maxPrice.present ? maxPrice.value : this.maxPrice,
    qty: qty.present ? qty.value : this.qty,
    status: status.present ? status.value : this.status,
    isUpload: isUpload ?? this.isUpload,
    isReturn: isReturn ?? this.isReturn,
    isFree: isFree ?? this.isFree,
    freeQty: freeQty.present ? freeQty.value : this.freeQty,
    freeItem: freeItem.present ? freeItem.value : this.freeItem,
    returnQty: returnQty.present ? returnQty.value : this.returnQty,
    returnReason: returnReason.present ? returnReason.value : this.returnReason,
  );
  TSLSalesDetailTempData copyWithCompanion(TSLSalesDetailTempCompanion data) {
    return TSLSalesDetailTempData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      slNo: data.slNo.present ? data.slNo.value : this.slNo,
      itemCode: data.itemCode.present ? data.itemCode.value : this.itemCode,
      storeCode: data.storeCode.present ? data.storeCode.value : this.storeCode,
      description: data.description.present
          ? data.description.value
          : this.description,
      batchNo: data.batchNo.present ? data.batchNo.value : this.batchNo,
      salesPrice: data.salesPrice.present
          ? data.salesPrice.value
          : this.salesPrice,
      maxPrice: data.maxPrice.present ? data.maxPrice.value : this.maxPrice,
      qty: data.qty.present ? data.qty.value : this.qty,
      status: data.status.present ? data.status.value : this.status,
      isUpload: data.isUpload.present ? data.isUpload.value : this.isUpload,
      isReturn: data.isReturn.present ? data.isReturn.value : this.isReturn,
      isFree: data.isFree.present ? data.isFree.value : this.isFree,
      freeQty: data.freeQty.present ? data.freeQty.value : this.freeQty,
      freeItem: data.freeItem.present ? data.freeItem.value : this.freeItem,
      returnQty: data.returnQty.present ? data.returnQty.value : this.returnQty,
      returnReason: data.returnReason.present
          ? data.returnReason.value
          : this.returnReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TSLSalesDetailTempData(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('itemCode: $itemCode, ')
          ..write('storeCode: $storeCode, ')
          ..write('description: $description, ')
          ..write('batchNo: $batchNo, ')
          ..write('salesPrice: $salesPrice, ')
          ..write('maxPrice: $maxPrice, ')
          ..write('qty: $qty, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('isReturn: $isReturn, ')
          ..write('isFree: $isFree, ')
          ..write('freeQty: $freeQty, ')
          ..write('freeItem: $freeItem, ')
          ..write('returnQty: $returnQty, ')
          ..write('returnReason: $returnReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    slNo,
    itemCode,
    storeCode,
    description,
    batchNo,
    salesPrice,
    maxPrice,
    qty,
    status,
    isUpload,
    isReturn,
    isFree,
    freeQty,
    freeItem,
    returnQty,
    returnReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TSLSalesDetailTempData &&
          other.indexNo == this.indexNo &&
          other.slNo == this.slNo &&
          other.itemCode == this.itemCode &&
          other.storeCode == this.storeCode &&
          other.description == this.description &&
          other.batchNo == this.batchNo &&
          other.salesPrice == this.salesPrice &&
          other.maxPrice == this.maxPrice &&
          other.qty == this.qty &&
          other.status == this.status &&
          other.isUpload == this.isUpload &&
          other.isReturn == this.isReturn &&
          other.isFree == this.isFree &&
          other.freeQty == this.freeQty &&
          other.freeItem == this.freeItem &&
          other.returnQty == this.returnQty &&
          other.returnReason == this.returnReason);
}

class TSLSalesDetailTempCompanion
    extends UpdateCompanion<TSLSalesDetailTempData> {
  final Value<int> indexNo;
  final Value<String> slNo;
  final Value<String> itemCode;
  final Value<String> storeCode;
  final Value<String?> description;
  final Value<String?> batchNo;
  final Value<double?> salesPrice;
  final Value<double?> maxPrice;
  final Value<double?> qty;
  final Value<String?> status;
  final Value<bool> isUpload;
  final Value<bool> isReturn;
  final Value<bool> isFree;
  final Value<double?> freeQty;
  final Value<String?> freeItem;
  final Value<int?> returnQty;
  final Value<String?> returnReason;
  const TSLSalesDetailTempCompanion({
    this.indexNo = const Value.absent(),
    this.slNo = const Value.absent(),
    this.itemCode = const Value.absent(),
    this.storeCode = const Value.absent(),
    this.description = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.salesPrice = const Value.absent(),
    this.maxPrice = const Value.absent(),
    this.qty = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.isReturn = const Value.absent(),
    this.isFree = const Value.absent(),
    this.freeQty = const Value.absent(),
    this.freeItem = const Value.absent(),
    this.returnQty = const Value.absent(),
    this.returnReason = const Value.absent(),
  });
  TSLSalesDetailTempCompanion.insert({
    this.indexNo = const Value.absent(),
    required String slNo,
    required String itemCode,
    required String storeCode,
    this.description = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.salesPrice = const Value.absent(),
    this.maxPrice = const Value.absent(),
    this.qty = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.isReturn = const Value.absent(),
    this.isFree = const Value.absent(),
    this.freeQty = const Value.absent(),
    this.freeItem = const Value.absent(),
    this.returnQty = const Value.absent(),
    this.returnReason = const Value.absent(),
  }) : slNo = Value(slNo),
       itemCode = Value(itemCode),
       storeCode = Value(storeCode);
  static Insertable<TSLSalesDetailTempData> custom({
    Expression<int>? indexNo,
    Expression<String>? slNo,
    Expression<String>? itemCode,
    Expression<String>? storeCode,
    Expression<String>? description,
    Expression<String>? batchNo,
    Expression<double>? salesPrice,
    Expression<double>? maxPrice,
    Expression<double>? qty,
    Expression<String>? status,
    Expression<bool>? isUpload,
    Expression<bool>? isReturn,
    Expression<bool>? isFree,
    Expression<double>? freeQty,
    Expression<String>? freeItem,
    Expression<int>? returnQty,
    Expression<String>? returnReason,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (slNo != null) 'sl_no': slNo,
      if (itemCode != null) 'item_code': itemCode,
      if (storeCode != null) 'store_code': storeCode,
      if (description != null) 'description': description,
      if (batchNo != null) 'batch_no': batchNo,
      if (salesPrice != null) 'sales_price': salesPrice,
      if (maxPrice != null) 'max_price': maxPrice,
      if (qty != null) 'qty': qty,
      if (status != null) 'status': status,
      if (isUpload != null) 'is_upload': isUpload,
      if (isReturn != null) 'is_return': isReturn,
      if (isFree != null) 'is_free': isFree,
      if (freeQty != null) 'free_qty': freeQty,
      if (freeItem != null) 'free_item': freeItem,
      if (returnQty != null) 'return_qty': returnQty,
      if (returnReason != null) 'return_reason': returnReason,
    });
  }

  TSLSalesDetailTempCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? slNo,
    Value<String>? itemCode,
    Value<String>? storeCode,
    Value<String?>? description,
    Value<String?>? batchNo,
    Value<double?>? salesPrice,
    Value<double?>? maxPrice,
    Value<double?>? qty,
    Value<String?>? status,
    Value<bool>? isUpload,
    Value<bool>? isReturn,
    Value<bool>? isFree,
    Value<double?>? freeQty,
    Value<String?>? freeItem,
    Value<int?>? returnQty,
    Value<String?>? returnReason,
  }) {
    return TSLSalesDetailTempCompanion(
      indexNo: indexNo ?? this.indexNo,
      slNo: slNo ?? this.slNo,
      itemCode: itemCode ?? this.itemCode,
      storeCode: storeCode ?? this.storeCode,
      description: description ?? this.description,
      batchNo: batchNo ?? this.batchNo,
      salesPrice: salesPrice ?? this.salesPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      qty: qty ?? this.qty,
      status: status ?? this.status,
      isUpload: isUpload ?? this.isUpload,
      isReturn: isReturn ?? this.isReturn,
      isFree: isFree ?? this.isFree,
      freeQty: freeQty ?? this.freeQty,
      freeItem: freeItem ?? this.freeItem,
      returnQty: returnQty ?? this.returnQty,
      returnReason: returnReason ?? this.returnReason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (slNo.present) {
      map['sl_no'] = Variable<String>(slNo.value);
    }
    if (itemCode.present) {
      map['item_code'] = Variable<String>(itemCode.value);
    }
    if (storeCode.present) {
      map['store_code'] = Variable<String>(storeCode.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (batchNo.present) {
      map['batch_no'] = Variable<String>(batchNo.value);
    }
    if (salesPrice.present) {
      map['sales_price'] = Variable<double>(salesPrice.value);
    }
    if (maxPrice.present) {
      map['max_price'] = Variable<double>(maxPrice.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isUpload.present) {
      map['is_upload'] = Variable<bool>(isUpload.value);
    }
    if (isReturn.present) {
      map['is_return'] = Variable<bool>(isReturn.value);
    }
    if (isFree.present) {
      map['is_free'] = Variable<bool>(isFree.value);
    }
    if (freeQty.present) {
      map['free_qty'] = Variable<double>(freeQty.value);
    }
    if (freeItem.present) {
      map['free_item'] = Variable<String>(freeItem.value);
    }
    if (returnQty.present) {
      map['return_qty'] = Variable<int>(returnQty.value);
    }
    if (returnReason.present) {
      map['return_reason'] = Variable<String>(returnReason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TSLSalesDetailTempCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('itemCode: $itemCode, ')
          ..write('storeCode: $storeCode, ')
          ..write('description: $description, ')
          ..write('batchNo: $batchNo, ')
          ..write('salesPrice: $salesPrice, ')
          ..write('maxPrice: $maxPrice, ')
          ..write('qty: $qty, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('isReturn: $isReturn, ')
          ..write('isFree: $isFree, ')
          ..write('freeQty: $freeQty, ')
          ..write('freeItem: $freeItem, ')
          ..write('returnQty: $returnQty, ')
          ..write('returnReason: $returnReason')
          ..write(')'))
        .toString();
  }
}

class $BankDetailsTable extends BankDetails
    with TableInfo<$BankDetailsTable, BankDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BankDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchCodeMeta = const VerificationMeta(
    'branchCode',
  );
  @override
  late final GeneratedColumn<String> branchCode = GeneratedColumn<String>(
    'branch_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _branchNameMeta = const VerificationMeta(
    'branchName',
  );
  @override
  late final GeneratedColumn<String> branchName = GeneratedColumn<String>(
    'branch_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    code,
    name,
    branchCode,
    branchName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bank_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<BankDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('branch_code')) {
      context.handle(
        _branchCodeMeta,
        branchCode.isAcceptableOrUnknown(data['branch_code']!, _branchCodeMeta),
      );
    }
    if (data.containsKey('branch_name')) {
      context.handle(
        _branchNameMeta,
        branchName.isAcceptableOrUnknown(data['branch_name']!, _branchNameMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  BankDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BankDetail(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      branchCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch_code'],
      ),
      branchName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch_name'],
      ),
    );
  }

  @override
  $BankDetailsTable createAlias(String alias) {
    return $BankDetailsTable(attachedDatabase, alias);
  }
}

class BankDetail extends DataClass implements Insertable<BankDetail> {
  final int indexNo;
  final String code;
  final String name;
  final String? branchCode;
  final String? branchName;
  const BankDetail({
    required this.indexNo,
    required this.code,
    required this.name,
    this.branchCode,
    this.branchName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || branchCode != null) {
      map['branch_code'] = Variable<String>(branchCode);
    }
    if (!nullToAbsent || branchName != null) {
      map['branch_name'] = Variable<String>(branchName);
    }
    return map;
  }

  BankDetailsCompanion toCompanion(bool nullToAbsent) {
    return BankDetailsCompanion(
      indexNo: Value(indexNo),
      code: Value(code),
      name: Value(name),
      branchCode: branchCode == null && nullToAbsent
          ? const Value.absent()
          : Value(branchCode),
      branchName: branchName == null && nullToAbsent
          ? const Value.absent()
          : Value(branchName),
    );
  }

  factory BankDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BankDetail(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      branchCode: serializer.fromJson<String?>(json['branchCode']),
      branchName: serializer.fromJson<String?>(json['branchName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'branchCode': serializer.toJson<String?>(branchCode),
      'branchName': serializer.toJson<String?>(branchName),
    };
  }

  BankDetail copyWith({
    int? indexNo,
    String? code,
    String? name,
    Value<String?> branchCode = const Value.absent(),
    Value<String?> branchName = const Value.absent(),
  }) => BankDetail(
    indexNo: indexNo ?? this.indexNo,
    code: code ?? this.code,
    name: name ?? this.name,
    branchCode: branchCode.present ? branchCode.value : this.branchCode,
    branchName: branchName.present ? branchName.value : this.branchName,
  );
  BankDetail copyWithCompanion(BankDetailsCompanion data) {
    return BankDetail(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      branchCode: data.branchCode.present
          ? data.branchCode.value
          : this.branchCode,
      branchName: data.branchName.present
          ? data.branchName.value
          : this.branchName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BankDetail(')
          ..write('indexNo: $indexNo, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('branchCode: $branchCode, ')
          ..write('branchName: $branchName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(indexNo, code, name, branchCode, branchName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BankDetail &&
          other.indexNo == this.indexNo &&
          other.code == this.code &&
          other.name == this.name &&
          other.branchCode == this.branchCode &&
          other.branchName == this.branchName);
}

class BankDetailsCompanion extends UpdateCompanion<BankDetail> {
  final Value<int> indexNo;
  final Value<String> code;
  final Value<String> name;
  final Value<String?> branchCode;
  final Value<String?> branchName;
  const BankDetailsCompanion({
    this.indexNo = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.branchCode = const Value.absent(),
    this.branchName = const Value.absent(),
  });
  BankDetailsCompanion.insert({
    this.indexNo = const Value.absent(),
    required String code,
    required String name,
    this.branchCode = const Value.absent(),
    this.branchName = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<BankDetail> custom({
    Expression<int>? indexNo,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? branchCode,
    Expression<String>? branchName,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (branchCode != null) 'branch_code': branchCode,
      if (branchName != null) 'branch_name': branchName,
    });
  }

  BankDetailsCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? code,
    Value<String>? name,
    Value<String?>? branchCode,
    Value<String?>? branchName,
  }) {
    return BankDetailsCompanion(
      indexNo: indexNo ?? this.indexNo,
      code: code ?? this.code,
      name: name ?? this.name,
      branchCode: branchCode ?? this.branchCode,
      branchName: branchName ?? this.branchName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (branchCode.present) {
      map['branch_code'] = Variable<String>(branchCode.value);
    }
    if (branchName.present) {
      map['branch_name'] = Variable<String>(branchName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BankDetailsCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('branchCode: $branchCode, ')
          ..write('branchName: $branchName')
          ..write(')'))
        .toString();
  }
}

class $UserLoginTable extends UserLogin
    with TableInfo<$UserLoginTable, UserLoginData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserLoginTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _macAddressMeta = const VerificationMeta(
    'macAddress',
  );
  @override
  late final GeneratedColumn<String> macAddress = GeneratedColumn<String>(
    'mac_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clusterMeta = const VerificationMeta(
    'cluster',
  );
  @override
  late final GeneratedColumn<String> cluster = GeneratedColumn<String>(
    'cluster',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    userId,
    macAddress,
    code,
    username,
    cluster,
    branch,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_login';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserLoginData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('mac_address')) {
      context.handle(
        _macAddressMeta,
        macAddress.isAcceptableOrUnknown(data['mac_address']!, _macAddressMeta),
      );
    } else if (isInserting) {
      context.missing(_macAddressMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('cluster')) {
      context.handle(
        _clusterMeta,
        cluster.isAcceptableOrUnknown(data['cluster']!, _clusterMeta),
      );
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  UserLoginData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserLoginData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      ),
      macAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mac_address'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      cluster: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cluster'],
      ),
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
    );
  }

  @override
  $UserLoginTable createAlias(String alias) {
    return $UserLoginTable(attachedDatabase, alias);
  }
}

class UserLoginData extends DataClass implements Insertable<UserLoginData> {
  final int indexNo;
  final int? userId;
  final String macAddress;
  final String code;
  final String username;
  final String? cluster;
  final String? branch;
  final String? status;
  const UserLoginData({
    required this.indexNo,
    this.userId,
    required this.macAddress,
    required this.code,
    required this.username,
    this.cluster,
    this.branch,
    this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    map['mac_address'] = Variable<String>(macAddress);
    map['code'] = Variable<String>(code);
    map['username'] = Variable<String>(username);
    if (!nullToAbsent || cluster != null) {
      map['cluster'] = Variable<String>(cluster);
    }
    if (!nullToAbsent || branch != null) {
      map['branch'] = Variable<String>(branch);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    return map;
  }

  UserLoginCompanion toCompanion(bool nullToAbsent) {
    return UserLoginCompanion(
      indexNo: Value(indexNo),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      macAddress: Value(macAddress),
      code: Value(code),
      username: Value(username),
      cluster: cluster == null && nullToAbsent
          ? const Value.absent()
          : Value(cluster),
      branch: branch == null && nullToAbsent
          ? const Value.absent()
          : Value(branch),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
    );
  }

  factory UserLoginData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserLoginData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      userId: serializer.fromJson<int?>(json['userId']),
      macAddress: serializer.fromJson<String>(json['macAddress']),
      code: serializer.fromJson<String>(json['code']),
      username: serializer.fromJson<String>(json['username']),
      cluster: serializer.fromJson<String?>(json['cluster']),
      branch: serializer.fromJson<String?>(json['branch']),
      status: serializer.fromJson<String?>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'userId': serializer.toJson<int?>(userId),
      'macAddress': serializer.toJson<String>(macAddress),
      'code': serializer.toJson<String>(code),
      'username': serializer.toJson<String>(username),
      'cluster': serializer.toJson<String?>(cluster),
      'branch': serializer.toJson<String?>(branch),
      'status': serializer.toJson<String?>(status),
    };
  }

  UserLoginData copyWith({
    int? indexNo,
    Value<int?> userId = const Value.absent(),
    String? macAddress,
    String? code,
    String? username,
    Value<String?> cluster = const Value.absent(),
    Value<String?> branch = const Value.absent(),
    Value<String?> status = const Value.absent(),
  }) => UserLoginData(
    indexNo: indexNo ?? this.indexNo,
    userId: userId.present ? userId.value : this.userId,
    macAddress: macAddress ?? this.macAddress,
    code: code ?? this.code,
    username: username ?? this.username,
    cluster: cluster.present ? cluster.value : this.cluster,
    branch: branch.present ? branch.value : this.branch,
    status: status.present ? status.value : this.status,
  );
  UserLoginData copyWithCompanion(UserLoginCompanion data) {
    return UserLoginData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      userId: data.userId.present ? data.userId.value : this.userId,
      macAddress: data.macAddress.present
          ? data.macAddress.value
          : this.macAddress,
      code: data.code.present ? data.code.value : this.code,
      username: data.username.present ? data.username.value : this.username,
      cluster: data.cluster.present ? data.cluster.value : this.cluster,
      branch: data.branch.present ? data.branch.value : this.branch,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserLoginData(')
          ..write('indexNo: $indexNo, ')
          ..write('userId: $userId, ')
          ..write('macAddress: $macAddress, ')
          ..write('code: $code, ')
          ..write('username: $username, ')
          ..write('cluster: $cluster, ')
          ..write('branch: $branch, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    userId,
    macAddress,
    code,
    username,
    cluster,
    branch,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserLoginData &&
          other.indexNo == this.indexNo &&
          other.userId == this.userId &&
          other.macAddress == this.macAddress &&
          other.code == this.code &&
          other.username == this.username &&
          other.cluster == this.cluster &&
          other.branch == this.branch &&
          other.status == this.status);
}

class UserLoginCompanion extends UpdateCompanion<UserLoginData> {
  final Value<int> indexNo;
  final Value<int?> userId;
  final Value<String> macAddress;
  final Value<String> code;
  final Value<String> username;
  final Value<String?> cluster;
  final Value<String?> branch;
  final Value<String?> status;
  const UserLoginCompanion({
    this.indexNo = const Value.absent(),
    this.userId = const Value.absent(),
    this.macAddress = const Value.absent(),
    this.code = const Value.absent(),
    this.username = const Value.absent(),
    this.cluster = const Value.absent(),
    this.branch = const Value.absent(),
    this.status = const Value.absent(),
  });
  UserLoginCompanion.insert({
    this.indexNo = const Value.absent(),
    this.userId = const Value.absent(),
    required String macAddress,
    required String code,
    required String username,
    this.cluster = const Value.absent(),
    this.branch = const Value.absent(),
    this.status = const Value.absent(),
  }) : macAddress = Value(macAddress),
       code = Value(code),
       username = Value(username);
  static Insertable<UserLoginData> custom({
    Expression<int>? indexNo,
    Expression<int>? userId,
    Expression<String>? macAddress,
    Expression<String>? code,
    Expression<String>? username,
    Expression<String>? cluster,
    Expression<String>? branch,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (userId != null) 'user_id': userId,
      if (macAddress != null) 'mac_address': macAddress,
      if (code != null) 'code': code,
      if (username != null) 'username': username,
      if (cluster != null) 'cluster': cluster,
      if (branch != null) 'branch': branch,
      if (status != null) 'status': status,
    });
  }

  UserLoginCompanion copyWith({
    Value<int>? indexNo,
    Value<int?>? userId,
    Value<String>? macAddress,
    Value<String>? code,
    Value<String>? username,
    Value<String?>? cluster,
    Value<String?>? branch,
    Value<String?>? status,
  }) {
    return UserLoginCompanion(
      indexNo: indexNo ?? this.indexNo,
      userId: userId ?? this.userId,
      macAddress: macAddress ?? this.macAddress,
      code: code ?? this.code,
      username: username ?? this.username,
      cluster: cluster ?? this.cluster,
      branch: branch ?? this.branch,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (macAddress.present) {
      map['mac_address'] = Variable<String>(macAddress.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (cluster.present) {
      map['cluster'] = Variable<String>(cluster.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserLoginCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('userId: $userId, ')
          ..write('macAddress: $macAddress, ')
          ..write('code: $code, ')
          ..write('username: $username, ')
          ..write('cluster: $cluster, ')
          ..write('branch: $branch, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $ChequeDetailsTable extends ChequeDetails
    with TableInfo<$ChequeDetailsTable, ChequeDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChequeDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _slNoMeta = const VerificationMeta('slNo');
  @override
  late final GeneratedColumn<String> slNo = GeneratedColumn<String>(
    'sl_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bankMeta = const VerificationMeta('bank');
  @override
  late final GeneratedColumn<String> bank = GeneratedColumn<String>(
    'bank',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accNoMeta = const VerificationMeta('accNo');
  @override
  late final GeneratedColumn<String> accNo = GeneratedColumn<String>(
    'acc_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chqNoMeta = const VerificationMeta('chqNo');
  @override
  late final GeneratedColumn<String> chqNo = GeneratedColumn<String>(
    'chq_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chqDateMeta = const VerificationMeta(
    'chqDate',
  );
  @override
  late final GeneratedColumn<String> chqDate = GeneratedColumn<String>(
    'chq_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isUploadMeta = const VerificationMeta(
    'isUpload',
  );
  @override
  late final GeneratedColumn<bool> isUpload = GeneratedColumn<bool>(
    'is_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    slNo,
    customerCode,
    bank,
    branch,
    accNo,
    chqNo,
    chqDate,
    amount,
    type,
    isUpload,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cheque_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChequeDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('sl_no')) {
      context.handle(
        _slNoMeta,
        slNo.isAcceptableOrUnknown(data['sl_no']!, _slNoMeta),
      );
    } else if (isInserting) {
      context.missing(_slNoMeta);
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerCodeMeta);
    }
    if (data.containsKey('bank')) {
      context.handle(
        _bankMeta,
        bank.isAcceptableOrUnknown(data['bank']!, _bankMeta),
      );
    } else if (isInserting) {
      context.missing(_bankMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    } else if (isInserting) {
      context.missing(_branchMeta);
    }
    if (data.containsKey('acc_no')) {
      context.handle(
        _accNoMeta,
        accNo.isAcceptableOrUnknown(data['acc_no']!, _accNoMeta),
      );
    } else if (isInserting) {
      context.missing(_accNoMeta);
    }
    if (data.containsKey('chq_no')) {
      context.handle(
        _chqNoMeta,
        chqNo.isAcceptableOrUnknown(data['chq_no']!, _chqNoMeta),
      );
    } else if (isInserting) {
      context.missing(_chqNoMeta);
    }
    if (data.containsKey('chq_date')) {
      context.handle(
        _chqDateMeta,
        chqDate.isAcceptableOrUnknown(data['chq_date']!, _chqDateMeta),
      );
    } else if (isInserting) {
      context.missing(_chqDateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('is_upload')) {
      context.handle(
        _isUploadMeta,
        isUpload.isAcceptableOrUnknown(data['is_upload']!, _isUploadMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  ChequeDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChequeDetail(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      slNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sl_no'],
      )!,
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      bank: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      )!,
      accNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}acc_no'],
      )!,
      chqNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chq_no'],
      )!,
      chqDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chq_date'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      isUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upload'],
      )!,
    );
  }

  @override
  $ChequeDetailsTable createAlias(String alias) {
    return $ChequeDetailsTable(attachedDatabase, alias);
  }
}

class ChequeDetail extends DataClass implements Insertable<ChequeDetail> {
  final int indexNo;
  final String slNo;
  final String customerCode;
  final String bank;
  final String branch;
  final String accNo;
  final String chqNo;
  final String chqDate;
  final double amount;
  final String type;
  final bool isUpload;
  const ChequeDetail({
    required this.indexNo,
    required this.slNo,
    required this.customerCode,
    required this.bank,
    required this.branch,
    required this.accNo,
    required this.chqNo,
    required this.chqDate,
    required this.amount,
    required this.type,
    required this.isUpload,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['sl_no'] = Variable<String>(slNo);
    map['customer_code'] = Variable<String>(customerCode);
    map['bank'] = Variable<String>(bank);
    map['branch'] = Variable<String>(branch);
    map['acc_no'] = Variable<String>(accNo);
    map['chq_no'] = Variable<String>(chqNo);
    map['chq_date'] = Variable<String>(chqDate);
    map['amount'] = Variable<double>(amount);
    map['type'] = Variable<String>(type);
    map['is_upload'] = Variable<bool>(isUpload);
    return map;
  }

  ChequeDetailsCompanion toCompanion(bool nullToAbsent) {
    return ChequeDetailsCompanion(
      indexNo: Value(indexNo),
      slNo: Value(slNo),
      customerCode: Value(customerCode),
      bank: Value(bank),
      branch: Value(branch),
      accNo: Value(accNo),
      chqNo: Value(chqNo),
      chqDate: Value(chqDate),
      amount: Value(amount),
      type: Value(type),
      isUpload: Value(isUpload),
    );
  }

  factory ChequeDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChequeDetail(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      slNo: serializer.fromJson<String>(json['slNo']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      bank: serializer.fromJson<String>(json['bank']),
      branch: serializer.fromJson<String>(json['branch']),
      accNo: serializer.fromJson<String>(json['accNo']),
      chqNo: serializer.fromJson<String>(json['chqNo']),
      chqDate: serializer.fromJson<String>(json['chqDate']),
      amount: serializer.fromJson<double>(json['amount']),
      type: serializer.fromJson<String>(json['type']),
      isUpload: serializer.fromJson<bool>(json['isUpload']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'slNo': serializer.toJson<String>(slNo),
      'customerCode': serializer.toJson<String>(customerCode),
      'bank': serializer.toJson<String>(bank),
      'branch': serializer.toJson<String>(branch),
      'accNo': serializer.toJson<String>(accNo),
      'chqNo': serializer.toJson<String>(chqNo),
      'chqDate': serializer.toJson<String>(chqDate),
      'amount': serializer.toJson<double>(amount),
      'type': serializer.toJson<String>(type),
      'isUpload': serializer.toJson<bool>(isUpload),
    };
  }

  ChequeDetail copyWith({
    int? indexNo,
    String? slNo,
    String? customerCode,
    String? bank,
    String? branch,
    String? accNo,
    String? chqNo,
    String? chqDate,
    double? amount,
    String? type,
    bool? isUpload,
  }) => ChequeDetail(
    indexNo: indexNo ?? this.indexNo,
    slNo: slNo ?? this.slNo,
    customerCode: customerCode ?? this.customerCode,
    bank: bank ?? this.bank,
    branch: branch ?? this.branch,
    accNo: accNo ?? this.accNo,
    chqNo: chqNo ?? this.chqNo,
    chqDate: chqDate ?? this.chqDate,
    amount: amount ?? this.amount,
    type: type ?? this.type,
    isUpload: isUpload ?? this.isUpload,
  );
  ChequeDetail copyWithCompanion(ChequeDetailsCompanion data) {
    return ChequeDetail(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      slNo: data.slNo.present ? data.slNo.value : this.slNo,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      bank: data.bank.present ? data.bank.value : this.bank,
      branch: data.branch.present ? data.branch.value : this.branch,
      accNo: data.accNo.present ? data.accNo.value : this.accNo,
      chqNo: data.chqNo.present ? data.chqNo.value : this.chqNo,
      chqDate: data.chqDate.present ? data.chqDate.value : this.chqDate,
      amount: data.amount.present ? data.amount.value : this.amount,
      type: data.type.present ? data.type.value : this.type,
      isUpload: data.isUpload.present ? data.isUpload.value : this.isUpload,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChequeDetail(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('customerCode: $customerCode, ')
          ..write('bank: $bank, ')
          ..write('branch: $branch, ')
          ..write('accNo: $accNo, ')
          ..write('chqNo: $chqNo, ')
          ..write('chqDate: $chqDate, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('isUpload: $isUpload')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    slNo,
    customerCode,
    bank,
    branch,
    accNo,
    chqNo,
    chqDate,
    amount,
    type,
    isUpload,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChequeDetail &&
          other.indexNo == this.indexNo &&
          other.slNo == this.slNo &&
          other.customerCode == this.customerCode &&
          other.bank == this.bank &&
          other.branch == this.branch &&
          other.accNo == this.accNo &&
          other.chqNo == this.chqNo &&
          other.chqDate == this.chqDate &&
          other.amount == this.amount &&
          other.type == this.type &&
          other.isUpload == this.isUpload);
}

class ChequeDetailsCompanion extends UpdateCompanion<ChequeDetail> {
  final Value<int> indexNo;
  final Value<String> slNo;
  final Value<String> customerCode;
  final Value<String> bank;
  final Value<String> branch;
  final Value<String> accNo;
  final Value<String> chqNo;
  final Value<String> chqDate;
  final Value<double> amount;
  final Value<String> type;
  final Value<bool> isUpload;
  const ChequeDetailsCompanion({
    this.indexNo = const Value.absent(),
    this.slNo = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.bank = const Value.absent(),
    this.branch = const Value.absent(),
    this.accNo = const Value.absent(),
    this.chqNo = const Value.absent(),
    this.chqDate = const Value.absent(),
    this.amount = const Value.absent(),
    this.type = const Value.absent(),
    this.isUpload = const Value.absent(),
  });
  ChequeDetailsCompanion.insert({
    this.indexNo = const Value.absent(),
    required String slNo,
    required String customerCode,
    required String bank,
    required String branch,
    required String accNo,
    required String chqNo,
    required String chqDate,
    required double amount,
    required String type,
    this.isUpload = const Value.absent(),
  }) : slNo = Value(slNo),
       customerCode = Value(customerCode),
       bank = Value(bank),
       branch = Value(branch),
       accNo = Value(accNo),
       chqNo = Value(chqNo),
       chqDate = Value(chqDate),
       amount = Value(amount),
       type = Value(type);
  static Insertable<ChequeDetail> custom({
    Expression<int>? indexNo,
    Expression<String>? slNo,
    Expression<String>? customerCode,
    Expression<String>? bank,
    Expression<String>? branch,
    Expression<String>? accNo,
    Expression<String>? chqNo,
    Expression<String>? chqDate,
    Expression<double>? amount,
    Expression<String>? type,
    Expression<bool>? isUpload,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (slNo != null) 'sl_no': slNo,
      if (customerCode != null) 'customer_code': customerCode,
      if (bank != null) 'bank': bank,
      if (branch != null) 'branch': branch,
      if (accNo != null) 'acc_no': accNo,
      if (chqNo != null) 'chq_no': chqNo,
      if (chqDate != null) 'chq_date': chqDate,
      if (amount != null) 'amount': amount,
      if (type != null) 'type': type,
      if (isUpload != null) 'is_upload': isUpload,
    });
  }

  ChequeDetailsCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? slNo,
    Value<String>? customerCode,
    Value<String>? bank,
    Value<String>? branch,
    Value<String>? accNo,
    Value<String>? chqNo,
    Value<String>? chqDate,
    Value<double>? amount,
    Value<String>? type,
    Value<bool>? isUpload,
  }) {
    return ChequeDetailsCompanion(
      indexNo: indexNo ?? this.indexNo,
      slNo: slNo ?? this.slNo,
      customerCode: customerCode ?? this.customerCode,
      bank: bank ?? this.bank,
      branch: branch ?? this.branch,
      accNo: accNo ?? this.accNo,
      chqNo: chqNo ?? this.chqNo,
      chqDate: chqDate ?? this.chqDate,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      isUpload: isUpload ?? this.isUpload,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (slNo.present) {
      map['sl_no'] = Variable<String>(slNo.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (bank.present) {
      map['bank'] = Variable<String>(bank.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (accNo.present) {
      map['acc_no'] = Variable<String>(accNo.value);
    }
    if (chqNo.present) {
      map['chq_no'] = Variable<String>(chqNo.value);
    }
    if (chqDate.present) {
      map['chq_date'] = Variable<String>(chqDate.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (isUpload.present) {
      map['is_upload'] = Variable<bool>(isUpload.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChequeDetailsCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('slNo: $slNo, ')
          ..write('customerCode: $customerCode, ')
          ..write('bank: $bank, ')
          ..write('branch: $branch, ')
          ..write('accNo: $accNo, ')
          ..write('chqNo: $chqNo, ')
          ..write('chqDate: $chqDate, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('isUpload: $isUpload')
          ..write(')'))
        .toString();
  }
}

class $ArrearsListTable extends ArrearsList
    with TableInfo<$ArrearsListTable, ArrearsListData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArrearsListTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _mobRefMeta = const VerificationMeta('mobRef');
  @override
  late final GeneratedColumn<String> mobRef = GeneratedColumn<String>(
    'mob_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nnoMeta = const VerificationMeta('nno');
  @override
  late final GeneratedColumn<String> nno = GeneratedColumn<String>(
    'nno',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agrNoMeta = const VerificationMeta('agrNo');
  @override
  late final GeneratedColumn<String> agrNo = GeneratedColumn<String>(
    'agr_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nicMeta = const VerificationMeta('nic');
  @override
  late final GeneratedColumn<String> nic = GeneratedColumn<String>(
    'nic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tpMeta = const VerificationMeta('tp');
  @override
  late final GeneratedColumn<String> tp = GeneratedColumn<String>(
    'tp',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totPaidMeta = const VerificationMeta(
    'totPaid',
  );
  @override
  late final GeneratedColumn<String> totPaid = GeneratedColumn<String>(
    'tot_paid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totBalMeta = const VerificationMeta('totBal');
  @override
  late final GeneratedColumn<String> totBal = GeneratedColumn<String>(
    'tot_bal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _balanceMeta = const VerificationMeta(
    'balance',
  );
  @override
  late final GeneratedColumn<String> balance = GeneratedColumn<String>(
    'balance',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storeIdMeta = const VerificationMeta(
    'storeId',
  );
  @override
  late final GeneratedColumn<String> storeId = GeneratedColumn<String>(
    'store_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _installmentMeta = const VerificationMeta(
    'installment',
  );
  @override
  late final GeneratedColumn<String> installment = GeneratedColumn<String>(
    'installment',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _otherChargersMeta = const VerificationMeta(
    'otherChargers',
  );
  @override
  late final GeneratedColumn<String> otherChargers = GeneratedColumn<String>(
    'other_chargers',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _penaltyMeta = const VerificationMeta(
    'penalty',
  );
  @override
  late final GeneratedColumn<String> penalty = GeneratedColumn<String>(
    'penalty',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rootMeta = const VerificationMeta('root');
  @override
  late final GeneratedColumn<String> root = GeneratedColumn<String>(
    'root',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    mobRef,
    nno,
    agrNo,
    customerId,
    customerName,
    address,
    nic,
    tp,
    totPaid,
    totBal,
    balance,
    storeId,
    installment,
    otherChargers,
    penalty,
    root,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'arrears_list';
  @override
  VerificationContext validateIntegrity(
    Insertable<ArrearsListData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('mob_ref')) {
      context.handle(
        _mobRefMeta,
        mobRef.isAcceptableOrUnknown(data['mob_ref']!, _mobRefMeta),
      );
    } else if (isInserting) {
      context.missing(_mobRefMeta);
    }
    if (data.containsKey('nno')) {
      context.handle(
        _nnoMeta,
        nno.isAcceptableOrUnknown(data['nno']!, _nnoMeta),
      );
    }
    if (data.containsKey('agr_no')) {
      context.handle(
        _agrNoMeta,
        agrNo.isAcceptableOrUnknown(data['agr_no']!, _agrNoMeta),
      );
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('nic')) {
      context.handle(
        _nicMeta,
        nic.isAcceptableOrUnknown(data['nic']!, _nicMeta),
      );
    }
    if (data.containsKey('tp')) {
      context.handle(_tpMeta, tp.isAcceptableOrUnknown(data['tp']!, _tpMeta));
    }
    if (data.containsKey('tot_paid')) {
      context.handle(
        _totPaidMeta,
        totPaid.isAcceptableOrUnknown(data['tot_paid']!, _totPaidMeta),
      );
    }
    if (data.containsKey('tot_bal')) {
      context.handle(
        _totBalMeta,
        totBal.isAcceptableOrUnknown(data['tot_bal']!, _totBalMeta),
      );
    }
    if (data.containsKey('balance')) {
      context.handle(
        _balanceMeta,
        balance.isAcceptableOrUnknown(data['balance']!, _balanceMeta),
      );
    }
    if (data.containsKey('store_id')) {
      context.handle(
        _storeIdMeta,
        storeId.isAcceptableOrUnknown(data['store_id']!, _storeIdMeta),
      );
    }
    if (data.containsKey('installment')) {
      context.handle(
        _installmentMeta,
        installment.isAcceptableOrUnknown(
          data['installment']!,
          _installmentMeta,
        ),
      );
    }
    if (data.containsKey('other_chargers')) {
      context.handle(
        _otherChargersMeta,
        otherChargers.isAcceptableOrUnknown(
          data['other_chargers']!,
          _otherChargersMeta,
        ),
      );
    }
    if (data.containsKey('penalty')) {
      context.handle(
        _penaltyMeta,
        penalty.isAcceptableOrUnknown(data['penalty']!, _penaltyMeta),
      );
    }
    if (data.containsKey('root')) {
      context.handle(
        _rootMeta,
        root.isAcceptableOrUnknown(data['root']!, _rootMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  ArrearsListData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ArrearsListData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      mobRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mob_ref'],
      )!,
      nno: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nno'],
      ),
      agrNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agr_no'],
      ),
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      ),
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      nic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nic'],
      ),
      tp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tp'],
      ),
      totPaid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tot_paid'],
      ),
      totBal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tot_bal'],
      ),
      balance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}balance'],
      ),
      storeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_id'],
      ),
      installment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}installment'],
      ),
      otherChargers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}other_chargers'],
      ),
      penalty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}penalty'],
      ),
      root: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}root'],
      ),
    );
  }

  @override
  $ArrearsListTable createAlias(String alias) {
    return $ArrearsListTable(attachedDatabase, alias);
  }
}

class ArrearsListData extends DataClass implements Insertable<ArrearsListData> {
  final int indexNo;
  final String mobRef;
  final String? nno;
  final String? agrNo;
  final String? customerId;
  final String? customerName;
  final String? address;
  final String? nic;
  final String? tp;
  final String? totPaid;
  final String? totBal;
  final String? balance;
  final String? storeId;
  final String? installment;
  final String? otherChargers;
  final String? penalty;
  final String? root;
  const ArrearsListData({
    required this.indexNo,
    required this.mobRef,
    this.nno,
    this.agrNo,
    this.customerId,
    this.customerName,
    this.address,
    this.nic,
    this.tp,
    this.totPaid,
    this.totBal,
    this.balance,
    this.storeId,
    this.installment,
    this.otherChargers,
    this.penalty,
    this.root,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['mob_ref'] = Variable<String>(mobRef);
    if (!nullToAbsent || nno != null) {
      map['nno'] = Variable<String>(nno);
    }
    if (!nullToAbsent || agrNo != null) {
      map['agr_no'] = Variable<String>(agrNo);
    }
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    if (!nullToAbsent || customerName != null) {
      map['customer_name'] = Variable<String>(customerName);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || nic != null) {
      map['nic'] = Variable<String>(nic);
    }
    if (!nullToAbsent || tp != null) {
      map['tp'] = Variable<String>(tp);
    }
    if (!nullToAbsent || totPaid != null) {
      map['tot_paid'] = Variable<String>(totPaid);
    }
    if (!nullToAbsent || totBal != null) {
      map['tot_bal'] = Variable<String>(totBal);
    }
    if (!nullToAbsent || balance != null) {
      map['balance'] = Variable<String>(balance);
    }
    if (!nullToAbsent || storeId != null) {
      map['store_id'] = Variable<String>(storeId);
    }
    if (!nullToAbsent || installment != null) {
      map['installment'] = Variable<String>(installment);
    }
    if (!nullToAbsent || otherChargers != null) {
      map['other_chargers'] = Variable<String>(otherChargers);
    }
    if (!nullToAbsent || penalty != null) {
      map['penalty'] = Variable<String>(penalty);
    }
    if (!nullToAbsent || root != null) {
      map['root'] = Variable<String>(root);
    }
    return map;
  }

  ArrearsListCompanion toCompanion(bool nullToAbsent) {
    return ArrearsListCompanion(
      indexNo: Value(indexNo),
      mobRef: Value(mobRef),
      nno: nno == null && nullToAbsent ? const Value.absent() : Value(nno),
      agrNo: agrNo == null && nullToAbsent
          ? const Value.absent()
          : Value(agrNo),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      customerName: customerName == null && nullToAbsent
          ? const Value.absent()
          : Value(customerName),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      nic: nic == null && nullToAbsent ? const Value.absent() : Value(nic),
      tp: tp == null && nullToAbsent ? const Value.absent() : Value(tp),
      totPaid: totPaid == null && nullToAbsent
          ? const Value.absent()
          : Value(totPaid),
      totBal: totBal == null && nullToAbsent
          ? const Value.absent()
          : Value(totBal),
      balance: balance == null && nullToAbsent
          ? const Value.absent()
          : Value(balance),
      storeId: storeId == null && nullToAbsent
          ? const Value.absent()
          : Value(storeId),
      installment: installment == null && nullToAbsent
          ? const Value.absent()
          : Value(installment),
      otherChargers: otherChargers == null && nullToAbsent
          ? const Value.absent()
          : Value(otherChargers),
      penalty: penalty == null && nullToAbsent
          ? const Value.absent()
          : Value(penalty),
      root: root == null && nullToAbsent ? const Value.absent() : Value(root),
    );
  }

  factory ArrearsListData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ArrearsListData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      mobRef: serializer.fromJson<String>(json['mobRef']),
      nno: serializer.fromJson<String?>(json['nno']),
      agrNo: serializer.fromJson<String?>(json['agrNo']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      customerName: serializer.fromJson<String?>(json['customerName']),
      address: serializer.fromJson<String?>(json['address']),
      nic: serializer.fromJson<String?>(json['nic']),
      tp: serializer.fromJson<String?>(json['tp']),
      totPaid: serializer.fromJson<String?>(json['totPaid']),
      totBal: serializer.fromJson<String?>(json['totBal']),
      balance: serializer.fromJson<String?>(json['balance']),
      storeId: serializer.fromJson<String?>(json['storeId']),
      installment: serializer.fromJson<String?>(json['installment']),
      otherChargers: serializer.fromJson<String?>(json['otherChargers']),
      penalty: serializer.fromJson<String?>(json['penalty']),
      root: serializer.fromJson<String?>(json['root']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'mobRef': serializer.toJson<String>(mobRef),
      'nno': serializer.toJson<String?>(nno),
      'agrNo': serializer.toJson<String?>(agrNo),
      'customerId': serializer.toJson<String?>(customerId),
      'customerName': serializer.toJson<String?>(customerName),
      'address': serializer.toJson<String?>(address),
      'nic': serializer.toJson<String?>(nic),
      'tp': serializer.toJson<String?>(tp),
      'totPaid': serializer.toJson<String?>(totPaid),
      'totBal': serializer.toJson<String?>(totBal),
      'balance': serializer.toJson<String?>(balance),
      'storeId': serializer.toJson<String?>(storeId),
      'installment': serializer.toJson<String?>(installment),
      'otherChargers': serializer.toJson<String?>(otherChargers),
      'penalty': serializer.toJson<String?>(penalty),
      'root': serializer.toJson<String?>(root),
    };
  }

  ArrearsListData copyWith({
    int? indexNo,
    String? mobRef,
    Value<String?> nno = const Value.absent(),
    Value<String?> agrNo = const Value.absent(),
    Value<String?> customerId = const Value.absent(),
    Value<String?> customerName = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> nic = const Value.absent(),
    Value<String?> tp = const Value.absent(),
    Value<String?> totPaid = const Value.absent(),
    Value<String?> totBal = const Value.absent(),
    Value<String?> balance = const Value.absent(),
    Value<String?> storeId = const Value.absent(),
    Value<String?> installment = const Value.absent(),
    Value<String?> otherChargers = const Value.absent(),
    Value<String?> penalty = const Value.absent(),
    Value<String?> root = const Value.absent(),
  }) => ArrearsListData(
    indexNo: indexNo ?? this.indexNo,
    mobRef: mobRef ?? this.mobRef,
    nno: nno.present ? nno.value : this.nno,
    agrNo: agrNo.present ? agrNo.value : this.agrNo,
    customerId: customerId.present ? customerId.value : this.customerId,
    customerName: customerName.present ? customerName.value : this.customerName,
    address: address.present ? address.value : this.address,
    nic: nic.present ? nic.value : this.nic,
    tp: tp.present ? tp.value : this.tp,
    totPaid: totPaid.present ? totPaid.value : this.totPaid,
    totBal: totBal.present ? totBal.value : this.totBal,
    balance: balance.present ? balance.value : this.balance,
    storeId: storeId.present ? storeId.value : this.storeId,
    installment: installment.present ? installment.value : this.installment,
    otherChargers: otherChargers.present
        ? otherChargers.value
        : this.otherChargers,
    penalty: penalty.present ? penalty.value : this.penalty,
    root: root.present ? root.value : this.root,
  );
  ArrearsListData copyWithCompanion(ArrearsListCompanion data) {
    return ArrearsListData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      mobRef: data.mobRef.present ? data.mobRef.value : this.mobRef,
      nno: data.nno.present ? data.nno.value : this.nno,
      agrNo: data.agrNo.present ? data.agrNo.value : this.agrNo,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      address: data.address.present ? data.address.value : this.address,
      nic: data.nic.present ? data.nic.value : this.nic,
      tp: data.tp.present ? data.tp.value : this.tp,
      totPaid: data.totPaid.present ? data.totPaid.value : this.totPaid,
      totBal: data.totBal.present ? data.totBal.value : this.totBal,
      balance: data.balance.present ? data.balance.value : this.balance,
      storeId: data.storeId.present ? data.storeId.value : this.storeId,
      installment: data.installment.present
          ? data.installment.value
          : this.installment,
      otherChargers: data.otherChargers.present
          ? data.otherChargers.value
          : this.otherChargers,
      penalty: data.penalty.present ? data.penalty.value : this.penalty,
      root: data.root.present ? data.root.value : this.root,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ArrearsListData(')
          ..write('indexNo: $indexNo, ')
          ..write('mobRef: $mobRef, ')
          ..write('nno: $nno, ')
          ..write('agrNo: $agrNo, ')
          ..write('customerId: $customerId, ')
          ..write('customerName: $customerName, ')
          ..write('address: $address, ')
          ..write('nic: $nic, ')
          ..write('tp: $tp, ')
          ..write('totPaid: $totPaid, ')
          ..write('totBal: $totBal, ')
          ..write('balance: $balance, ')
          ..write('storeId: $storeId, ')
          ..write('installment: $installment, ')
          ..write('otherChargers: $otherChargers, ')
          ..write('penalty: $penalty, ')
          ..write('root: $root')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    mobRef,
    nno,
    agrNo,
    customerId,
    customerName,
    address,
    nic,
    tp,
    totPaid,
    totBal,
    balance,
    storeId,
    installment,
    otherChargers,
    penalty,
    root,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArrearsListData &&
          other.indexNo == this.indexNo &&
          other.mobRef == this.mobRef &&
          other.nno == this.nno &&
          other.agrNo == this.agrNo &&
          other.customerId == this.customerId &&
          other.customerName == this.customerName &&
          other.address == this.address &&
          other.nic == this.nic &&
          other.tp == this.tp &&
          other.totPaid == this.totPaid &&
          other.totBal == this.totBal &&
          other.balance == this.balance &&
          other.storeId == this.storeId &&
          other.installment == this.installment &&
          other.otherChargers == this.otherChargers &&
          other.penalty == this.penalty &&
          other.root == this.root);
}

class ArrearsListCompanion extends UpdateCompanion<ArrearsListData> {
  final Value<int> indexNo;
  final Value<String> mobRef;
  final Value<String?> nno;
  final Value<String?> agrNo;
  final Value<String?> customerId;
  final Value<String?> customerName;
  final Value<String?> address;
  final Value<String?> nic;
  final Value<String?> tp;
  final Value<String?> totPaid;
  final Value<String?> totBal;
  final Value<String?> balance;
  final Value<String?> storeId;
  final Value<String?> installment;
  final Value<String?> otherChargers;
  final Value<String?> penalty;
  final Value<String?> root;
  const ArrearsListCompanion({
    this.indexNo = const Value.absent(),
    this.mobRef = const Value.absent(),
    this.nno = const Value.absent(),
    this.agrNo = const Value.absent(),
    this.customerId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.address = const Value.absent(),
    this.nic = const Value.absent(),
    this.tp = const Value.absent(),
    this.totPaid = const Value.absent(),
    this.totBal = const Value.absent(),
    this.balance = const Value.absent(),
    this.storeId = const Value.absent(),
    this.installment = const Value.absent(),
    this.otherChargers = const Value.absent(),
    this.penalty = const Value.absent(),
    this.root = const Value.absent(),
  });
  ArrearsListCompanion.insert({
    this.indexNo = const Value.absent(),
    required String mobRef,
    this.nno = const Value.absent(),
    this.agrNo = const Value.absent(),
    this.customerId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.address = const Value.absent(),
    this.nic = const Value.absent(),
    this.tp = const Value.absent(),
    this.totPaid = const Value.absent(),
    this.totBal = const Value.absent(),
    this.balance = const Value.absent(),
    this.storeId = const Value.absent(),
    this.installment = const Value.absent(),
    this.otherChargers = const Value.absent(),
    this.penalty = const Value.absent(),
    this.root = const Value.absent(),
  }) : mobRef = Value(mobRef);
  static Insertable<ArrearsListData> custom({
    Expression<int>? indexNo,
    Expression<String>? mobRef,
    Expression<String>? nno,
    Expression<String>? agrNo,
    Expression<String>? customerId,
    Expression<String>? customerName,
    Expression<String>? address,
    Expression<String>? nic,
    Expression<String>? tp,
    Expression<String>? totPaid,
    Expression<String>? totBal,
    Expression<String>? balance,
    Expression<String>? storeId,
    Expression<String>? installment,
    Expression<String>? otherChargers,
    Expression<String>? penalty,
    Expression<String>? root,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (mobRef != null) 'mob_ref': mobRef,
      if (nno != null) 'nno': nno,
      if (agrNo != null) 'agr_no': agrNo,
      if (customerId != null) 'customer_id': customerId,
      if (customerName != null) 'customer_name': customerName,
      if (address != null) 'address': address,
      if (nic != null) 'nic': nic,
      if (tp != null) 'tp': tp,
      if (totPaid != null) 'tot_paid': totPaid,
      if (totBal != null) 'tot_bal': totBal,
      if (balance != null) 'balance': balance,
      if (storeId != null) 'store_id': storeId,
      if (installment != null) 'installment': installment,
      if (otherChargers != null) 'other_chargers': otherChargers,
      if (penalty != null) 'penalty': penalty,
      if (root != null) 'root': root,
    });
  }

  ArrearsListCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? mobRef,
    Value<String?>? nno,
    Value<String?>? agrNo,
    Value<String?>? customerId,
    Value<String?>? customerName,
    Value<String?>? address,
    Value<String?>? nic,
    Value<String?>? tp,
    Value<String?>? totPaid,
    Value<String?>? totBal,
    Value<String?>? balance,
    Value<String?>? storeId,
    Value<String?>? installment,
    Value<String?>? otherChargers,
    Value<String?>? penalty,
    Value<String?>? root,
  }) {
    return ArrearsListCompanion(
      indexNo: indexNo ?? this.indexNo,
      mobRef: mobRef ?? this.mobRef,
      nno: nno ?? this.nno,
      agrNo: agrNo ?? this.agrNo,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      address: address ?? this.address,
      nic: nic ?? this.nic,
      tp: tp ?? this.tp,
      totPaid: totPaid ?? this.totPaid,
      totBal: totBal ?? this.totBal,
      balance: balance ?? this.balance,
      storeId: storeId ?? this.storeId,
      installment: installment ?? this.installment,
      otherChargers: otherChargers ?? this.otherChargers,
      penalty: penalty ?? this.penalty,
      root: root ?? this.root,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (mobRef.present) {
      map['mob_ref'] = Variable<String>(mobRef.value);
    }
    if (nno.present) {
      map['nno'] = Variable<String>(nno.value);
    }
    if (agrNo.present) {
      map['agr_no'] = Variable<String>(agrNo.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (nic.present) {
      map['nic'] = Variable<String>(nic.value);
    }
    if (tp.present) {
      map['tp'] = Variable<String>(tp.value);
    }
    if (totPaid.present) {
      map['tot_paid'] = Variable<String>(totPaid.value);
    }
    if (totBal.present) {
      map['tot_bal'] = Variable<String>(totBal.value);
    }
    if (balance.present) {
      map['balance'] = Variable<String>(balance.value);
    }
    if (storeId.present) {
      map['store_id'] = Variable<String>(storeId.value);
    }
    if (installment.present) {
      map['installment'] = Variable<String>(installment.value);
    }
    if (otherChargers.present) {
      map['other_chargers'] = Variable<String>(otherChargers.value);
    }
    if (penalty.present) {
      map['penalty'] = Variable<String>(penalty.value);
    }
    if (root.present) {
      map['root'] = Variable<String>(root.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArrearsListCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('mobRef: $mobRef, ')
          ..write('nno: $nno, ')
          ..write('agrNo: $agrNo, ')
          ..write('customerId: $customerId, ')
          ..write('customerName: $customerName, ')
          ..write('address: $address, ')
          ..write('nic: $nic, ')
          ..write('tp: $tp, ')
          ..write('totPaid: $totPaid, ')
          ..write('totBal: $totBal, ')
          ..write('balance: $balance, ')
          ..write('storeId: $storeId, ')
          ..write('installment: $installment, ')
          ..write('otherChargers: $otherChargers, ')
          ..write('penalty: $penalty, ')
          ..write('root: $root')
          ..write(')'))
        .toString();
  }
}

class $ArrearsListItemTable extends ArrearsListItem
    with TableInfo<$ArrearsListItemTable, ArrearsListItemData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArrearsListItemTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _mobRefMeta = const VerificationMeta('mobRef');
  @override
  late final GeneratedColumn<String> mobRef = GeneratedColumn<String>(
    'mob_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [indexNo, mobRef, itemName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'arrears_list_item';
  @override
  VerificationContext validateIntegrity(
    Insertable<ArrearsListItemData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('mob_ref')) {
      context.handle(
        _mobRefMeta,
        mobRef.isAcceptableOrUnknown(data['mob_ref']!, _mobRefMeta),
      );
    } else if (isInserting) {
      context.missing(_mobRefMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  ArrearsListItemData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ArrearsListItemData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      mobRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mob_ref'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
    );
  }

  @override
  $ArrearsListItemTable createAlias(String alias) {
    return $ArrearsListItemTable(attachedDatabase, alias);
  }
}

class ArrearsListItemData extends DataClass
    implements Insertable<ArrearsListItemData> {
  final int indexNo;
  final String mobRef;
  final String itemName;
  const ArrearsListItemData({
    required this.indexNo,
    required this.mobRef,
    required this.itemName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['mob_ref'] = Variable<String>(mobRef);
    map['item_name'] = Variable<String>(itemName);
    return map;
  }

  ArrearsListItemCompanion toCompanion(bool nullToAbsent) {
    return ArrearsListItemCompanion(
      indexNo: Value(indexNo),
      mobRef: Value(mobRef),
      itemName: Value(itemName),
    );
  }

  factory ArrearsListItemData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ArrearsListItemData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      mobRef: serializer.fromJson<String>(json['mobRef']),
      itemName: serializer.fromJson<String>(json['itemName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'mobRef': serializer.toJson<String>(mobRef),
      'itemName': serializer.toJson<String>(itemName),
    };
  }

  ArrearsListItemData copyWith({
    int? indexNo,
    String? mobRef,
    String? itemName,
  }) => ArrearsListItemData(
    indexNo: indexNo ?? this.indexNo,
    mobRef: mobRef ?? this.mobRef,
    itemName: itemName ?? this.itemName,
  );
  ArrearsListItemData copyWithCompanion(ArrearsListItemCompanion data) {
    return ArrearsListItemData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      mobRef: data.mobRef.present ? data.mobRef.value : this.mobRef,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ArrearsListItemData(')
          ..write('indexNo: $indexNo, ')
          ..write('mobRef: $mobRef, ')
          ..write('itemName: $itemName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(indexNo, mobRef, itemName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArrearsListItemData &&
          other.indexNo == this.indexNo &&
          other.mobRef == this.mobRef &&
          other.itemName == this.itemName);
}

class ArrearsListItemCompanion extends UpdateCompanion<ArrearsListItemData> {
  final Value<int> indexNo;
  final Value<String> mobRef;
  final Value<String> itemName;
  const ArrearsListItemCompanion({
    this.indexNo = const Value.absent(),
    this.mobRef = const Value.absent(),
    this.itemName = const Value.absent(),
  });
  ArrearsListItemCompanion.insert({
    this.indexNo = const Value.absent(),
    required String mobRef,
    required String itemName,
  }) : mobRef = Value(mobRef),
       itemName = Value(itemName);
  static Insertable<ArrearsListItemData> custom({
    Expression<int>? indexNo,
    Expression<String>? mobRef,
    Expression<String>? itemName,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (mobRef != null) 'mob_ref': mobRef,
      if (itemName != null) 'item_name': itemName,
    });
  }

  ArrearsListItemCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? mobRef,
    Value<String>? itemName,
  }) {
    return ArrearsListItemCompanion(
      indexNo: indexNo ?? this.indexNo,
      mobRef: mobRef ?? this.mobRef,
      itemName: itemName ?? this.itemName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (mobRef.present) {
      map['mob_ref'] = Variable<String>(mobRef.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArrearsListItemCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('mobRef: $mobRef, ')
          ..write('itemName: $itemName')
          ..write(')'))
        .toString();
  }
}

class $ReceiptTable extends Receipt with TableInfo<$ReceiptTable, ReceiptData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReceiptTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _receiptNoMeta = const VerificationMeta(
    'receiptNo',
  );
  @override
  late final GeneratedColumn<int> receiptNo = GeneratedColumn<int>(
    'receipt_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nnoMeta = const VerificationMeta('nno');
  @override
  late final GeneratedColumn<int> nno = GeneratedColumn<int>(
    'nno',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<String> time = GeneratedColumn<String>(
    'time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sesCodeMeta = const VerificationMeta(
    'sesCode',
  );
  @override
  late final GeneratedColumn<int> sesCode = GeneratedColumn<int>(
    'ses_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agreementNoMeta = const VerificationMeta(
    'agreementNo',
  );
  @override
  late final GeneratedColumn<String> agreementNo = GeneratedColumn<String>(
    'agreement_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payTypeMeta = const VerificationMeta(
    'payType',
  );
  @override
  late final GeneratedColumn<String> payType = GeneratedColumn<String>(
    'pay_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chequeAmountMeta = const VerificationMeta(
    'chequeAmount',
  );
  @override
  late final GeneratedColumn<double> chequeAmount = GeneratedColumn<double>(
    'cheque_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cashAmountMeta = const VerificationMeta(
    'cashAmount',
  );
  @override
  late final GeneratedColumn<double> cashAmount = GeneratedColumn<double>(
    'cash_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<String> latitude = GeneratedColumn<String>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<String> longitude = GeneratedColumn<String>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isUploadMeta = const VerificationMeta(
    'isUpload',
  );
  @override
  late final GeneratedColumn<bool> isUpload = GeneratedColumn<bool>(
    'is_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    receiptNo,
    date,
    nno,
    time,
    sesCode,
    agreementNo,
    customerId,
    amount,
    paidAmount,
    payType,
    chequeAmount,
    cashAmount,
    latitude,
    longitude,
    status,
    isUpload,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'receipt';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReceiptData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('receipt_no')) {
      context.handle(
        _receiptNoMeta,
        receiptNo.isAcceptableOrUnknown(data['receipt_no']!, _receiptNoMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('nno')) {
      context.handle(
        _nnoMeta,
        nno.isAcceptableOrUnknown(data['nno']!, _nnoMeta),
      );
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    }
    if (data.containsKey('ses_code')) {
      context.handle(
        _sesCodeMeta,
        sesCode.isAcceptableOrUnknown(data['ses_code']!, _sesCodeMeta),
      );
    }
    if (data.containsKey('agreement_no')) {
      context.handle(
        _agreementNoMeta,
        agreementNo.isAcceptableOrUnknown(
          data['agreement_no']!,
          _agreementNoMeta,
        ),
      );
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    }
    if (data.containsKey('pay_type')) {
      context.handle(
        _payTypeMeta,
        payType.isAcceptableOrUnknown(data['pay_type']!, _payTypeMeta),
      );
    }
    if (data.containsKey('cheque_amount')) {
      context.handle(
        _chequeAmountMeta,
        chequeAmount.isAcceptableOrUnknown(
          data['cheque_amount']!,
          _chequeAmountMeta,
        ),
      );
    }
    if (data.containsKey('cash_amount')) {
      context.handle(
        _cashAmountMeta,
        cashAmount.isAcceptableOrUnknown(data['cash_amount']!, _cashAmountMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_upload')) {
      context.handle(
        _isUploadMeta,
        isUpload.isAcceptableOrUnknown(data['is_upload']!, _isUploadMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {receiptNo};
  @override
  ReceiptData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReceiptData(
      receiptNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}receipt_no'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      ),
      nno: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nno'],
      ),
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time'],
      ),
      sesCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ses_code'],
      ),
      agreementNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agreement_no'],
      ),
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      ),
      payType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pay_type'],
      ),
      chequeAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cheque_amount'],
      ),
      cashAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cash_amount'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}longitude'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      isUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upload'],
      )!,
    );
  }

  @override
  $ReceiptTable createAlias(String alias) {
    return $ReceiptTable(attachedDatabase, alias);
  }
}

class ReceiptData extends DataClass implements Insertable<ReceiptData> {
  final int receiptNo;
  final String? date;
  final int? nno;
  final String? time;
  final int? sesCode;
  final String? agreementNo;
  final String? customerId;
  final double? amount;
  final double? paidAmount;
  final String? payType;
  final double? chequeAmount;
  final double? cashAmount;
  final String? latitude;
  final String? longitude;
  final String? status;
  final bool isUpload;
  const ReceiptData({
    required this.receiptNo,
    this.date,
    this.nno,
    this.time,
    this.sesCode,
    this.agreementNo,
    this.customerId,
    this.amount,
    this.paidAmount,
    this.payType,
    this.chequeAmount,
    this.cashAmount,
    this.latitude,
    this.longitude,
    this.status,
    required this.isUpload,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['receipt_no'] = Variable<int>(receiptNo);
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<String>(date);
    }
    if (!nullToAbsent || nno != null) {
      map['nno'] = Variable<int>(nno);
    }
    if (!nullToAbsent || time != null) {
      map['time'] = Variable<String>(time);
    }
    if (!nullToAbsent || sesCode != null) {
      map['ses_code'] = Variable<int>(sesCode);
    }
    if (!nullToAbsent || agreementNo != null) {
      map['agreement_no'] = Variable<String>(agreementNo);
    }
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || paidAmount != null) {
      map['paid_amount'] = Variable<double>(paidAmount);
    }
    if (!nullToAbsent || payType != null) {
      map['pay_type'] = Variable<String>(payType);
    }
    if (!nullToAbsent || chequeAmount != null) {
      map['cheque_amount'] = Variable<double>(chequeAmount);
    }
    if (!nullToAbsent || cashAmount != null) {
      map['cash_amount'] = Variable<double>(cashAmount);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<String>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<String>(longitude);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    map['is_upload'] = Variable<bool>(isUpload);
    return map;
  }

  ReceiptCompanion toCompanion(bool nullToAbsent) {
    return ReceiptCompanion(
      receiptNo: Value(receiptNo),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      nno: nno == null && nullToAbsent ? const Value.absent() : Value(nno),
      time: time == null && nullToAbsent ? const Value.absent() : Value(time),
      sesCode: sesCode == null && nullToAbsent
          ? const Value.absent()
          : Value(sesCode),
      agreementNo: agreementNo == null && nullToAbsent
          ? const Value.absent()
          : Value(agreementNo),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      paidAmount: paidAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAmount),
      payType: payType == null && nullToAbsent
          ? const Value.absent()
          : Value(payType),
      chequeAmount: chequeAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(chequeAmount),
      cashAmount: cashAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(cashAmount),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      isUpload: Value(isUpload),
    );
  }

  factory ReceiptData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReceiptData(
      receiptNo: serializer.fromJson<int>(json['receiptNo']),
      date: serializer.fromJson<String?>(json['date']),
      nno: serializer.fromJson<int?>(json['nno']),
      time: serializer.fromJson<String?>(json['time']),
      sesCode: serializer.fromJson<int?>(json['sesCode']),
      agreementNo: serializer.fromJson<String?>(json['agreementNo']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      amount: serializer.fromJson<double?>(json['amount']),
      paidAmount: serializer.fromJson<double?>(json['paidAmount']),
      payType: serializer.fromJson<String?>(json['payType']),
      chequeAmount: serializer.fromJson<double?>(json['chequeAmount']),
      cashAmount: serializer.fromJson<double?>(json['cashAmount']),
      latitude: serializer.fromJson<String?>(json['latitude']),
      longitude: serializer.fromJson<String?>(json['longitude']),
      status: serializer.fromJson<String?>(json['status']),
      isUpload: serializer.fromJson<bool>(json['isUpload']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'receiptNo': serializer.toJson<int>(receiptNo),
      'date': serializer.toJson<String?>(date),
      'nno': serializer.toJson<int?>(nno),
      'time': serializer.toJson<String?>(time),
      'sesCode': serializer.toJson<int?>(sesCode),
      'agreementNo': serializer.toJson<String?>(agreementNo),
      'customerId': serializer.toJson<String?>(customerId),
      'amount': serializer.toJson<double?>(amount),
      'paidAmount': serializer.toJson<double?>(paidAmount),
      'payType': serializer.toJson<String?>(payType),
      'chequeAmount': serializer.toJson<double?>(chequeAmount),
      'cashAmount': serializer.toJson<double?>(cashAmount),
      'latitude': serializer.toJson<String?>(latitude),
      'longitude': serializer.toJson<String?>(longitude),
      'status': serializer.toJson<String?>(status),
      'isUpload': serializer.toJson<bool>(isUpload),
    };
  }

  ReceiptData copyWith({
    int? receiptNo,
    Value<String?> date = const Value.absent(),
    Value<int?> nno = const Value.absent(),
    Value<String?> time = const Value.absent(),
    Value<int?> sesCode = const Value.absent(),
    Value<String?> agreementNo = const Value.absent(),
    Value<String?> customerId = const Value.absent(),
    Value<double?> amount = const Value.absent(),
    Value<double?> paidAmount = const Value.absent(),
    Value<String?> payType = const Value.absent(),
    Value<double?> chequeAmount = const Value.absent(),
    Value<double?> cashAmount = const Value.absent(),
    Value<String?> latitude = const Value.absent(),
    Value<String?> longitude = const Value.absent(),
    Value<String?> status = const Value.absent(),
    bool? isUpload,
  }) => ReceiptData(
    receiptNo: receiptNo ?? this.receiptNo,
    date: date.present ? date.value : this.date,
    nno: nno.present ? nno.value : this.nno,
    time: time.present ? time.value : this.time,
    sesCode: sesCode.present ? sesCode.value : this.sesCode,
    agreementNo: agreementNo.present ? agreementNo.value : this.agreementNo,
    customerId: customerId.present ? customerId.value : this.customerId,
    amount: amount.present ? amount.value : this.amount,
    paidAmount: paidAmount.present ? paidAmount.value : this.paidAmount,
    payType: payType.present ? payType.value : this.payType,
    chequeAmount: chequeAmount.present ? chequeAmount.value : this.chequeAmount,
    cashAmount: cashAmount.present ? cashAmount.value : this.cashAmount,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    status: status.present ? status.value : this.status,
    isUpload: isUpload ?? this.isUpload,
  );
  ReceiptData copyWithCompanion(ReceiptCompanion data) {
    return ReceiptData(
      receiptNo: data.receiptNo.present ? data.receiptNo.value : this.receiptNo,
      date: data.date.present ? data.date.value : this.date,
      nno: data.nno.present ? data.nno.value : this.nno,
      time: data.time.present ? data.time.value : this.time,
      sesCode: data.sesCode.present ? data.sesCode.value : this.sesCode,
      agreementNo: data.agreementNo.present
          ? data.agreementNo.value
          : this.agreementNo,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      amount: data.amount.present ? data.amount.value : this.amount,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
      payType: data.payType.present ? data.payType.value : this.payType,
      chequeAmount: data.chequeAmount.present
          ? data.chequeAmount.value
          : this.chequeAmount,
      cashAmount: data.cashAmount.present
          ? data.cashAmount.value
          : this.cashAmount,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      status: data.status.present ? data.status.value : this.status,
      isUpload: data.isUpload.present ? data.isUpload.value : this.isUpload,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReceiptData(')
          ..write('receiptNo: $receiptNo, ')
          ..write('date: $date, ')
          ..write('nno: $nno, ')
          ..write('time: $time, ')
          ..write('sesCode: $sesCode, ')
          ..write('agreementNo: $agreementNo, ')
          ..write('customerId: $customerId, ')
          ..write('amount: $amount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('payType: $payType, ')
          ..write('chequeAmount: $chequeAmount, ')
          ..write('cashAmount: $cashAmount, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    receiptNo,
    date,
    nno,
    time,
    sesCode,
    agreementNo,
    customerId,
    amount,
    paidAmount,
    payType,
    chequeAmount,
    cashAmount,
    latitude,
    longitude,
    status,
    isUpload,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReceiptData &&
          other.receiptNo == this.receiptNo &&
          other.date == this.date &&
          other.nno == this.nno &&
          other.time == this.time &&
          other.sesCode == this.sesCode &&
          other.agreementNo == this.agreementNo &&
          other.customerId == this.customerId &&
          other.amount == this.amount &&
          other.paidAmount == this.paidAmount &&
          other.payType == this.payType &&
          other.chequeAmount == this.chequeAmount &&
          other.cashAmount == this.cashAmount &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.status == this.status &&
          other.isUpload == this.isUpload);
}

class ReceiptCompanion extends UpdateCompanion<ReceiptData> {
  final Value<int> receiptNo;
  final Value<String?> date;
  final Value<int?> nno;
  final Value<String?> time;
  final Value<int?> sesCode;
  final Value<String?> agreementNo;
  final Value<String?> customerId;
  final Value<double?> amount;
  final Value<double?> paidAmount;
  final Value<String?> payType;
  final Value<double?> chequeAmount;
  final Value<double?> cashAmount;
  final Value<String?> latitude;
  final Value<String?> longitude;
  final Value<String?> status;
  final Value<bool> isUpload;
  const ReceiptCompanion({
    this.receiptNo = const Value.absent(),
    this.date = const Value.absent(),
    this.nno = const Value.absent(),
    this.time = const Value.absent(),
    this.sesCode = const Value.absent(),
    this.agreementNo = const Value.absent(),
    this.customerId = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.payType = const Value.absent(),
    this.chequeAmount = const Value.absent(),
    this.cashAmount = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
  });
  ReceiptCompanion.insert({
    this.receiptNo = const Value.absent(),
    this.date = const Value.absent(),
    this.nno = const Value.absent(),
    this.time = const Value.absent(),
    this.sesCode = const Value.absent(),
    this.agreementNo = const Value.absent(),
    this.customerId = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.payType = const Value.absent(),
    this.chequeAmount = const Value.absent(),
    this.cashAmount = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
  });
  static Insertable<ReceiptData> custom({
    Expression<int>? receiptNo,
    Expression<String>? date,
    Expression<int>? nno,
    Expression<String>? time,
    Expression<int>? sesCode,
    Expression<String>? agreementNo,
    Expression<String>? customerId,
    Expression<double>? amount,
    Expression<double>? paidAmount,
    Expression<String>? payType,
    Expression<double>? chequeAmount,
    Expression<double>? cashAmount,
    Expression<String>? latitude,
    Expression<String>? longitude,
    Expression<String>? status,
    Expression<bool>? isUpload,
  }) {
    return RawValuesInsertable({
      if (receiptNo != null) 'receipt_no': receiptNo,
      if (date != null) 'date': date,
      if (nno != null) 'nno': nno,
      if (time != null) 'time': time,
      if (sesCode != null) 'ses_code': sesCode,
      if (agreementNo != null) 'agreement_no': agreementNo,
      if (customerId != null) 'customer_id': customerId,
      if (amount != null) 'amount': amount,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (payType != null) 'pay_type': payType,
      if (chequeAmount != null) 'cheque_amount': chequeAmount,
      if (cashAmount != null) 'cash_amount': cashAmount,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (status != null) 'status': status,
      if (isUpload != null) 'is_upload': isUpload,
    });
  }

  ReceiptCompanion copyWith({
    Value<int>? receiptNo,
    Value<String?>? date,
    Value<int?>? nno,
    Value<String?>? time,
    Value<int?>? sesCode,
    Value<String?>? agreementNo,
    Value<String?>? customerId,
    Value<double?>? amount,
    Value<double?>? paidAmount,
    Value<String?>? payType,
    Value<double?>? chequeAmount,
    Value<double?>? cashAmount,
    Value<String?>? latitude,
    Value<String?>? longitude,
    Value<String?>? status,
    Value<bool>? isUpload,
  }) {
    return ReceiptCompanion(
      receiptNo: receiptNo ?? this.receiptNo,
      date: date ?? this.date,
      nno: nno ?? this.nno,
      time: time ?? this.time,
      sesCode: sesCode ?? this.sesCode,
      agreementNo: agreementNo ?? this.agreementNo,
      customerId: customerId ?? this.customerId,
      amount: amount ?? this.amount,
      paidAmount: paidAmount ?? this.paidAmount,
      payType: payType ?? this.payType,
      chequeAmount: chequeAmount ?? this.chequeAmount,
      cashAmount: cashAmount ?? this.cashAmount,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      isUpload: isUpload ?? this.isUpload,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (receiptNo.present) {
      map['receipt_no'] = Variable<int>(receiptNo.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (nno.present) {
      map['nno'] = Variable<int>(nno.value);
    }
    if (time.present) {
      map['time'] = Variable<String>(time.value);
    }
    if (sesCode.present) {
      map['ses_code'] = Variable<int>(sesCode.value);
    }
    if (agreementNo.present) {
      map['agreement_no'] = Variable<String>(agreementNo.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    if (payType.present) {
      map['pay_type'] = Variable<String>(payType.value);
    }
    if (chequeAmount.present) {
      map['cheque_amount'] = Variable<double>(chequeAmount.value);
    }
    if (cashAmount.present) {
      map['cash_amount'] = Variable<double>(cashAmount.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<String>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<String>(longitude.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isUpload.present) {
      map['is_upload'] = Variable<bool>(isUpload.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReceiptCompanion(')
          ..write('receiptNo: $receiptNo, ')
          ..write('date: $date, ')
          ..write('nno: $nno, ')
          ..write('time: $time, ')
          ..write('sesCode: $sesCode, ')
          ..write('agreementNo: $agreementNo, ')
          ..write('customerId: $customerId, ')
          ..write('amount: $amount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('payType: $payType, ')
          ..write('chequeAmount: $chequeAmount, ')
          ..write('cashAmount: $cashAmount, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload')
          ..write(')'))
        .toString();
  }
}

class $ReceiptHistoryTable extends ReceiptHistory
    with TableInfo<$ReceiptHistoryTable, ReceiptHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReceiptHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _receiptNoMeta = const VerificationMeta(
    'receiptNo',
  );
  @override
  late final GeneratedColumn<String> receiptNo = GeneratedColumn<String>(
    'receipt_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<String> time = GeneratedColumn<String>(
    'time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sesCodeMeta = const VerificationMeta(
    'sesCode',
  );
  @override
  late final GeneratedColumn<int> sesCode = GeneratedColumn<int>(
    'ses_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agreementNoMeta = const VerificationMeta(
    'agreementNo',
  );
  @override
  late final GeneratedColumn<String> agreementNo = GeneratedColumn<String>(
    'agreement_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payTypeMeta = const VerificationMeta(
    'payType',
  );
  @override
  late final GeneratedColumn<String> payType = GeneratedColumn<String>(
    'pay_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chequeNoMeta = const VerificationMeta(
    'chequeNo',
  );
  @override
  late final GeneratedColumn<String> chequeNo = GeneratedColumn<String>(
    'cheque_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chequeDateMeta = const VerificationMeta(
    'chequeDate',
  );
  @override
  late final GeneratedColumn<String> chequeDate = GeneratedColumn<String>(
    'cheque_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bankMeta = const VerificationMeta('bank');
  @override
  late final GeneratedColumn<String> bank = GeneratedColumn<String>(
    'bank',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accountNoMeta = const VerificationMeta(
    'accountNo',
  );
  @override
  late final GeneratedColumn<String> accountNo = GeneratedColumn<String>(
    'account_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<String> latitude = GeneratedColumn<String>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<String> longitude = GeneratedColumn<String>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    receiptNo,
    date,
    time,
    sesCode,
    agreementNo,
    amount,
    paidAmount,
    payType,
    chequeNo,
    chequeDate,
    bank,
    branch,
    accountNo,
    latitude,
    longitude,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'receipt_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReceiptHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('receipt_no')) {
      context.handle(
        _receiptNoMeta,
        receiptNo.isAcceptableOrUnknown(data['receipt_no']!, _receiptNoMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    }
    if (data.containsKey('ses_code')) {
      context.handle(
        _sesCodeMeta,
        sesCode.isAcceptableOrUnknown(data['ses_code']!, _sesCodeMeta),
      );
    }
    if (data.containsKey('agreement_no')) {
      context.handle(
        _agreementNoMeta,
        agreementNo.isAcceptableOrUnknown(
          data['agreement_no']!,
          _agreementNoMeta,
        ),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    }
    if (data.containsKey('pay_type')) {
      context.handle(
        _payTypeMeta,
        payType.isAcceptableOrUnknown(data['pay_type']!, _payTypeMeta),
      );
    }
    if (data.containsKey('cheque_no')) {
      context.handle(
        _chequeNoMeta,
        chequeNo.isAcceptableOrUnknown(data['cheque_no']!, _chequeNoMeta),
      );
    }
    if (data.containsKey('cheque_date')) {
      context.handle(
        _chequeDateMeta,
        chequeDate.isAcceptableOrUnknown(data['cheque_date']!, _chequeDateMeta),
      );
    }
    if (data.containsKey('bank')) {
      context.handle(
        _bankMeta,
        bank.isAcceptableOrUnknown(data['bank']!, _bankMeta),
      );
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    }
    if (data.containsKey('account_no')) {
      context.handle(
        _accountNoMeta,
        accountNo.isAcceptableOrUnknown(data['account_no']!, _accountNoMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  ReceiptHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReceiptHistoryData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      receiptNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_no'],
      ),
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      ),
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time'],
      ),
      sesCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ses_code'],
      ),
      agreementNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agreement_no'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      ),
      payType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pay_type'],
      ),
      chequeNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cheque_no'],
      ),
      chequeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cheque_date'],
      ),
      bank: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank'],
      ),
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      ),
      accountNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_no'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}longitude'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
    );
  }

  @override
  $ReceiptHistoryTable createAlias(String alias) {
    return $ReceiptHistoryTable(attachedDatabase, alias);
  }
}

class ReceiptHistoryData extends DataClass
    implements Insertable<ReceiptHistoryData> {
  final int indexNo;
  final String? receiptNo;
  final String? date;
  final String? time;
  final int? sesCode;
  final String? agreementNo;
  final double? amount;
  final double? paidAmount;
  final String? payType;
  final String? chequeNo;
  final String? chequeDate;
  final String? bank;
  final String? branch;
  final String? accountNo;
  final String? latitude;
  final String? longitude;
  final String? status;
  const ReceiptHistoryData({
    required this.indexNo,
    this.receiptNo,
    this.date,
    this.time,
    this.sesCode,
    this.agreementNo,
    this.amount,
    this.paidAmount,
    this.payType,
    this.chequeNo,
    this.chequeDate,
    this.bank,
    this.branch,
    this.accountNo,
    this.latitude,
    this.longitude,
    this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    if (!nullToAbsent || receiptNo != null) {
      map['receipt_no'] = Variable<String>(receiptNo);
    }
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<String>(date);
    }
    if (!nullToAbsent || time != null) {
      map['time'] = Variable<String>(time);
    }
    if (!nullToAbsent || sesCode != null) {
      map['ses_code'] = Variable<int>(sesCode);
    }
    if (!nullToAbsent || agreementNo != null) {
      map['agreement_no'] = Variable<String>(agreementNo);
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || paidAmount != null) {
      map['paid_amount'] = Variable<double>(paidAmount);
    }
    if (!nullToAbsent || payType != null) {
      map['pay_type'] = Variable<String>(payType);
    }
    if (!nullToAbsent || chequeNo != null) {
      map['cheque_no'] = Variable<String>(chequeNo);
    }
    if (!nullToAbsent || chequeDate != null) {
      map['cheque_date'] = Variable<String>(chequeDate);
    }
    if (!nullToAbsent || bank != null) {
      map['bank'] = Variable<String>(bank);
    }
    if (!nullToAbsent || branch != null) {
      map['branch'] = Variable<String>(branch);
    }
    if (!nullToAbsent || accountNo != null) {
      map['account_no'] = Variable<String>(accountNo);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<String>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<String>(longitude);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    return map;
  }

  ReceiptHistoryCompanion toCompanion(bool nullToAbsent) {
    return ReceiptHistoryCompanion(
      indexNo: Value(indexNo),
      receiptNo: receiptNo == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptNo),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      time: time == null && nullToAbsent ? const Value.absent() : Value(time),
      sesCode: sesCode == null && nullToAbsent
          ? const Value.absent()
          : Value(sesCode),
      agreementNo: agreementNo == null && nullToAbsent
          ? const Value.absent()
          : Value(agreementNo),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      paidAmount: paidAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAmount),
      payType: payType == null && nullToAbsent
          ? const Value.absent()
          : Value(payType),
      chequeNo: chequeNo == null && nullToAbsent
          ? const Value.absent()
          : Value(chequeNo),
      chequeDate: chequeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(chequeDate),
      bank: bank == null && nullToAbsent ? const Value.absent() : Value(bank),
      branch: branch == null && nullToAbsent
          ? const Value.absent()
          : Value(branch),
      accountNo: accountNo == null && nullToAbsent
          ? const Value.absent()
          : Value(accountNo),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
    );
  }

  factory ReceiptHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReceiptHistoryData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      receiptNo: serializer.fromJson<String?>(json['receiptNo']),
      date: serializer.fromJson<String?>(json['date']),
      time: serializer.fromJson<String?>(json['time']),
      sesCode: serializer.fromJson<int?>(json['sesCode']),
      agreementNo: serializer.fromJson<String?>(json['agreementNo']),
      amount: serializer.fromJson<double?>(json['amount']),
      paidAmount: serializer.fromJson<double?>(json['paidAmount']),
      payType: serializer.fromJson<String?>(json['payType']),
      chequeNo: serializer.fromJson<String?>(json['chequeNo']),
      chequeDate: serializer.fromJson<String?>(json['chequeDate']),
      bank: serializer.fromJson<String?>(json['bank']),
      branch: serializer.fromJson<String?>(json['branch']),
      accountNo: serializer.fromJson<String?>(json['accountNo']),
      latitude: serializer.fromJson<String?>(json['latitude']),
      longitude: serializer.fromJson<String?>(json['longitude']),
      status: serializer.fromJson<String?>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'receiptNo': serializer.toJson<String?>(receiptNo),
      'date': serializer.toJson<String?>(date),
      'time': serializer.toJson<String?>(time),
      'sesCode': serializer.toJson<int?>(sesCode),
      'agreementNo': serializer.toJson<String?>(agreementNo),
      'amount': serializer.toJson<double?>(amount),
      'paidAmount': serializer.toJson<double?>(paidAmount),
      'payType': serializer.toJson<String?>(payType),
      'chequeNo': serializer.toJson<String?>(chequeNo),
      'chequeDate': serializer.toJson<String?>(chequeDate),
      'bank': serializer.toJson<String?>(bank),
      'branch': serializer.toJson<String?>(branch),
      'accountNo': serializer.toJson<String?>(accountNo),
      'latitude': serializer.toJson<String?>(latitude),
      'longitude': serializer.toJson<String?>(longitude),
      'status': serializer.toJson<String?>(status),
    };
  }

  ReceiptHistoryData copyWith({
    int? indexNo,
    Value<String?> receiptNo = const Value.absent(),
    Value<String?> date = const Value.absent(),
    Value<String?> time = const Value.absent(),
    Value<int?> sesCode = const Value.absent(),
    Value<String?> agreementNo = const Value.absent(),
    Value<double?> amount = const Value.absent(),
    Value<double?> paidAmount = const Value.absent(),
    Value<String?> payType = const Value.absent(),
    Value<String?> chequeNo = const Value.absent(),
    Value<String?> chequeDate = const Value.absent(),
    Value<String?> bank = const Value.absent(),
    Value<String?> branch = const Value.absent(),
    Value<String?> accountNo = const Value.absent(),
    Value<String?> latitude = const Value.absent(),
    Value<String?> longitude = const Value.absent(),
    Value<String?> status = const Value.absent(),
  }) => ReceiptHistoryData(
    indexNo: indexNo ?? this.indexNo,
    receiptNo: receiptNo.present ? receiptNo.value : this.receiptNo,
    date: date.present ? date.value : this.date,
    time: time.present ? time.value : this.time,
    sesCode: sesCode.present ? sesCode.value : this.sesCode,
    agreementNo: agreementNo.present ? agreementNo.value : this.agreementNo,
    amount: amount.present ? amount.value : this.amount,
    paidAmount: paidAmount.present ? paidAmount.value : this.paidAmount,
    payType: payType.present ? payType.value : this.payType,
    chequeNo: chequeNo.present ? chequeNo.value : this.chequeNo,
    chequeDate: chequeDate.present ? chequeDate.value : this.chequeDate,
    bank: bank.present ? bank.value : this.bank,
    branch: branch.present ? branch.value : this.branch,
    accountNo: accountNo.present ? accountNo.value : this.accountNo,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    status: status.present ? status.value : this.status,
  );
  ReceiptHistoryData copyWithCompanion(ReceiptHistoryCompanion data) {
    return ReceiptHistoryData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      receiptNo: data.receiptNo.present ? data.receiptNo.value : this.receiptNo,
      date: data.date.present ? data.date.value : this.date,
      time: data.time.present ? data.time.value : this.time,
      sesCode: data.sesCode.present ? data.sesCode.value : this.sesCode,
      agreementNo: data.agreementNo.present
          ? data.agreementNo.value
          : this.agreementNo,
      amount: data.amount.present ? data.amount.value : this.amount,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
      payType: data.payType.present ? data.payType.value : this.payType,
      chequeNo: data.chequeNo.present ? data.chequeNo.value : this.chequeNo,
      chequeDate: data.chequeDate.present
          ? data.chequeDate.value
          : this.chequeDate,
      bank: data.bank.present ? data.bank.value : this.bank,
      branch: data.branch.present ? data.branch.value : this.branch,
      accountNo: data.accountNo.present ? data.accountNo.value : this.accountNo,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReceiptHistoryData(')
          ..write('indexNo: $indexNo, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('date: $date, ')
          ..write('time: $time, ')
          ..write('sesCode: $sesCode, ')
          ..write('agreementNo: $agreementNo, ')
          ..write('amount: $amount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('payType: $payType, ')
          ..write('chequeNo: $chequeNo, ')
          ..write('chequeDate: $chequeDate, ')
          ..write('bank: $bank, ')
          ..write('branch: $branch, ')
          ..write('accountNo: $accountNo, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    receiptNo,
    date,
    time,
    sesCode,
    agreementNo,
    amount,
    paidAmount,
    payType,
    chequeNo,
    chequeDate,
    bank,
    branch,
    accountNo,
    latitude,
    longitude,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReceiptHistoryData &&
          other.indexNo == this.indexNo &&
          other.receiptNo == this.receiptNo &&
          other.date == this.date &&
          other.time == this.time &&
          other.sesCode == this.sesCode &&
          other.agreementNo == this.agreementNo &&
          other.amount == this.amount &&
          other.paidAmount == this.paidAmount &&
          other.payType == this.payType &&
          other.chequeNo == this.chequeNo &&
          other.chequeDate == this.chequeDate &&
          other.bank == this.bank &&
          other.branch == this.branch &&
          other.accountNo == this.accountNo &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.status == this.status);
}

class ReceiptHistoryCompanion extends UpdateCompanion<ReceiptHistoryData> {
  final Value<int> indexNo;
  final Value<String?> receiptNo;
  final Value<String?> date;
  final Value<String?> time;
  final Value<int?> sesCode;
  final Value<String?> agreementNo;
  final Value<double?> amount;
  final Value<double?> paidAmount;
  final Value<String?> payType;
  final Value<String?> chequeNo;
  final Value<String?> chequeDate;
  final Value<String?> bank;
  final Value<String?> branch;
  final Value<String?> accountNo;
  final Value<String?> latitude;
  final Value<String?> longitude;
  final Value<String?> status;
  const ReceiptHistoryCompanion({
    this.indexNo = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.date = const Value.absent(),
    this.time = const Value.absent(),
    this.sesCode = const Value.absent(),
    this.agreementNo = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.payType = const Value.absent(),
    this.chequeNo = const Value.absent(),
    this.chequeDate = const Value.absent(),
    this.bank = const Value.absent(),
    this.branch = const Value.absent(),
    this.accountNo = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
  });
  ReceiptHistoryCompanion.insert({
    this.indexNo = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.date = const Value.absent(),
    this.time = const Value.absent(),
    this.sesCode = const Value.absent(),
    this.agreementNo = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.payType = const Value.absent(),
    this.chequeNo = const Value.absent(),
    this.chequeDate = const Value.absent(),
    this.bank = const Value.absent(),
    this.branch = const Value.absent(),
    this.accountNo = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
  });
  static Insertable<ReceiptHistoryData> custom({
    Expression<int>? indexNo,
    Expression<String>? receiptNo,
    Expression<String>? date,
    Expression<String>? time,
    Expression<int>? sesCode,
    Expression<String>? agreementNo,
    Expression<double>? amount,
    Expression<double>? paidAmount,
    Expression<String>? payType,
    Expression<String>? chequeNo,
    Expression<String>? chequeDate,
    Expression<String>? bank,
    Expression<String>? branch,
    Expression<String>? accountNo,
    Expression<String>? latitude,
    Expression<String>? longitude,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (receiptNo != null) 'receipt_no': receiptNo,
      if (date != null) 'date': date,
      if (time != null) 'time': time,
      if (sesCode != null) 'ses_code': sesCode,
      if (agreementNo != null) 'agreement_no': agreementNo,
      if (amount != null) 'amount': amount,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (payType != null) 'pay_type': payType,
      if (chequeNo != null) 'cheque_no': chequeNo,
      if (chequeDate != null) 'cheque_date': chequeDate,
      if (bank != null) 'bank': bank,
      if (branch != null) 'branch': branch,
      if (accountNo != null) 'account_no': accountNo,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (status != null) 'status': status,
    });
  }

  ReceiptHistoryCompanion copyWith({
    Value<int>? indexNo,
    Value<String?>? receiptNo,
    Value<String?>? date,
    Value<String?>? time,
    Value<int?>? sesCode,
    Value<String?>? agreementNo,
    Value<double?>? amount,
    Value<double?>? paidAmount,
    Value<String?>? payType,
    Value<String?>? chequeNo,
    Value<String?>? chequeDate,
    Value<String?>? bank,
    Value<String?>? branch,
    Value<String?>? accountNo,
    Value<String?>? latitude,
    Value<String?>? longitude,
    Value<String?>? status,
  }) {
    return ReceiptHistoryCompanion(
      indexNo: indexNo ?? this.indexNo,
      receiptNo: receiptNo ?? this.receiptNo,
      date: date ?? this.date,
      time: time ?? this.time,
      sesCode: sesCode ?? this.sesCode,
      agreementNo: agreementNo ?? this.agreementNo,
      amount: amount ?? this.amount,
      paidAmount: paidAmount ?? this.paidAmount,
      payType: payType ?? this.payType,
      chequeNo: chequeNo ?? this.chequeNo,
      chequeDate: chequeDate ?? this.chequeDate,
      bank: bank ?? this.bank,
      branch: branch ?? this.branch,
      accountNo: accountNo ?? this.accountNo,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (receiptNo.present) {
      map['receipt_no'] = Variable<String>(receiptNo.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (time.present) {
      map['time'] = Variable<String>(time.value);
    }
    if (sesCode.present) {
      map['ses_code'] = Variable<int>(sesCode.value);
    }
    if (agreementNo.present) {
      map['agreement_no'] = Variable<String>(agreementNo.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    if (payType.present) {
      map['pay_type'] = Variable<String>(payType.value);
    }
    if (chequeNo.present) {
      map['cheque_no'] = Variable<String>(chequeNo.value);
    }
    if (chequeDate.present) {
      map['cheque_date'] = Variable<String>(chequeDate.value);
    }
    if (bank.present) {
      map['bank'] = Variable<String>(bank.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (accountNo.present) {
      map['account_no'] = Variable<String>(accountNo.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<String>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<String>(longitude.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReceiptHistoryCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('date: $date, ')
          ..write('time: $time, ')
          ..write('sesCode: $sesCode, ')
          ..write('agreementNo: $agreementNo, ')
          ..write('amount: $amount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('payType: $payType, ')
          ..write('chequeNo: $chequeNo, ')
          ..write('chequeDate: $chequeDate, ')
          ..write('bank: $bank, ')
          ..write('branch: $branch, ')
          ..write('accountNo: $accountNo, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $CustomerVisitTableTable extends CustomerVisitTable
    with TableInfo<$CustomerVisitTableTable, CustomerVisitTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomerVisitTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _visitDateMeta = const VerificationMeta(
    'visitDate',
  );
  @override
  late final GeneratedColumn<String> visitDate = GeneratedColumn<String>(
    'visit_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _visitTimeMeta = const VerificationMeta(
    'visitTime',
  );
  @override
  late final GeneratedColumn<String> visitTime = GeneratedColumn<String>(
    'visit_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _otherReasonMeta = const VerificationMeta(
    'otherReason',
  );
  @override
  late final GeneratedColumn<String> otherReason = GeneratedColumn<String>(
    'other_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<String> latitude = GeneratedColumn<String>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<String> longitude = GeneratedColumn<String>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerCode,
    customerName,
    visitDate,
    visitTime,
    reason,
    otherReason,
    latitude,
    longitude,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customer_visit_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerVisitTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerCodeMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('visit_date')) {
      context.handle(
        _visitDateMeta,
        visitDate.isAcceptableOrUnknown(data['visit_date']!, _visitDateMeta),
      );
    } else if (isInserting) {
      context.missing(_visitDateMeta);
    }
    if (data.containsKey('visit_time')) {
      context.handle(
        _visitTimeMeta,
        visitTime.isAcceptableOrUnknown(data['visit_time']!, _visitTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_visitTimeMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('other_reason')) {
      context.handle(
        _otherReasonMeta,
        otherReason.isAcceptableOrUnknown(
          data['other_reason']!,
          _otherReasonMeta,
        ),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomerVisitTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerVisitTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      visitDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visit_date'],
      )!,
      visitTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visit_time'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      otherReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}other_reason'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}longitude'],
      ),
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $CustomerVisitTableTable createAlias(String alias) {
    return $CustomerVisitTableTable(attachedDatabase, alias);
  }
}

class CustomerVisitTableData extends DataClass
    implements Insertable<CustomerVisitTableData> {
  final int id;
  final String customerCode;
  final String customerName;
  final String visitDate;
  final String visitTime;
  final String? reason;
  final String? otherReason;
  final String? latitude;
  final String? longitude;
  final bool synced;
  const CustomerVisitTableData({
    required this.id,
    required this.customerCode,
    required this.customerName,
    required this.visitDate,
    required this.visitTime,
    this.reason,
    this.otherReason,
    this.latitude,
    this.longitude,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['customer_code'] = Variable<String>(customerCode);
    map['customer_name'] = Variable<String>(customerName);
    map['visit_date'] = Variable<String>(visitDate);
    map['visit_time'] = Variable<String>(visitTime);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || otherReason != null) {
      map['other_reason'] = Variable<String>(otherReason);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<String>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<String>(longitude);
    }
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  CustomerVisitTableCompanion toCompanion(bool nullToAbsent) {
    return CustomerVisitTableCompanion(
      id: Value(id),
      customerCode: Value(customerCode),
      customerName: Value(customerName),
      visitDate: Value(visitDate),
      visitTime: Value(visitTime),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      otherReason: otherReason == null && nullToAbsent
          ? const Value.absent()
          : Value(otherReason),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      synced: Value(synced),
    );
  }

  factory CustomerVisitTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerVisitTableData(
      id: serializer.fromJson<int>(json['id']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      customerName: serializer.fromJson<String>(json['customerName']),
      visitDate: serializer.fromJson<String>(json['visitDate']),
      visitTime: serializer.fromJson<String>(json['visitTime']),
      reason: serializer.fromJson<String?>(json['reason']),
      otherReason: serializer.fromJson<String?>(json['otherReason']),
      latitude: serializer.fromJson<String?>(json['latitude']),
      longitude: serializer.fromJson<String?>(json['longitude']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'customerCode': serializer.toJson<String>(customerCode),
      'customerName': serializer.toJson<String>(customerName),
      'visitDate': serializer.toJson<String>(visitDate),
      'visitTime': serializer.toJson<String>(visitTime),
      'reason': serializer.toJson<String?>(reason),
      'otherReason': serializer.toJson<String?>(otherReason),
      'latitude': serializer.toJson<String?>(latitude),
      'longitude': serializer.toJson<String?>(longitude),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  CustomerVisitTableData copyWith({
    int? id,
    String? customerCode,
    String? customerName,
    String? visitDate,
    String? visitTime,
    Value<String?> reason = const Value.absent(),
    Value<String?> otherReason = const Value.absent(),
    Value<String?> latitude = const Value.absent(),
    Value<String?> longitude = const Value.absent(),
    bool? synced,
  }) => CustomerVisitTableData(
    id: id ?? this.id,
    customerCode: customerCode ?? this.customerCode,
    customerName: customerName ?? this.customerName,
    visitDate: visitDate ?? this.visitDate,
    visitTime: visitTime ?? this.visitTime,
    reason: reason.present ? reason.value : this.reason,
    otherReason: otherReason.present ? otherReason.value : this.otherReason,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    synced: synced ?? this.synced,
  );
  CustomerVisitTableData copyWithCompanion(CustomerVisitTableCompanion data) {
    return CustomerVisitTableData(
      id: data.id.present ? data.id.value : this.id,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      visitDate: data.visitDate.present ? data.visitDate.value : this.visitDate,
      visitTime: data.visitTime.present ? data.visitTime.value : this.visitTime,
      reason: data.reason.present ? data.reason.value : this.reason,
      otherReason: data.otherReason.present
          ? data.otherReason.value
          : this.otherReason,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerVisitTableData(')
          ..write('id: $id, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerName: $customerName, ')
          ..write('visitDate: $visitDate, ')
          ..write('visitTime: $visitTime, ')
          ..write('reason: $reason, ')
          ..write('otherReason: $otherReason, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    customerCode,
    customerName,
    visitDate,
    visitTime,
    reason,
    otherReason,
    latitude,
    longitude,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerVisitTableData &&
          other.id == this.id &&
          other.customerCode == this.customerCode &&
          other.customerName == this.customerName &&
          other.visitDate == this.visitDate &&
          other.visitTime == this.visitTime &&
          other.reason == this.reason &&
          other.otherReason == this.otherReason &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.synced == this.synced);
}

class CustomerVisitTableCompanion
    extends UpdateCompanion<CustomerVisitTableData> {
  final Value<int> id;
  final Value<String> customerCode;
  final Value<String> customerName;
  final Value<String> visitDate;
  final Value<String> visitTime;
  final Value<String?> reason;
  final Value<String?> otherReason;
  final Value<String?> latitude;
  final Value<String?> longitude;
  final Value<bool> synced;
  const CustomerVisitTableCompanion({
    this.id = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerName = const Value.absent(),
    this.visitDate = const Value.absent(),
    this.visitTime = const Value.absent(),
    this.reason = const Value.absent(),
    this.otherReason = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.synced = const Value.absent(),
  });
  CustomerVisitTableCompanion.insert({
    this.id = const Value.absent(),
    required String customerCode,
    required String customerName,
    required String visitDate,
    required String visitTime,
    this.reason = const Value.absent(),
    this.otherReason = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.synced = const Value.absent(),
  }) : customerCode = Value(customerCode),
       customerName = Value(customerName),
       visitDate = Value(visitDate),
       visitTime = Value(visitTime);
  static Insertable<CustomerVisitTableData> custom({
    Expression<int>? id,
    Expression<String>? customerCode,
    Expression<String>? customerName,
    Expression<String>? visitDate,
    Expression<String>? visitTime,
    Expression<String>? reason,
    Expression<String>? otherReason,
    Expression<String>? latitude,
    Expression<String>? longitude,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerCode != null) 'customer_code': customerCode,
      if (customerName != null) 'customer_name': customerName,
      if (visitDate != null) 'visit_date': visitDate,
      if (visitTime != null) 'visit_time': visitTime,
      if (reason != null) 'reason': reason,
      if (otherReason != null) 'other_reason': otherReason,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (synced != null) 'synced': synced,
    });
  }

  CustomerVisitTableCompanion copyWith({
    Value<int>? id,
    Value<String>? customerCode,
    Value<String>? customerName,
    Value<String>? visitDate,
    Value<String>? visitTime,
    Value<String?>? reason,
    Value<String?>? otherReason,
    Value<String?>? latitude,
    Value<String?>? longitude,
    Value<bool>? synced,
  }) {
    return CustomerVisitTableCompanion(
      id: id ?? this.id,
      customerCode: customerCode ?? this.customerCode,
      customerName: customerName ?? this.customerName,
      visitDate: visitDate ?? this.visitDate,
      visitTime: visitTime ?? this.visitTime,
      reason: reason ?? this.reason,
      otherReason: otherReason ?? this.otherReason,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      synced: synced ?? this.synced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (visitDate.present) {
      map['visit_date'] = Variable<String>(visitDate.value);
    }
    if (visitTime.present) {
      map['visit_time'] = Variable<String>(visitTime.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (otherReason.present) {
      map['other_reason'] = Variable<String>(otherReason.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<String>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<String>(longitude.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomerVisitTableCompanion(')
          ..write('id: $id, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerName: $customerName, ')
          ..write('visitDate: $visitDate, ')
          ..write('visitTime: $visitTime, ')
          ..write('reason: $reason, ')
          ..write('otherReason: $otherReason, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }
}

class $LocationDataTableTable extends LocationDataTable
    with TableInfo<$LocationDataTableTable, LocationDataTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationDataTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<String> timestamp = GeneratedColumn<String>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clusterMeta = const VerificationMeta(
    'cluster',
  );
  @override
  late final GeneratedColumn<String> cluster = GeneratedColumn<String>(
    'cluster',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    latitude,
    longitude,
    accuracy,
    timestamp,
    branch,
    cluster,
    route,
    username,
    userId,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'location_data_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocationDataTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    } else if (isInserting) {
      context.missing(_accuracyMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    }
    if (data.containsKey('cluster')) {
      context.handle(
        _clusterMeta,
        cluster.isAcceptableOrUnknown(data['cluster']!, _clusterMeta),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocationDataTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocationDataTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timestamp'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      ),
      cluster: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cluster'],
      ),
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $LocationDataTableTable createAlias(String alias) {
    return $LocationDataTableTable(attachedDatabase, alias);
  }
}

class LocationDataTableData extends DataClass
    implements Insertable<LocationDataTableData> {
  final int id;
  final double latitude;
  final double longitude;
  final double accuracy;
  final String timestamp;
  final String? branch;
  final String? cluster;
  final String? route;
  final String? username;
  final String? userId;
  final bool synced;
  const LocationDataTableData({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.timestamp,
    this.branch,
    this.cluster,
    this.route,
    this.username,
    this.userId,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['accuracy'] = Variable<double>(accuracy);
    map['timestamp'] = Variable<String>(timestamp);
    if (!nullToAbsent || branch != null) {
      map['branch'] = Variable<String>(branch);
    }
    if (!nullToAbsent || cluster != null) {
      map['cluster'] = Variable<String>(cluster);
    }
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  LocationDataTableCompanion toCompanion(bool nullToAbsent) {
    return LocationDataTableCompanion(
      id: Value(id),
      latitude: Value(latitude),
      longitude: Value(longitude),
      accuracy: Value(accuracy),
      timestamp: Value(timestamp),
      branch: branch == null && nullToAbsent
          ? const Value.absent()
          : Value(branch),
      cluster: cluster == null && nullToAbsent
          ? const Value.absent()
          : Value(cluster),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      synced: Value(synced),
    );
  }

  factory LocationDataTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocationDataTableData(
      id: serializer.fromJson<int>(json['id']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      accuracy: serializer.fromJson<double>(json['accuracy']),
      timestamp: serializer.fromJson<String>(json['timestamp']),
      branch: serializer.fromJson<String?>(json['branch']),
      cluster: serializer.fromJson<String?>(json['cluster']),
      route: serializer.fromJson<String?>(json['route']),
      username: serializer.fromJson<String?>(json['username']),
      userId: serializer.fromJson<String?>(json['userId']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'accuracy': serializer.toJson<double>(accuracy),
      'timestamp': serializer.toJson<String>(timestamp),
      'branch': serializer.toJson<String?>(branch),
      'cluster': serializer.toJson<String?>(cluster),
      'route': serializer.toJson<String?>(route),
      'username': serializer.toJson<String?>(username),
      'userId': serializer.toJson<String?>(userId),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  LocationDataTableData copyWith({
    int? id,
    double? latitude,
    double? longitude,
    double? accuracy,
    String? timestamp,
    Value<String?> branch = const Value.absent(),
    Value<String?> cluster = const Value.absent(),
    Value<String?> route = const Value.absent(),
    Value<String?> username = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    bool? synced,
  }) => LocationDataTableData(
    id: id ?? this.id,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    accuracy: accuracy ?? this.accuracy,
    timestamp: timestamp ?? this.timestamp,
    branch: branch.present ? branch.value : this.branch,
    cluster: cluster.present ? cluster.value : this.cluster,
    route: route.present ? route.value : this.route,
    username: username.present ? username.value : this.username,
    userId: userId.present ? userId.value : this.userId,
    synced: synced ?? this.synced,
  );
  LocationDataTableData copyWithCompanion(LocationDataTableCompanion data) {
    return LocationDataTableData(
      id: data.id.present ? data.id.value : this.id,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      branch: data.branch.present ? data.branch.value : this.branch,
      cluster: data.cluster.present ? data.cluster.value : this.cluster,
      route: data.route.present ? data.route.value : this.route,
      username: data.username.present ? data.username.value : this.username,
      userId: data.userId.present ? data.userId.value : this.userId,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocationDataTableData(')
          ..write('id: $id, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('accuracy: $accuracy, ')
          ..write('timestamp: $timestamp, ')
          ..write('branch: $branch, ')
          ..write('cluster: $cluster, ')
          ..write('route: $route, ')
          ..write('username: $username, ')
          ..write('userId: $userId, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    latitude,
    longitude,
    accuracy,
    timestamp,
    branch,
    cluster,
    route,
    username,
    userId,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationDataTableData &&
          other.id == this.id &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.accuracy == this.accuracy &&
          other.timestamp == this.timestamp &&
          other.branch == this.branch &&
          other.cluster == this.cluster &&
          other.route == this.route &&
          other.username == this.username &&
          other.userId == this.userId &&
          other.synced == this.synced);
}

class LocationDataTableCompanion
    extends UpdateCompanion<LocationDataTableData> {
  final Value<int> id;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> accuracy;
  final Value<String> timestamp;
  final Value<String?> branch;
  final Value<String?> cluster;
  final Value<String?> route;
  final Value<String?> username;
  final Value<String?> userId;
  final Value<bool> synced;
  const LocationDataTableCompanion({
    this.id = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.branch = const Value.absent(),
    this.cluster = const Value.absent(),
    this.route = const Value.absent(),
    this.username = const Value.absent(),
    this.userId = const Value.absent(),
    this.synced = const Value.absent(),
  });
  LocationDataTableCompanion.insert({
    this.id = const Value.absent(),
    required double latitude,
    required double longitude,
    required double accuracy,
    required String timestamp,
    this.branch = const Value.absent(),
    this.cluster = const Value.absent(),
    this.route = const Value.absent(),
    this.username = const Value.absent(),
    this.userId = const Value.absent(),
    this.synced = const Value.absent(),
  }) : latitude = Value(latitude),
       longitude = Value(longitude),
       accuracy = Value(accuracy),
       timestamp = Value(timestamp);
  static Insertable<LocationDataTableData> custom({
    Expression<int>? id,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? accuracy,
    Expression<String>? timestamp,
    Expression<String>? branch,
    Expression<String>? cluster,
    Expression<String>? route,
    Expression<String>? username,
    Expression<String>? userId,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (accuracy != null) 'accuracy': accuracy,
      if (timestamp != null) 'timestamp': timestamp,
      if (branch != null) 'branch': branch,
      if (cluster != null) 'cluster': cluster,
      if (route != null) 'route': route,
      if (username != null) 'username': username,
      if (userId != null) 'user_id': userId,
      if (synced != null) 'synced': synced,
    });
  }

  LocationDataTableCompanion copyWith({
    Value<int>? id,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<double>? accuracy,
    Value<String>? timestamp,
    Value<String?>? branch,
    Value<String?>? cluster,
    Value<String?>? route,
    Value<String?>? username,
    Value<String?>? userId,
    Value<bool>? synced,
  }) {
    return LocationDataTableCompanion(
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracy: accuracy ?? this.accuracy,
      timestamp: timestamp ?? this.timestamp,
      branch: branch ?? this.branch,
      cluster: cluster ?? this.cluster,
      route: route ?? this.route,
      username: username ?? this.username,
      userId: userId ?? this.userId,
      synced: synced ?? this.synced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<String>(timestamp.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (cluster.present) {
      map['cluster'] = Variable<String>(cluster.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationDataTableCompanion(')
          ..write('id: $id, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('accuracy: $accuracy, ')
          ..write('timestamp: $timestamp, ')
          ..write('branch: $branch, ')
          ..write('cluster: $cluster, ')
          ..write('route: $route, ')
          ..write('username: $username, ')
          ..write('userId: $userId, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }
}

class $TReturnSumTable extends TReturnSum
    with TableInfo<$TReturnSumTable, TReturnSumData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TReturnSumTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _returnNoMeta = const VerificationMeta(
    'returnNo',
  );
  @override
  late final GeneratedColumn<String> returnNo = GeneratedColumn<String>(
    'return_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _returnDateMeta = const VerificationMeta(
    'returnDate',
  );
  @override
  late final GeneratedColumn<String> returnDate = GeneratedColumn<String>(
    'return_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totAmountMeta = const VerificationMeta(
    'totAmount',
  );
  @override
  late final GeneratedColumn<double> totAmount = GeneratedColumn<double>(
    'tot_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Active'),
  );
  static const VerificationMeta _isUploadMeta = const VerificationMeta(
    'isUpload',
  );
  @override
  late final GeneratedColumn<bool> isUpload = GeneratedColumn<bool>(
    'is_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _operatorMeta = const VerificationMeta(
    'operator',
  );
  @override
  late final GeneratedColumn<String> operator = GeneratedColumn<String>(
    'operator',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clMeta = const VerificationMeta('cl');
  @override
  late final GeneratedColumn<String> cl = GeneratedColumn<String>(
    'cl',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bcMeta = const VerificationMeta('bc');
  @override
  late final GeneratedColumn<String> bc = GeneratedColumn<String>(
    'bc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<String> latitude = GeneratedColumn<String>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<String> longitude = GeneratedColumn<String>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storeCodeMeta = const VerificationMeta(
    'storeCode',
  );
  @override
  late final GeneratedColumn<String> storeCode = GeneratedColumn<String>(
    'store_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    returnNo,
    returnDate,
    totAmount,
    customerCode,
    status,
    isUpload,
    operator,
    cl,
    bc,
    latitude,
    longitude,
    storeCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 't_ret_sum';
  @override
  VerificationContext validateIntegrity(
    Insertable<TReturnSumData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('return_no')) {
      context.handle(
        _returnNoMeta,
        returnNo.isAcceptableOrUnknown(data['return_no']!, _returnNoMeta),
      );
    } else if (isInserting) {
      context.missing(_returnNoMeta);
    }
    if (data.containsKey('return_date')) {
      context.handle(
        _returnDateMeta,
        returnDate.isAcceptableOrUnknown(data['return_date']!, _returnDateMeta),
      );
    } else if (isInserting) {
      context.missing(_returnDateMeta);
    }
    if (data.containsKey('tot_amount')) {
      context.handle(
        _totAmountMeta,
        totAmount.isAcceptableOrUnknown(data['tot_amount']!, _totAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_totAmountMeta);
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerCodeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_upload')) {
      context.handle(
        _isUploadMeta,
        isUpload.isAcceptableOrUnknown(data['is_upload']!, _isUploadMeta),
      );
    }
    if (data.containsKey('operator')) {
      context.handle(
        _operatorMeta,
        operator.isAcceptableOrUnknown(data['operator']!, _operatorMeta),
      );
    } else if (isInserting) {
      context.missing(_operatorMeta);
    }
    if (data.containsKey('cl')) {
      context.handle(_clMeta, cl.isAcceptableOrUnknown(data['cl']!, _clMeta));
    }
    if (data.containsKey('bc')) {
      context.handle(_bcMeta, bc.isAcceptableOrUnknown(data['bc']!, _bcMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('store_code')) {
      context.handle(
        _storeCodeMeta,
        storeCode.isAcceptableOrUnknown(data['store_code']!, _storeCodeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  TReturnSumData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TReturnSumData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      returnNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_no'],
      )!,
      returnDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_date'],
      )!,
      totAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tot_amount'],
      )!,
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      isUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upload'],
      )!,
      operator: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator'],
      )!,
      cl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cl'],
      ),
      bc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bc'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}longitude'],
      ),
      storeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_code'],
      ),
    );
  }

  @override
  $TReturnSumTable createAlias(String alias) {
    return $TReturnSumTable(attachedDatabase, alias);
  }
}

class TReturnSumData extends DataClass implements Insertable<TReturnSumData> {
  final int indexNo;
  final String returnNo;
  final String returnDate;
  final double totAmount;
  final String customerCode;
  final String status;
  final bool isUpload;
  final String operator;
  final String? cl;
  final String? bc;
  final String? latitude;
  final String? longitude;
  final String? storeCode;
  const TReturnSumData({
    required this.indexNo,
    required this.returnNo,
    required this.returnDate,
    required this.totAmount,
    required this.customerCode,
    required this.status,
    required this.isUpload,
    required this.operator,
    this.cl,
    this.bc,
    this.latitude,
    this.longitude,
    this.storeCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['return_no'] = Variable<String>(returnNo);
    map['return_date'] = Variable<String>(returnDate);
    map['tot_amount'] = Variable<double>(totAmount);
    map['customer_code'] = Variable<String>(customerCode);
    map['status'] = Variable<String>(status);
    map['is_upload'] = Variable<bool>(isUpload);
    map['operator'] = Variable<String>(operator);
    if (!nullToAbsent || cl != null) {
      map['cl'] = Variable<String>(cl);
    }
    if (!nullToAbsent || bc != null) {
      map['bc'] = Variable<String>(bc);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<String>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<String>(longitude);
    }
    if (!nullToAbsent || storeCode != null) {
      map['store_code'] = Variable<String>(storeCode);
    }
    return map;
  }

  TReturnSumCompanion toCompanion(bool nullToAbsent) {
    return TReturnSumCompanion(
      indexNo: Value(indexNo),
      returnNo: Value(returnNo),
      returnDate: Value(returnDate),
      totAmount: Value(totAmount),
      customerCode: Value(customerCode),
      status: Value(status),
      isUpload: Value(isUpload),
      operator: Value(operator),
      cl: cl == null && nullToAbsent ? const Value.absent() : Value(cl),
      bc: bc == null && nullToAbsent ? const Value.absent() : Value(bc),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      storeCode: storeCode == null && nullToAbsent
          ? const Value.absent()
          : Value(storeCode),
    );
  }

  factory TReturnSumData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TReturnSumData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      returnNo: serializer.fromJson<String>(json['returnNo']),
      returnDate: serializer.fromJson<String>(json['returnDate']),
      totAmount: serializer.fromJson<double>(json['totAmount']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      status: serializer.fromJson<String>(json['status']),
      isUpload: serializer.fromJson<bool>(json['isUpload']),
      operator: serializer.fromJson<String>(json['operator']),
      cl: serializer.fromJson<String?>(json['cl']),
      bc: serializer.fromJson<String?>(json['bc']),
      latitude: serializer.fromJson<String?>(json['latitude']),
      longitude: serializer.fromJson<String?>(json['longitude']),
      storeCode: serializer.fromJson<String?>(json['storeCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'returnNo': serializer.toJson<String>(returnNo),
      'returnDate': serializer.toJson<String>(returnDate),
      'totAmount': serializer.toJson<double>(totAmount),
      'customerCode': serializer.toJson<String>(customerCode),
      'status': serializer.toJson<String>(status),
      'isUpload': serializer.toJson<bool>(isUpload),
      'operator': serializer.toJson<String>(operator),
      'cl': serializer.toJson<String?>(cl),
      'bc': serializer.toJson<String?>(bc),
      'latitude': serializer.toJson<String?>(latitude),
      'longitude': serializer.toJson<String?>(longitude),
      'storeCode': serializer.toJson<String?>(storeCode),
    };
  }

  TReturnSumData copyWith({
    int? indexNo,
    String? returnNo,
    String? returnDate,
    double? totAmount,
    String? customerCode,
    String? status,
    bool? isUpload,
    String? operator,
    Value<String?> cl = const Value.absent(),
    Value<String?> bc = const Value.absent(),
    Value<String?> latitude = const Value.absent(),
    Value<String?> longitude = const Value.absent(),
    Value<String?> storeCode = const Value.absent(),
  }) => TReturnSumData(
    indexNo: indexNo ?? this.indexNo,
    returnNo: returnNo ?? this.returnNo,
    returnDate: returnDate ?? this.returnDate,
    totAmount: totAmount ?? this.totAmount,
    customerCode: customerCode ?? this.customerCode,
    status: status ?? this.status,
    isUpload: isUpload ?? this.isUpload,
    operator: operator ?? this.operator,
    cl: cl.present ? cl.value : this.cl,
    bc: bc.present ? bc.value : this.bc,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    storeCode: storeCode.present ? storeCode.value : this.storeCode,
  );
  TReturnSumData copyWithCompanion(TReturnSumCompanion data) {
    return TReturnSumData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      returnNo: data.returnNo.present ? data.returnNo.value : this.returnNo,
      returnDate: data.returnDate.present
          ? data.returnDate.value
          : this.returnDate,
      totAmount: data.totAmount.present ? data.totAmount.value : this.totAmount,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      status: data.status.present ? data.status.value : this.status,
      isUpload: data.isUpload.present ? data.isUpload.value : this.isUpload,
      operator: data.operator.present ? data.operator.value : this.operator,
      cl: data.cl.present ? data.cl.value : this.cl,
      bc: data.bc.present ? data.bc.value : this.bc,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      storeCode: data.storeCode.present ? data.storeCode.value : this.storeCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TReturnSumData(')
          ..write('indexNo: $indexNo, ')
          ..write('returnNo: $returnNo, ')
          ..write('returnDate: $returnDate, ')
          ..write('totAmount: $totAmount, ')
          ..write('customerCode: $customerCode, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('operator: $operator, ')
          ..write('cl: $cl, ')
          ..write('bc: $bc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('storeCode: $storeCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    returnNo,
    returnDate,
    totAmount,
    customerCode,
    status,
    isUpload,
    operator,
    cl,
    bc,
    latitude,
    longitude,
    storeCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TReturnSumData &&
          other.indexNo == this.indexNo &&
          other.returnNo == this.returnNo &&
          other.returnDate == this.returnDate &&
          other.totAmount == this.totAmount &&
          other.customerCode == this.customerCode &&
          other.status == this.status &&
          other.isUpload == this.isUpload &&
          other.operator == this.operator &&
          other.cl == this.cl &&
          other.bc == this.bc &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.storeCode == this.storeCode);
}

class TReturnSumCompanion extends UpdateCompanion<TReturnSumData> {
  final Value<int> indexNo;
  final Value<String> returnNo;
  final Value<String> returnDate;
  final Value<double> totAmount;
  final Value<String> customerCode;
  final Value<String> status;
  final Value<bool> isUpload;
  final Value<String> operator;
  final Value<String?> cl;
  final Value<String?> bc;
  final Value<String?> latitude;
  final Value<String?> longitude;
  final Value<String?> storeCode;
  const TReturnSumCompanion({
    this.indexNo = const Value.absent(),
    this.returnNo = const Value.absent(),
    this.returnDate = const Value.absent(),
    this.totAmount = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.operator = const Value.absent(),
    this.cl = const Value.absent(),
    this.bc = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.storeCode = const Value.absent(),
  });
  TReturnSumCompanion.insert({
    this.indexNo = const Value.absent(),
    required String returnNo,
    required String returnDate,
    required double totAmount,
    required String customerCode,
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    required String operator,
    this.cl = const Value.absent(),
    this.bc = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.storeCode = const Value.absent(),
  }) : returnNo = Value(returnNo),
       returnDate = Value(returnDate),
       totAmount = Value(totAmount),
       customerCode = Value(customerCode),
       operator = Value(operator);
  static Insertable<TReturnSumData> custom({
    Expression<int>? indexNo,
    Expression<String>? returnNo,
    Expression<String>? returnDate,
    Expression<double>? totAmount,
    Expression<String>? customerCode,
    Expression<String>? status,
    Expression<bool>? isUpload,
    Expression<String>? operator,
    Expression<String>? cl,
    Expression<String>? bc,
    Expression<String>? latitude,
    Expression<String>? longitude,
    Expression<String>? storeCode,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (returnNo != null) 'return_no': returnNo,
      if (returnDate != null) 'return_date': returnDate,
      if (totAmount != null) 'tot_amount': totAmount,
      if (customerCode != null) 'customer_code': customerCode,
      if (status != null) 'status': status,
      if (isUpload != null) 'is_upload': isUpload,
      if (operator != null) 'operator': operator,
      if (cl != null) 'cl': cl,
      if (bc != null) 'bc': bc,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (storeCode != null) 'store_code': storeCode,
    });
  }

  TReturnSumCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? returnNo,
    Value<String>? returnDate,
    Value<double>? totAmount,
    Value<String>? customerCode,
    Value<String>? status,
    Value<bool>? isUpload,
    Value<String>? operator,
    Value<String?>? cl,
    Value<String?>? bc,
    Value<String?>? latitude,
    Value<String?>? longitude,
    Value<String?>? storeCode,
  }) {
    return TReturnSumCompanion(
      indexNo: indexNo ?? this.indexNo,
      returnNo: returnNo ?? this.returnNo,
      returnDate: returnDate ?? this.returnDate,
      totAmount: totAmount ?? this.totAmount,
      customerCode: customerCode ?? this.customerCode,
      status: status ?? this.status,
      isUpload: isUpload ?? this.isUpload,
      operator: operator ?? this.operator,
      cl: cl ?? this.cl,
      bc: bc ?? this.bc,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      storeCode: storeCode ?? this.storeCode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (returnNo.present) {
      map['return_no'] = Variable<String>(returnNo.value);
    }
    if (returnDate.present) {
      map['return_date'] = Variable<String>(returnDate.value);
    }
    if (totAmount.present) {
      map['tot_amount'] = Variable<double>(totAmount.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isUpload.present) {
      map['is_upload'] = Variable<bool>(isUpload.value);
    }
    if (operator.present) {
      map['operator'] = Variable<String>(operator.value);
    }
    if (cl.present) {
      map['cl'] = Variable<String>(cl.value);
    }
    if (bc.present) {
      map['bc'] = Variable<String>(bc.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<String>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<String>(longitude.value);
    }
    if (storeCode.present) {
      map['store_code'] = Variable<String>(storeCode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TReturnSumCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('returnNo: $returnNo, ')
          ..write('returnDate: $returnDate, ')
          ..write('totAmount: $totAmount, ')
          ..write('customerCode: $customerCode, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('operator: $operator, ')
          ..write('cl: $cl, ')
          ..write('bc: $bc, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('storeCode: $storeCode')
          ..write(')'))
        .toString();
  }
}

class $TReturnDetailTable extends TReturnDetail
    with TableInfo<$TReturnDetailTable, TReturnDetailData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TReturnDetailTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _indexNoMeta = const VerificationMeta(
    'indexNo',
  );
  @override
  late final GeneratedColumn<int> indexNo = GeneratedColumn<int>(
    'index_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _returnNoMeta = const VerificationMeta(
    'returnNo',
  );
  @override
  late final GeneratedColumn<String> returnNo = GeneratedColumn<String>(
    'return_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemCodeMeta = const VerificationMeta(
    'itemCode',
  );
  @override
  late final GeneratedColumn<String> itemCode = GeneratedColumn<String>(
    'item_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storeCodeMeta = const VerificationMeta(
    'storeCode',
  );
  @override
  late final GeneratedColumn<String> storeCode = GeneratedColumn<String>(
    'store_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _salesPriceMeta = const VerificationMeta(
    'salesPrice',
  );
  @override
  late final GeneratedColumn<double> salesPrice = GeneratedColumn<double>(
    'sales_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isUploadMeta = const VerificationMeta(
    'isUpload',
  );
  @override
  late final GeneratedColumn<bool> isUpload = GeneratedColumn<bool>(
    'is_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _returnReasonMeta = const VerificationMeta(
    'returnReason',
  );
  @override
  late final GeneratedColumn<String> returnReason = GeneratedColumn<String>(
    'return_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    indexNo,
    returnNo,
    itemCode,
    storeCode,
    description,
    salesPrice,
    qty,
    status,
    isUpload,
    returnReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 't_ret_det';
  @override
  VerificationContext validateIntegrity(
    Insertable<TReturnDetailData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('index_no')) {
      context.handle(
        _indexNoMeta,
        indexNo.isAcceptableOrUnknown(data['index_no']!, _indexNoMeta),
      );
    }
    if (data.containsKey('return_no')) {
      context.handle(
        _returnNoMeta,
        returnNo.isAcceptableOrUnknown(data['return_no']!, _returnNoMeta),
      );
    } else if (isInserting) {
      context.missing(_returnNoMeta);
    }
    if (data.containsKey('item_code')) {
      context.handle(
        _itemCodeMeta,
        itemCode.isAcceptableOrUnknown(data['item_code']!, _itemCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_itemCodeMeta);
    }
    if (data.containsKey('store_code')) {
      context.handle(
        _storeCodeMeta,
        storeCode.isAcceptableOrUnknown(data['store_code']!, _storeCodeMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('sales_price')) {
      context.handle(
        _salesPriceMeta,
        salesPrice.isAcceptableOrUnknown(data['sales_price']!, _salesPriceMeta),
      );
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_upload')) {
      context.handle(
        _isUploadMeta,
        isUpload.isAcceptableOrUnknown(data['is_upload']!, _isUploadMeta),
      );
    }
    if (data.containsKey('return_reason')) {
      context.handle(
        _returnReasonMeta,
        returnReason.isAcceptableOrUnknown(
          data['return_reason']!,
          _returnReasonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {indexNo};
  @override
  TReturnDetailData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TReturnDetailData(
      indexNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}index_no'],
      )!,
      returnNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_no'],
      )!,
      itemCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_code'],
      )!,
      storeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_code'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      salesPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sales_price'],
      ),
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      isUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upload'],
      )!,
      returnReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_reason'],
      ),
    );
  }

  @override
  $TReturnDetailTable createAlias(String alias) {
    return $TReturnDetailTable(attachedDatabase, alias);
  }
}

class TReturnDetailData extends DataClass
    implements Insertable<TReturnDetailData> {
  final int indexNo;
  final String returnNo;
  final String itemCode;
  final String? storeCode;
  final String? description;
  final double? salesPrice;
  final double? qty;
  final String? status;
  final bool isUpload;
  final String? returnReason;
  const TReturnDetailData({
    required this.indexNo,
    required this.returnNo,
    required this.itemCode,
    this.storeCode,
    this.description,
    this.salesPrice,
    this.qty,
    this.status,
    required this.isUpload,
    this.returnReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['index_no'] = Variable<int>(indexNo);
    map['return_no'] = Variable<String>(returnNo);
    map['item_code'] = Variable<String>(itemCode);
    if (!nullToAbsent || storeCode != null) {
      map['store_code'] = Variable<String>(storeCode);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || salesPrice != null) {
      map['sales_price'] = Variable<double>(salesPrice);
    }
    if (!nullToAbsent || qty != null) {
      map['qty'] = Variable<double>(qty);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    map['is_upload'] = Variable<bool>(isUpload);
    if (!nullToAbsent || returnReason != null) {
      map['return_reason'] = Variable<String>(returnReason);
    }
    return map;
  }

  TReturnDetailCompanion toCompanion(bool nullToAbsent) {
    return TReturnDetailCompanion(
      indexNo: Value(indexNo),
      returnNo: Value(returnNo),
      itemCode: Value(itemCode),
      storeCode: storeCode == null && nullToAbsent
          ? const Value.absent()
          : Value(storeCode),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      salesPrice: salesPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(salesPrice),
      qty: qty == null && nullToAbsent ? const Value.absent() : Value(qty),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      isUpload: Value(isUpload),
      returnReason: returnReason == null && nullToAbsent
          ? const Value.absent()
          : Value(returnReason),
    );
  }

  factory TReturnDetailData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TReturnDetailData(
      indexNo: serializer.fromJson<int>(json['indexNo']),
      returnNo: serializer.fromJson<String>(json['returnNo']),
      itemCode: serializer.fromJson<String>(json['itemCode']),
      storeCode: serializer.fromJson<String?>(json['storeCode']),
      description: serializer.fromJson<String?>(json['description']),
      salesPrice: serializer.fromJson<double?>(json['salesPrice']),
      qty: serializer.fromJson<double?>(json['qty']),
      status: serializer.fromJson<String?>(json['status']),
      isUpload: serializer.fromJson<bool>(json['isUpload']),
      returnReason: serializer.fromJson<String?>(json['returnReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'indexNo': serializer.toJson<int>(indexNo),
      'returnNo': serializer.toJson<String>(returnNo),
      'itemCode': serializer.toJson<String>(itemCode),
      'storeCode': serializer.toJson<String?>(storeCode),
      'description': serializer.toJson<String?>(description),
      'salesPrice': serializer.toJson<double?>(salesPrice),
      'qty': serializer.toJson<double?>(qty),
      'status': serializer.toJson<String?>(status),
      'isUpload': serializer.toJson<bool>(isUpload),
      'returnReason': serializer.toJson<String?>(returnReason),
    };
  }

  TReturnDetailData copyWith({
    int? indexNo,
    String? returnNo,
    String? itemCode,
    Value<String?> storeCode = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<double?> salesPrice = const Value.absent(),
    Value<double?> qty = const Value.absent(),
    Value<String?> status = const Value.absent(),
    bool? isUpload,
    Value<String?> returnReason = const Value.absent(),
  }) => TReturnDetailData(
    indexNo: indexNo ?? this.indexNo,
    returnNo: returnNo ?? this.returnNo,
    itemCode: itemCode ?? this.itemCode,
    storeCode: storeCode.present ? storeCode.value : this.storeCode,
    description: description.present ? description.value : this.description,
    salesPrice: salesPrice.present ? salesPrice.value : this.salesPrice,
    qty: qty.present ? qty.value : this.qty,
    status: status.present ? status.value : this.status,
    isUpload: isUpload ?? this.isUpload,
    returnReason: returnReason.present ? returnReason.value : this.returnReason,
  );
  TReturnDetailData copyWithCompanion(TReturnDetailCompanion data) {
    return TReturnDetailData(
      indexNo: data.indexNo.present ? data.indexNo.value : this.indexNo,
      returnNo: data.returnNo.present ? data.returnNo.value : this.returnNo,
      itemCode: data.itemCode.present ? data.itemCode.value : this.itemCode,
      storeCode: data.storeCode.present ? data.storeCode.value : this.storeCode,
      description: data.description.present
          ? data.description.value
          : this.description,
      salesPrice: data.salesPrice.present
          ? data.salesPrice.value
          : this.salesPrice,
      qty: data.qty.present ? data.qty.value : this.qty,
      status: data.status.present ? data.status.value : this.status,
      isUpload: data.isUpload.present ? data.isUpload.value : this.isUpload,
      returnReason: data.returnReason.present
          ? data.returnReason.value
          : this.returnReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TReturnDetailData(')
          ..write('indexNo: $indexNo, ')
          ..write('returnNo: $returnNo, ')
          ..write('itemCode: $itemCode, ')
          ..write('storeCode: $storeCode, ')
          ..write('description: $description, ')
          ..write('salesPrice: $salesPrice, ')
          ..write('qty: $qty, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('returnReason: $returnReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    indexNo,
    returnNo,
    itemCode,
    storeCode,
    description,
    salesPrice,
    qty,
    status,
    isUpload,
    returnReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TReturnDetailData &&
          other.indexNo == this.indexNo &&
          other.returnNo == this.returnNo &&
          other.itemCode == this.itemCode &&
          other.storeCode == this.storeCode &&
          other.description == this.description &&
          other.salesPrice == this.salesPrice &&
          other.qty == this.qty &&
          other.status == this.status &&
          other.isUpload == this.isUpload &&
          other.returnReason == this.returnReason);
}

class TReturnDetailCompanion extends UpdateCompanion<TReturnDetailData> {
  final Value<int> indexNo;
  final Value<String> returnNo;
  final Value<String> itemCode;
  final Value<String?> storeCode;
  final Value<String?> description;
  final Value<double?> salesPrice;
  final Value<double?> qty;
  final Value<String?> status;
  final Value<bool> isUpload;
  final Value<String?> returnReason;
  const TReturnDetailCompanion({
    this.indexNo = const Value.absent(),
    this.returnNo = const Value.absent(),
    this.itemCode = const Value.absent(),
    this.storeCode = const Value.absent(),
    this.description = const Value.absent(),
    this.salesPrice = const Value.absent(),
    this.qty = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.returnReason = const Value.absent(),
  });
  TReturnDetailCompanion.insert({
    this.indexNo = const Value.absent(),
    required String returnNo,
    required String itemCode,
    this.storeCode = const Value.absent(),
    this.description = const Value.absent(),
    this.salesPrice = const Value.absent(),
    this.qty = const Value.absent(),
    this.status = const Value.absent(),
    this.isUpload = const Value.absent(),
    this.returnReason = const Value.absent(),
  }) : returnNo = Value(returnNo),
       itemCode = Value(itemCode);
  static Insertable<TReturnDetailData> custom({
    Expression<int>? indexNo,
    Expression<String>? returnNo,
    Expression<String>? itemCode,
    Expression<String>? storeCode,
    Expression<String>? description,
    Expression<double>? salesPrice,
    Expression<double>? qty,
    Expression<String>? status,
    Expression<bool>? isUpload,
    Expression<String>? returnReason,
  }) {
    return RawValuesInsertable({
      if (indexNo != null) 'index_no': indexNo,
      if (returnNo != null) 'return_no': returnNo,
      if (itemCode != null) 'item_code': itemCode,
      if (storeCode != null) 'store_code': storeCode,
      if (description != null) 'description': description,
      if (salesPrice != null) 'sales_price': salesPrice,
      if (qty != null) 'qty': qty,
      if (status != null) 'status': status,
      if (isUpload != null) 'is_upload': isUpload,
      if (returnReason != null) 'return_reason': returnReason,
    });
  }

  TReturnDetailCompanion copyWith({
    Value<int>? indexNo,
    Value<String>? returnNo,
    Value<String>? itemCode,
    Value<String?>? storeCode,
    Value<String?>? description,
    Value<double?>? salesPrice,
    Value<double?>? qty,
    Value<String?>? status,
    Value<bool>? isUpload,
    Value<String?>? returnReason,
  }) {
    return TReturnDetailCompanion(
      indexNo: indexNo ?? this.indexNo,
      returnNo: returnNo ?? this.returnNo,
      itemCode: itemCode ?? this.itemCode,
      storeCode: storeCode ?? this.storeCode,
      description: description ?? this.description,
      salesPrice: salesPrice ?? this.salesPrice,
      qty: qty ?? this.qty,
      status: status ?? this.status,
      isUpload: isUpload ?? this.isUpload,
      returnReason: returnReason ?? this.returnReason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (indexNo.present) {
      map['index_no'] = Variable<int>(indexNo.value);
    }
    if (returnNo.present) {
      map['return_no'] = Variable<String>(returnNo.value);
    }
    if (itemCode.present) {
      map['item_code'] = Variable<String>(itemCode.value);
    }
    if (storeCode.present) {
      map['store_code'] = Variable<String>(storeCode.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (salesPrice.present) {
      map['sales_price'] = Variable<double>(salesPrice.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isUpload.present) {
      map['is_upload'] = Variable<bool>(isUpload.value);
    }
    if (returnReason.present) {
      map['return_reason'] = Variable<String>(returnReason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TReturnDetailCompanion(')
          ..write('indexNo: $indexNo, ')
          ..write('returnNo: $returnNo, ')
          ..write('itemCode: $itemCode, ')
          ..write('storeCode: $storeCode, ')
          ..write('description: $description, ')
          ..write('salesPrice: $salesPrice, ')
          ..write('qty: $qty, ')
          ..write('status: $status, ')
          ..write('isUpload: $isUpload, ')
          ..write('returnReason: $returnReason')
          ..write(')'))
        .toString();
  }
}

class $CompanyTable extends Company with TableInfo<$CompanyTable, CompanyData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompanyTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, code, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'company';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompanyData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompanyData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompanyData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $CompanyTable createAlias(String alias) {
    return $CompanyTable(attachedDatabase, alias);
  }
}

class CompanyData extends DataClass implements Insertable<CompanyData> {
  final int id;
  final String code;
  final String name;
  const CompanyData({required this.id, required this.code, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    return map;
  }

  CompanyCompanion toCompanion(bool nullToAbsent) {
    return CompanyCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
    );
  }

  factory CompanyData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompanyData(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
    };
  }

  CompanyData copyWith({int? id, String? code, String? name}) => CompanyData(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
  );
  CompanyData copyWithCompanion(CompanyCompanion data) {
    return CompanyData(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompanyData(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, code, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompanyData &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name);
}

class CompanyCompanion extends UpdateCompanion<CompanyData> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  const CompanyCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
  });
  CompanyCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
  }) : code = Value(code),
       name = Value(name);
  static Insertable<CompanyData> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
    });
  }

  CompanyCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
  }) {
    return CompanyCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompanyCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $ReturnReasonTableTable extends ReturnReasonTable
    with TableInfo<$ReturnReasonTableTable, ReturnReasonTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReturnReasonTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, code, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'return_reasons';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReturnReasonTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReturnReasonTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReturnReasonTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $ReturnReasonTableTable createAlias(String alias) {
    return $ReturnReasonTableTable(attachedDatabase, alias);
  }
}

class ReturnReasonTableData extends DataClass
    implements Insertable<ReturnReasonTableData> {
  final int id;
  final String code;
  final String description;
  const ReturnReasonTableData({
    required this.id,
    required this.code,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['description'] = Variable<String>(description);
    return map;
  }

  ReturnReasonTableCompanion toCompanion(bool nullToAbsent) {
    return ReturnReasonTableCompanion(
      id: Value(id),
      code: Value(code),
      description: Value(description),
    );
  }

  factory ReturnReasonTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReturnReasonTableData(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'description': serializer.toJson<String>(description),
    };
  }

  ReturnReasonTableData copyWith({
    int? id,
    String? code,
    String? description,
  }) => ReturnReasonTableData(
    id: id ?? this.id,
    code: code ?? this.code,
    description: description ?? this.description,
  );
  ReturnReasonTableData copyWithCompanion(ReturnReasonTableCompanion data) {
    return ReturnReasonTableData(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReturnReasonTableData(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, code, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReturnReasonTableData &&
          other.id == this.id &&
          other.code == this.code &&
          other.description == this.description);
}

class ReturnReasonTableCompanion
    extends UpdateCompanion<ReturnReasonTableData> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> description;
  const ReturnReasonTableCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.description = const Value.absent(),
  });
  ReturnReasonTableCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String description,
  }) : code = Value(code),
       description = Value(description);
  static Insertable<ReturnReasonTableData> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (description != null) 'description': description,
    });
  }

  ReturnReasonTableCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? description,
  }) {
    return ReturnReasonTableCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReturnReasonTableCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

class $MainCategoryTableTable extends MainCategoryTable
    with TableInfo<$MainCategoryTableTable, MainCategoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MainCategoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _departmentIdMeta = const VerificationMeta(
    'departmentId',
  );
  @override
  late final GeneratedColumn<int> departmentId = GeneratedColumn<int>(
    'department_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, code, description, departmentId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'm_main_category';
  @override
  VerificationContext validateIntegrity(
    Insertable<MainCategoryTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('department_id')) {
      context.handle(
        _departmentIdMeta,
        departmentId.isAcceptableOrUnknown(
          data['department_id']!,
          _departmentIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MainCategoryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MainCategoryTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      departmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}department_id'],
      ),
    );
  }

  @override
  $MainCategoryTableTable createAlias(String alias) {
    return $MainCategoryTableTable(attachedDatabase, alias);
  }
}

class MainCategoryTableData extends DataClass
    implements Insertable<MainCategoryTableData> {
  final int id;
  final String code;
  final String description;
  final int? departmentId;
  const MainCategoryTableData({
    required this.id,
    required this.code,
    required this.description,
    this.departmentId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || departmentId != null) {
      map['department_id'] = Variable<int>(departmentId);
    }
    return map;
  }

  MainCategoryTableCompanion toCompanion(bool nullToAbsent) {
    return MainCategoryTableCompanion(
      id: Value(id),
      code: Value(code),
      description: Value(description),
      departmentId: departmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(departmentId),
    );
  }

  factory MainCategoryTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MainCategoryTableData(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      description: serializer.fromJson<String>(json['description']),
      departmentId: serializer.fromJson<int?>(json['departmentId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'description': serializer.toJson<String>(description),
      'departmentId': serializer.toJson<int?>(departmentId),
    };
  }

  MainCategoryTableData copyWith({
    int? id,
    String? code,
    String? description,
    Value<int?> departmentId = const Value.absent(),
  }) => MainCategoryTableData(
    id: id ?? this.id,
    code: code ?? this.code,
    description: description ?? this.description,
    departmentId: departmentId.present ? departmentId.value : this.departmentId,
  );
  MainCategoryTableData copyWithCompanion(MainCategoryTableCompanion data) {
    return MainCategoryTableData(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      description: data.description.present
          ? data.description.value
          : this.description,
      departmentId: data.departmentId.present
          ? data.departmentId.value
          : this.departmentId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MainCategoryTableData(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('description: $description, ')
          ..write('departmentId: $departmentId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, code, description, departmentId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MainCategoryTableData &&
          other.id == this.id &&
          other.code == this.code &&
          other.description == this.description &&
          other.departmentId == this.departmentId);
}

class MainCategoryTableCompanion
    extends UpdateCompanion<MainCategoryTableData> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> description;
  final Value<int?> departmentId;
  const MainCategoryTableCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.description = const Value.absent(),
    this.departmentId = const Value.absent(),
  });
  MainCategoryTableCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String description,
    this.departmentId = const Value.absent(),
  }) : code = Value(code),
       description = Value(description);
  static Insertable<MainCategoryTableData> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? description,
    Expression<int>? departmentId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (description != null) 'description': description,
      if (departmentId != null) 'department_id': departmentId,
    });
  }

  MainCategoryTableCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? description,
    Value<int?>? departmentId,
  }) {
    return MainCategoryTableCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      description: description ?? this.description,
      departmentId: departmentId ?? this.departmentId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (departmentId.present) {
      map['department_id'] = Variable<int>(departmentId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MainCategoryTableCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('description: $description, ')
          ..write('departmentId: $departmentId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CustomerTable customer = $CustomerTable(this);
  late final $ItemTableTable itemTable = $ItemTableTable(this);
  late final $RootTableTable rootTable = $RootTableTable(this);
  late final $StoreTable store = $StoreTable(this);
  late final $OperatorTable operator = $OperatorTable(this);
  late final $UserProfileTable userProfile = $UserProfileTable(this);
  late final $ItemMovementTable itemMovement = $ItemMovementTable(this);
  late final $ItemFreeTable itemFree = $ItemFreeTable(this);
  late final $TSLSumTable tSLSum = $TSLSumTable(this);
  late final $TSLSumTempTable tSLSumTemp = $TSLSumTempTable(this);
  late final $TSLSalesDetailTable tSLSalesDetail = $TSLSalesDetailTable(this);
  late final $TSLSalesDetailTempTable tSLSalesDetailTemp =
      $TSLSalesDetailTempTable(this);
  late final $BankDetailsTable bankDetails = $BankDetailsTable(this);
  late final $UserLoginTable userLogin = $UserLoginTable(this);
  late final $ChequeDetailsTable chequeDetails = $ChequeDetailsTable(this);
  late final $ArrearsListTable arrearsList = $ArrearsListTable(this);
  late final $ArrearsListItemTable arrearsListItem = $ArrearsListItemTable(
    this,
  );
  late final $ReceiptTable receipt = $ReceiptTable(this);
  late final $ReceiptHistoryTable receiptHistory = $ReceiptHistoryTable(this);
  late final $CustomerVisitTableTable customerVisitTable =
      $CustomerVisitTableTable(this);
  late final $LocationDataTableTable locationDataTable =
      $LocationDataTableTable(this);
  late final $TReturnSumTable tReturnSum = $TReturnSumTable(this);
  late final $TReturnDetailTable tReturnDetail = $TReturnDetailTable(this);
  late final $CompanyTable company = $CompanyTable(this);
  late final $ReturnReasonTableTable returnReasonTable =
      $ReturnReasonTableTable(this);
  late final $MainCategoryTableTable mainCategoryTable =
      $MainCategoryTableTable(this);
  late final CompanyDao companyDao = CompanyDao(this as AppDatabase);
  late final ReturnReasonDao returnReasonDao = ReturnReasonDao(
    this as AppDatabase,
  );
  late final CustomerDao customerDao = CustomerDao(this as AppDatabase);
  late final ItemDao itemDao = ItemDao(this as AppDatabase);
  late final ArrearsDao arrearsDao = ArrearsDao(this as AppDatabase);
  late final DashboardDao dashboardDao = DashboardDao(this as AppDatabase);
  late final UserLoginDao userLoginDao = UserLoginDao(this as AppDatabase);
  late final CollectionDao collectionDao = CollectionDao(this as AppDatabase);
  late final MasterLookupDao masterLookupDao = MasterLookupDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    customer,
    itemTable,
    rootTable,
    store,
    operator,
    userProfile,
    itemMovement,
    itemFree,
    tSLSum,
    tSLSumTemp,
    tSLSalesDetail,
    tSLSalesDetailTemp,
    bankDetails,
    userLogin,
    chequeDetails,
    arrearsList,
    arrearsListItem,
    receipt,
    receiptHistory,
    customerVisitTable,
    locationDataTable,
    tReturnSum,
    tReturnDetail,
    company,
    returnReasonTable,
    mainCategoryTable,
  ];
}

typedef $$CustomerTableCreateCompanionBuilder =
    CustomerCompanion Function({
      required String code,
      Value<String?> nic,
      required String name,
      Value<String?> address,
      Value<String?> telephone,
      Value<bool> isMobileCus,
      Value<bool> isTax,
      Value<String?> taxRegNo,
      Value<int> rowid,
    });
typedef $$CustomerTableUpdateCompanionBuilder =
    CustomerCompanion Function({
      Value<String> code,
      Value<String?> nic,
      Value<String> name,
      Value<String?> address,
      Value<String?> telephone,
      Value<bool> isMobileCus,
      Value<bool> isTax,
      Value<String?> taxRegNo,
      Value<int> rowid,
    });

class $$CustomerTableFilterComposer
    extends Composer<_$AppDatabase, $CustomerTable> {
  $$CustomerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nic => $composableBuilder(
    column: $table.nic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telephone => $composableBuilder(
    column: $table.telephone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMobileCus => $composableBuilder(
    column: $table.isMobileCus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isTax => $composableBuilder(
    column: $table.isTax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taxRegNo => $composableBuilder(
    column: $table.taxRegNo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomerTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomerTable> {
  $$CustomerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nic => $composableBuilder(
    column: $table.nic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telephone => $composableBuilder(
    column: $table.telephone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMobileCus => $composableBuilder(
    column: $table.isMobileCus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isTax => $composableBuilder(
    column: $table.isTax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxRegNo => $composableBuilder(
    column: $table.taxRegNo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomerTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomerTable> {
  $$CustomerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get nic =>
      $composableBuilder(column: $table.nic, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get telephone =>
      $composableBuilder(column: $table.telephone, builder: (column) => column);

  GeneratedColumn<bool> get isMobileCus => $composableBuilder(
    column: $table.isMobileCus,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isTax =>
      $composableBuilder(column: $table.isTax, builder: (column) => column);

  GeneratedColumn<String> get taxRegNo =>
      $composableBuilder(column: $table.taxRegNo, builder: (column) => column);
}

class $$CustomerTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomerTable,
          CustomerData,
          $$CustomerTableFilterComposer,
          $$CustomerTableOrderingComposer,
          $$CustomerTableAnnotationComposer,
          $$CustomerTableCreateCompanionBuilder,
          $$CustomerTableUpdateCompanionBuilder,
          (
            CustomerData,
            BaseReferences<_$AppDatabase, $CustomerTable, CustomerData>,
          ),
          CustomerData,
          PrefetchHooks Function()
        > {
  $$CustomerTableTableManager(_$AppDatabase db, $CustomerTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> code = const Value.absent(),
                Value<String?> nic = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> telephone = const Value.absent(),
                Value<bool> isMobileCus = const Value.absent(),
                Value<bool> isTax = const Value.absent(),
                Value<String?> taxRegNo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerCompanion(
                code: code,
                nic: nic,
                name: name,
                address: address,
                telephone: telephone,
                isMobileCus: isMobileCus,
                isTax: isTax,
                taxRegNo: taxRegNo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String code,
                Value<String?> nic = const Value.absent(),
                required String name,
                Value<String?> address = const Value.absent(),
                Value<String?> telephone = const Value.absent(),
                Value<bool> isMobileCus = const Value.absent(),
                Value<bool> isTax = const Value.absent(),
                Value<String?> taxRegNo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerCompanion.insert(
                code: code,
                nic: nic,
                name: name,
                address: address,
                telephone: telephone,
                isMobileCus: isMobileCus,
                isTax: isTax,
                taxRegNo: taxRegNo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomerTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomerTable,
      CustomerData,
      $$CustomerTableFilterComposer,
      $$CustomerTableOrderingComposer,
      $$CustomerTableAnnotationComposer,
      $$CustomerTableCreateCompanionBuilder,
      $$CustomerTableUpdateCompanionBuilder,
      (
        CustomerData,
        BaseReferences<_$AppDatabase, $CustomerTable, CustomerData>,
      ),
      CustomerData,
      PrefetchHooks Function()
    >;
typedef $$ItemTableTableCreateCompanionBuilder =
    ItemTableCompanion Function({
      Value<int> indexNo,
      Value<int?> itemId,
      required String code,
      required String name,
      Value<String?> model,
      Value<double?> minPrice,
      Value<double?> maxPrice,
      Value<String?> batchNo,
      Value<String?> storeCode,
      Value<double?> taxRate,
      Value<String?> cl,
      Value<String?> bc,
      Value<int> qty,
      Value<int?> mainCategoryId,
      Value<String?> mainCategoryCode,
    });
typedef $$ItemTableTableUpdateCompanionBuilder =
    ItemTableCompanion Function({
      Value<int> indexNo,
      Value<int?> itemId,
      Value<String> code,
      Value<String> name,
      Value<String?> model,
      Value<double?> minPrice,
      Value<double?> maxPrice,
      Value<String?> batchNo,
      Value<String?> storeCode,
      Value<double?> taxRate,
      Value<String?> cl,
      Value<String?> bc,
      Value<int> qty,
      Value<int?> mainCategoryId,
      Value<String?> mainCategoryCode,
    });

class $$ItemTableTableFilterComposer
    extends Composer<_$AppDatabase, $ItemTableTable> {
  $$ItemTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minPrice => $composableBuilder(
    column: $table.minPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxPrice => $composableBuilder(
    column: $table.maxPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taxRate => $composableBuilder(
    column: $table.taxRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cl => $composableBuilder(
    column: $table.cl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bc => $composableBuilder(
    column: $table.bc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mainCategoryId => $composableBuilder(
    column: $table.mainCategoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mainCategoryCode => $composableBuilder(
    column: $table.mainCategoryCode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemTableTable> {
  $$ItemTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minPrice => $composableBuilder(
    column: $table.minPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxPrice => $composableBuilder(
    column: $table.maxPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taxRate => $composableBuilder(
    column: $table.taxRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cl => $composableBuilder(
    column: $table.cl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bc => $composableBuilder(
    column: $table.bc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mainCategoryId => $composableBuilder(
    column: $table.mainCategoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mainCategoryCode => $composableBuilder(
    column: $table.mainCategoryCode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemTableTable> {
  $$ItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<int> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<double> get minPrice =>
      $composableBuilder(column: $table.minPrice, builder: (column) => column);

  GeneratedColumn<double> get maxPrice =>
      $composableBuilder(column: $table.maxPrice, builder: (column) => column);

  GeneratedColumn<String> get batchNo =>
      $composableBuilder(column: $table.batchNo, builder: (column) => column);

  GeneratedColumn<String> get storeCode =>
      $composableBuilder(column: $table.storeCode, builder: (column) => column);

  GeneratedColumn<double> get taxRate =>
      $composableBuilder(column: $table.taxRate, builder: (column) => column);

  GeneratedColumn<String> get cl =>
      $composableBuilder(column: $table.cl, builder: (column) => column);

  GeneratedColumn<String> get bc =>
      $composableBuilder(column: $table.bc, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<int> get mainCategoryId => $composableBuilder(
    column: $table.mainCategoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mainCategoryCode => $composableBuilder(
    column: $table.mainCategoryCode,
    builder: (column) => column,
  );
}

class $$ItemTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemTableTable,
          ItemTableData,
          $$ItemTableTableFilterComposer,
          $$ItemTableTableOrderingComposer,
          $$ItemTableTableAnnotationComposer,
          $$ItemTableTableCreateCompanionBuilder,
          $$ItemTableTableUpdateCompanionBuilder,
          (
            ItemTableData,
            BaseReferences<_$AppDatabase, $ItemTableTable, ItemTableData>,
          ),
          ItemTableData,
          PrefetchHooks Function()
        > {
  $$ItemTableTableTableManager(_$AppDatabase db, $ItemTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<double?> minPrice = const Value.absent(),
                Value<double?> maxPrice = const Value.absent(),
                Value<String?> batchNo = const Value.absent(),
                Value<String?> storeCode = const Value.absent(),
                Value<double?> taxRate = const Value.absent(),
                Value<String?> cl = const Value.absent(),
                Value<String?> bc = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<int?> mainCategoryId = const Value.absent(),
                Value<String?> mainCategoryCode = const Value.absent(),
              }) => ItemTableCompanion(
                indexNo: indexNo,
                itemId: itemId,
                code: code,
                name: name,
                model: model,
                minPrice: minPrice,
                maxPrice: maxPrice,
                batchNo: batchNo,
                storeCode: storeCode,
                taxRate: taxRate,
                cl: cl,
                bc: bc,
                qty: qty,
                mainCategoryId: mainCategoryId,
                mainCategoryCode: mainCategoryCode,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                required String code,
                required String name,
                Value<String?> model = const Value.absent(),
                Value<double?> minPrice = const Value.absent(),
                Value<double?> maxPrice = const Value.absent(),
                Value<String?> batchNo = const Value.absent(),
                Value<String?> storeCode = const Value.absent(),
                Value<double?> taxRate = const Value.absent(),
                Value<String?> cl = const Value.absent(),
                Value<String?> bc = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<int?> mainCategoryId = const Value.absent(),
                Value<String?> mainCategoryCode = const Value.absent(),
              }) => ItemTableCompanion.insert(
                indexNo: indexNo,
                itemId: itemId,
                code: code,
                name: name,
                model: model,
                minPrice: minPrice,
                maxPrice: maxPrice,
                batchNo: batchNo,
                storeCode: storeCode,
                taxRate: taxRate,
                cl: cl,
                bc: bc,
                qty: qty,
                mainCategoryId: mainCategoryId,
                mainCategoryCode: mainCategoryCode,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemTableTable,
      ItemTableData,
      $$ItemTableTableFilterComposer,
      $$ItemTableTableOrderingComposer,
      $$ItemTableTableAnnotationComposer,
      $$ItemTableTableCreateCompanionBuilder,
      $$ItemTableTableUpdateCompanionBuilder,
      (
        ItemTableData,
        BaseReferences<_$AppDatabase, $ItemTableTable, ItemTableData>,
      ),
      ItemTableData,
      PrefetchHooks Function()
    >;
typedef $$RootTableTableCreateCompanionBuilder =
    RootTableCompanion Function({
      required String code,
      Value<String?> description,
      Value<int> rowid,
    });
typedef $$RootTableTableUpdateCompanionBuilder =
    RootTableCompanion Function({
      Value<String> code,
      Value<String?> description,
      Value<int> rowid,
    });

class $$RootTableTableFilterComposer
    extends Composer<_$AppDatabase, $RootTableTable> {
  $$RootTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RootTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RootTableTable> {
  $$RootTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RootTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RootTableTable> {
  $$RootTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$RootTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RootTableTable,
          RootTableData,
          $$RootTableTableFilterComposer,
          $$RootTableTableOrderingComposer,
          $$RootTableTableAnnotationComposer,
          $$RootTableTableCreateCompanionBuilder,
          $$RootTableTableUpdateCompanionBuilder,
          (
            RootTableData,
            BaseReferences<_$AppDatabase, $RootTableTable, RootTableData>,
          ),
          RootTableData,
          PrefetchHooks Function()
        > {
  $$RootTableTableTableManager(_$AppDatabase db, $RootTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RootTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RootTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RootTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> code = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RootTableCompanion(
                code: code,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String code,
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RootTableCompanion.insert(
                code: code,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RootTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RootTableTable,
      RootTableData,
      $$RootTableTableFilterComposer,
      $$RootTableTableOrderingComposer,
      $$RootTableTableAnnotationComposer,
      $$RootTableTableCreateCompanionBuilder,
      $$RootTableTableUpdateCompanionBuilder,
      (
        RootTableData,
        BaseReferences<_$AppDatabase, $RootTableTable, RootTableData>,
      ),
      RootTableData,
      PrefetchHooks Function()
    >;
typedef $$StoreTableCreateCompanionBuilder =
    StoreCompanion Function({
      required String code,
      Value<String?> description,
      Value<int> rowid,
    });
typedef $$StoreTableUpdateCompanionBuilder =
    StoreCompanion Function({
      Value<String> code,
      Value<String?> description,
      Value<int> rowid,
    });

class $$StoreTableFilterComposer extends Composer<_$AppDatabase, $StoreTable> {
  $$StoreTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StoreTableOrderingComposer
    extends Composer<_$AppDatabase, $StoreTable> {
  $$StoreTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StoreTableAnnotationComposer
    extends Composer<_$AppDatabase, $StoreTable> {
  $$StoreTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$StoreTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StoreTable,
          StoreData,
          $$StoreTableFilterComposer,
          $$StoreTableOrderingComposer,
          $$StoreTableAnnotationComposer,
          $$StoreTableCreateCompanionBuilder,
          $$StoreTableUpdateCompanionBuilder,
          (StoreData, BaseReferences<_$AppDatabase, $StoreTable, StoreData>),
          StoreData,
          PrefetchHooks Function()
        > {
  $$StoreTableTableManager(_$AppDatabase db, $StoreTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StoreTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StoreTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StoreTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> code = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StoreCompanion(
                code: code,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String code,
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StoreCompanion.insert(
                code: code,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StoreTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StoreTable,
      StoreData,
      $$StoreTableFilterComposer,
      $$StoreTableOrderingComposer,
      $$StoreTableAnnotationComposer,
      $$StoreTableCreateCompanionBuilder,
      $$StoreTableUpdateCompanionBuilder,
      (StoreData, BaseReferences<_$AppDatabase, $StoreTable, StoreData>),
      StoreData,
      PrefetchHooks Function()
    >;
typedef $$OperatorTableCreateCompanionBuilder =
    OperatorCompanion Function({
      required String macAddress,
      required String opCode,
      required String opName,
      Value<int> rowid,
    });
typedef $$OperatorTableUpdateCompanionBuilder =
    OperatorCompanion Function({
      Value<String> macAddress,
      Value<String> opCode,
      Value<String> opName,
      Value<int> rowid,
    });

class $$OperatorTableFilterComposer
    extends Composer<_$AppDatabase, $OperatorTable> {
  $$OperatorTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opCode => $composableBuilder(
    column: $table.opCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opName => $composableBuilder(
    column: $table.opName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OperatorTableOrderingComposer
    extends Composer<_$AppDatabase, $OperatorTable> {
  $$OperatorTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opCode => $composableBuilder(
    column: $table.opCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opName => $composableBuilder(
    column: $table.opName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OperatorTableAnnotationComposer
    extends Composer<_$AppDatabase, $OperatorTable> {
  $$OperatorTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get opCode =>
      $composableBuilder(column: $table.opCode, builder: (column) => column);

  GeneratedColumn<String> get opName =>
      $composableBuilder(column: $table.opName, builder: (column) => column);
}

class $$OperatorTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OperatorTable,
          OperatorData,
          $$OperatorTableFilterComposer,
          $$OperatorTableOrderingComposer,
          $$OperatorTableAnnotationComposer,
          $$OperatorTableCreateCompanionBuilder,
          $$OperatorTableUpdateCompanionBuilder,
          (
            OperatorData,
            BaseReferences<_$AppDatabase, $OperatorTable, OperatorData>,
          ),
          OperatorData,
          PrefetchHooks Function()
        > {
  $$OperatorTableTableManager(_$AppDatabase db, $OperatorTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OperatorTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OperatorTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OperatorTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> macAddress = const Value.absent(),
                Value<String> opCode = const Value.absent(),
                Value<String> opName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperatorCompanion(
                macAddress: macAddress,
                opCode: opCode,
                opName: opName,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String macAddress,
                required String opCode,
                required String opName,
                Value<int> rowid = const Value.absent(),
              }) => OperatorCompanion.insert(
                macAddress: macAddress,
                opCode: opCode,
                opName: opName,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OperatorTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OperatorTable,
      OperatorData,
      $$OperatorTableFilterComposer,
      $$OperatorTableOrderingComposer,
      $$OperatorTableAnnotationComposer,
      $$OperatorTableCreateCompanionBuilder,
      $$OperatorTableUpdateCompanionBuilder,
      (
        OperatorData,
        BaseReferences<_$AppDatabase, $OperatorTable, OperatorData>,
      ),
      OperatorData,
      PrefetchHooks Function()
    >;
typedef $$UserProfileTableCreateCompanionBuilder =
    UserProfileCompanion Function({
      required String macAddress,
      required String userName,
      Value<String?> nicNo,
      Value<String?> address,
      Value<String?> email,
      Value<String?> mobileNo,
      Value<int> rowid,
    });
typedef $$UserProfileTableUpdateCompanionBuilder =
    UserProfileCompanion Function({
      Value<String> macAddress,
      Value<String> userName,
      Value<String?> nicNo,
      Value<String?> address,
      Value<String?> email,
      Value<String?> mobileNo,
      Value<int> rowid,
    });

class $$UserProfileTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nicNo => $composableBuilder(
    column: $table.nicNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobileNo => $composableBuilder(
    column: $table.mobileNo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfileTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nicNo => $composableBuilder(
    column: $table.nicNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobileNo => $composableBuilder(
    column: $table.mobileNo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfileTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<String> get nicNo =>
      $composableBuilder(column: $table.nicNo, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get mobileNo =>
      $composableBuilder(column: $table.mobileNo, builder: (column) => column);
}

class $$UserProfileTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfileTable,
          UserProfileData,
          $$UserProfileTableFilterComposer,
          $$UserProfileTableOrderingComposer,
          $$UserProfileTableAnnotationComposer,
          $$UserProfileTableCreateCompanionBuilder,
          $$UserProfileTableUpdateCompanionBuilder,
          (
            UserProfileData,
            BaseReferences<_$AppDatabase, $UserProfileTable, UserProfileData>,
          ),
          UserProfileData,
          PrefetchHooks Function()
        > {
  $$UserProfileTableTableManager(_$AppDatabase db, $UserProfileTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfileTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfileTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> macAddress = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<String?> nicNo = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> mobileNo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfileCompanion(
                macAddress: macAddress,
                userName: userName,
                nicNo: nicNo,
                address: address,
                email: email,
                mobileNo: mobileNo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String macAddress,
                required String userName,
                Value<String?> nicNo = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> mobileNo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfileCompanion.insert(
                macAddress: macAddress,
                userName: userName,
                nicNo: nicNo,
                address: address,
                email: email,
                mobileNo: mobileNo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfileTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfileTable,
      UserProfileData,
      $$UserProfileTableFilterComposer,
      $$UserProfileTableOrderingComposer,
      $$UserProfileTableAnnotationComposer,
      $$UserProfileTableCreateCompanionBuilder,
      $$UserProfileTableUpdateCompanionBuilder,
      (
        UserProfileData,
        BaseReferences<_$AppDatabase, $UserProfileTable, UserProfileData>,
      ),
      UserProfileData,
      PrefetchHooks Function()
    >;
typedef $$ItemMovementTableCreateCompanionBuilder =
    ItemMovementCompanion Function({
      Value<int> indexNo,
      required String code,
      required String batch,
      required double qin,
      required double qout,
      required String status,
    });
typedef $$ItemMovementTableUpdateCompanionBuilder =
    ItemMovementCompanion Function({
      Value<int> indexNo,
      Value<String> code,
      Value<String> batch,
      Value<double> qin,
      Value<double> qout,
      Value<String> status,
    });

class $$ItemMovementTableFilterComposer
    extends Composer<_$AppDatabase, $ItemMovementTable> {
  $$ItemMovementTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batch => $composableBuilder(
    column: $table.batch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qin => $composableBuilder(
    column: $table.qin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qout => $composableBuilder(
    column: $table.qout,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemMovementTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemMovementTable> {
  $$ItemMovementTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batch => $composableBuilder(
    column: $table.batch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qin => $composableBuilder(
    column: $table.qin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qout => $composableBuilder(
    column: $table.qout,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemMovementTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemMovementTable> {
  $$ItemMovementTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get batch =>
      $composableBuilder(column: $table.batch, builder: (column) => column);

  GeneratedColumn<double> get qin =>
      $composableBuilder(column: $table.qin, builder: (column) => column);

  GeneratedColumn<double> get qout =>
      $composableBuilder(column: $table.qout, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$ItemMovementTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemMovementTable,
          ItemMovementData,
          $$ItemMovementTableFilterComposer,
          $$ItemMovementTableOrderingComposer,
          $$ItemMovementTableAnnotationComposer,
          $$ItemMovementTableCreateCompanionBuilder,
          $$ItemMovementTableUpdateCompanionBuilder,
          (
            ItemMovementData,
            BaseReferences<_$AppDatabase, $ItemMovementTable, ItemMovementData>,
          ),
          ItemMovementData,
          PrefetchHooks Function()
        > {
  $$ItemMovementTableTableManager(_$AppDatabase db, $ItemMovementTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemMovementTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemMovementTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemMovementTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> batch = const Value.absent(),
                Value<double> qin = const Value.absent(),
                Value<double> qout = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => ItemMovementCompanion(
                indexNo: indexNo,
                code: code,
                batch: batch,
                qin: qin,
                qout: qout,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String code,
                required String batch,
                required double qin,
                required double qout,
                required String status,
              }) => ItemMovementCompanion.insert(
                indexNo: indexNo,
                code: code,
                batch: batch,
                qin: qin,
                qout: qout,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemMovementTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemMovementTable,
      ItemMovementData,
      $$ItemMovementTableFilterComposer,
      $$ItemMovementTableOrderingComposer,
      $$ItemMovementTableAnnotationComposer,
      $$ItemMovementTableCreateCompanionBuilder,
      $$ItemMovementTableUpdateCompanionBuilder,
      (
        ItemMovementData,
        BaseReferences<_$AppDatabase, $ItemMovementTable, ItemMovementData>,
      ),
      ItemMovementData,
      PrefetchHooks Function()
    >;
typedef $$ItemFreeTableCreateCompanionBuilder =
    ItemFreeCompanion Function({
      Value<int> indexNo,
      required String code,
      required String description,
      required double qty,
      required int noOfItemsFree,
    });
typedef $$ItemFreeTableUpdateCompanionBuilder =
    ItemFreeCompanion Function({
      Value<int> indexNo,
      Value<String> code,
      Value<String> description,
      Value<double> qty,
      Value<int> noOfItemsFree,
    });

class $$ItemFreeTableFilterComposer
    extends Composer<_$AppDatabase, $ItemFreeTable> {
  $$ItemFreeTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noOfItemsFree => $composableBuilder(
    column: $table.noOfItemsFree,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemFreeTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemFreeTable> {
  $$ItemFreeTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noOfItemsFree => $composableBuilder(
    column: $table.noOfItemsFree,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemFreeTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemFreeTable> {
  $$ItemFreeTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<int> get noOfItemsFree => $composableBuilder(
    column: $table.noOfItemsFree,
    builder: (column) => column,
  );
}

class $$ItemFreeTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemFreeTable,
          ItemFreeData,
          $$ItemFreeTableFilterComposer,
          $$ItemFreeTableOrderingComposer,
          $$ItemFreeTableAnnotationComposer,
          $$ItemFreeTableCreateCompanionBuilder,
          $$ItemFreeTableUpdateCompanionBuilder,
          (
            ItemFreeData,
            BaseReferences<_$AppDatabase, $ItemFreeTable, ItemFreeData>,
          ),
          ItemFreeData,
          PrefetchHooks Function()
        > {
  $$ItemFreeTableTableManager(_$AppDatabase db, $ItemFreeTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemFreeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemFreeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemFreeTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<double> qty = const Value.absent(),
                Value<int> noOfItemsFree = const Value.absent(),
              }) => ItemFreeCompanion(
                indexNo: indexNo,
                code: code,
                description: description,
                qty: qty,
                noOfItemsFree: noOfItemsFree,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String code,
                required String description,
                required double qty,
                required int noOfItemsFree,
              }) => ItemFreeCompanion.insert(
                indexNo: indexNo,
                code: code,
                description: description,
                qty: qty,
                noOfItemsFree: noOfItemsFree,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemFreeTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemFreeTable,
      ItemFreeData,
      $$ItemFreeTableFilterComposer,
      $$ItemFreeTableOrderingComposer,
      $$ItemFreeTableAnnotationComposer,
      $$ItemFreeTableCreateCompanionBuilder,
      $$ItemFreeTableUpdateCompanionBuilder,
      (
        ItemFreeData,
        BaseReferences<_$AppDatabase, $ItemFreeTable, ItemFreeData>,
      ),
      ItemFreeData,
      PrefetchHooks Function()
    >;
typedef $$TSLSumTableCreateCompanionBuilder =
    TSLSumCompanion Function({
      Value<int> indexNo,
      required String slNo,
      required String slDate,
      required String invNo,
      required double totAmount,
      required double netAmount,
      Value<double?> returnTotal,
      Value<double?> cashAmount,
      Value<double?> chqAmount,
      Value<double?> creditAmount,
      Value<String?> discountType,
      Value<double?> discountAmount,
      required String customerCode,
      Value<String> status,
      Value<bool> isUpload,
      required String operator,
      Value<String?> cl,
      Value<String?> bc,
      Value<String?> latitude,
      Value<String?> longitude,
      required String storeCode,
      Value<String?> refNo,
    });
typedef $$TSLSumTableUpdateCompanionBuilder =
    TSLSumCompanion Function({
      Value<int> indexNo,
      Value<String> slNo,
      Value<String> slDate,
      Value<String> invNo,
      Value<double> totAmount,
      Value<double> netAmount,
      Value<double?> returnTotal,
      Value<double?> cashAmount,
      Value<double?> chqAmount,
      Value<double?> creditAmount,
      Value<String?> discountType,
      Value<double?> discountAmount,
      Value<String> customerCode,
      Value<String> status,
      Value<bool> isUpload,
      Value<String> operator,
      Value<String?> cl,
      Value<String?> bc,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<String> storeCode,
      Value<String?> refNo,
    });

class $$TSLSumTableFilterComposer
    extends Composer<_$AppDatabase, $TSLSumTable> {
  $$TSLSumTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slDate => $composableBuilder(
    column: $table.slDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invNo => $composableBuilder(
    column: $table.invNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totAmount => $composableBuilder(
    column: $table.totAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netAmount => $composableBuilder(
    column: $table.netAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get returnTotal => $composableBuilder(
    column: $table.returnTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get chqAmount => $composableBuilder(
    column: $table.chqAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operator => $composableBuilder(
    column: $table.operator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cl => $composableBuilder(
    column: $table.cl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bc => $composableBuilder(
    column: $table.bc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refNo => $composableBuilder(
    column: $table.refNo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TSLSumTableOrderingComposer
    extends Composer<_$AppDatabase, $TSLSumTable> {
  $$TSLSumTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slDate => $composableBuilder(
    column: $table.slDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invNo => $composableBuilder(
    column: $table.invNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totAmount => $composableBuilder(
    column: $table.totAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netAmount => $composableBuilder(
    column: $table.netAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get returnTotal => $composableBuilder(
    column: $table.returnTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chqAmount => $composableBuilder(
    column: $table.chqAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operator => $composableBuilder(
    column: $table.operator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cl => $composableBuilder(
    column: $table.cl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bc => $composableBuilder(
    column: $table.bc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refNo => $composableBuilder(
    column: $table.refNo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TSLSumTableAnnotationComposer
    extends Composer<_$AppDatabase, $TSLSumTable> {
  $$TSLSumTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get slNo =>
      $composableBuilder(column: $table.slNo, builder: (column) => column);

  GeneratedColumn<String> get slDate =>
      $composableBuilder(column: $table.slDate, builder: (column) => column);

  GeneratedColumn<String> get invNo =>
      $composableBuilder(column: $table.invNo, builder: (column) => column);

  GeneratedColumn<double> get totAmount =>
      $composableBuilder(column: $table.totAmount, builder: (column) => column);

  GeneratedColumn<double> get netAmount =>
      $composableBuilder(column: $table.netAmount, builder: (column) => column);

  GeneratedColumn<double> get returnTotal => $composableBuilder(
    column: $table.returnTotal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get chqAmount =>
      $composableBuilder(column: $table.chqAmount, builder: (column) => column);

  GeneratedColumn<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isUpload =>
      $composableBuilder(column: $table.isUpload, builder: (column) => column);

  GeneratedColumn<String> get operator =>
      $composableBuilder(column: $table.operator, builder: (column) => column);

  GeneratedColumn<String> get cl =>
      $composableBuilder(column: $table.cl, builder: (column) => column);

  GeneratedColumn<String> get bc =>
      $composableBuilder(column: $table.bc, builder: (column) => column);

  GeneratedColumn<String> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<String> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get storeCode =>
      $composableBuilder(column: $table.storeCode, builder: (column) => column);

  GeneratedColumn<String> get refNo =>
      $composableBuilder(column: $table.refNo, builder: (column) => column);
}

class $$TSLSumTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TSLSumTable,
          TSLSumData,
          $$TSLSumTableFilterComposer,
          $$TSLSumTableOrderingComposer,
          $$TSLSumTableAnnotationComposer,
          $$TSLSumTableCreateCompanionBuilder,
          $$TSLSumTableUpdateCompanionBuilder,
          (TSLSumData, BaseReferences<_$AppDatabase, $TSLSumTable, TSLSumData>),
          TSLSumData,
          PrefetchHooks Function()
        > {
  $$TSLSumTableTableManager(_$AppDatabase db, $TSLSumTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TSLSumTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TSLSumTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TSLSumTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> slNo = const Value.absent(),
                Value<String> slDate = const Value.absent(),
                Value<String> invNo = const Value.absent(),
                Value<double> totAmount = const Value.absent(),
                Value<double> netAmount = const Value.absent(),
                Value<double?> returnTotal = const Value.absent(),
                Value<double?> cashAmount = const Value.absent(),
                Value<double?> chqAmount = const Value.absent(),
                Value<double?> creditAmount = const Value.absent(),
                Value<String?> discountType = const Value.absent(),
                Value<double?> discountAmount = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<String> operator = const Value.absent(),
                Value<String?> cl = const Value.absent(),
                Value<String?> bc = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<String> storeCode = const Value.absent(),
                Value<String?> refNo = const Value.absent(),
              }) => TSLSumCompanion(
                indexNo: indexNo,
                slNo: slNo,
                slDate: slDate,
                invNo: invNo,
                totAmount: totAmount,
                netAmount: netAmount,
                returnTotal: returnTotal,
                cashAmount: cashAmount,
                chqAmount: chqAmount,
                creditAmount: creditAmount,
                discountType: discountType,
                discountAmount: discountAmount,
                customerCode: customerCode,
                status: status,
                isUpload: isUpload,
                operator: operator,
                cl: cl,
                bc: bc,
                latitude: latitude,
                longitude: longitude,
                storeCode: storeCode,
                refNo: refNo,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String slNo,
                required String slDate,
                required String invNo,
                required double totAmount,
                required double netAmount,
                Value<double?> returnTotal = const Value.absent(),
                Value<double?> cashAmount = const Value.absent(),
                Value<double?> chqAmount = const Value.absent(),
                Value<double?> creditAmount = const Value.absent(),
                Value<String?> discountType = const Value.absent(),
                Value<double?> discountAmount = const Value.absent(),
                required String customerCode,
                Value<String> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                required String operator,
                Value<String?> cl = const Value.absent(),
                Value<String?> bc = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                required String storeCode,
                Value<String?> refNo = const Value.absent(),
              }) => TSLSumCompanion.insert(
                indexNo: indexNo,
                slNo: slNo,
                slDate: slDate,
                invNo: invNo,
                totAmount: totAmount,
                netAmount: netAmount,
                returnTotal: returnTotal,
                cashAmount: cashAmount,
                chqAmount: chqAmount,
                creditAmount: creditAmount,
                discountType: discountType,
                discountAmount: discountAmount,
                customerCode: customerCode,
                status: status,
                isUpload: isUpload,
                operator: operator,
                cl: cl,
                bc: bc,
                latitude: latitude,
                longitude: longitude,
                storeCode: storeCode,
                refNo: refNo,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TSLSumTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TSLSumTable,
      TSLSumData,
      $$TSLSumTableFilterComposer,
      $$TSLSumTableOrderingComposer,
      $$TSLSumTableAnnotationComposer,
      $$TSLSumTableCreateCompanionBuilder,
      $$TSLSumTableUpdateCompanionBuilder,
      (TSLSumData, BaseReferences<_$AppDatabase, $TSLSumTable, TSLSumData>),
      TSLSumData,
      PrefetchHooks Function()
    >;
typedef $$TSLSumTempTableCreateCompanionBuilder =
    TSLSumTempCompanion Function({
      Value<int> indexNo,
      required String slNo,
      required String slDate,
      required String invNo,
      required double totAmount,
      required double netAmount,
      Value<double?> returnTotal,
      Value<double?> cashAmount,
      Value<double?> chqAmount,
      Value<double?> creditAmount,
      Value<String?> discountType,
      Value<double?> discountAmount,
      required String customerCode,
      required String status,
      Value<bool> isUpload,
      required String operator,
      Value<String?> cl,
      Value<String?> bc,
      Value<String?> latitude,
      Value<String?> longitude,
      required String storeCode,
      Value<String?> refNo,
    });
typedef $$TSLSumTempTableUpdateCompanionBuilder =
    TSLSumTempCompanion Function({
      Value<int> indexNo,
      Value<String> slNo,
      Value<String> slDate,
      Value<String> invNo,
      Value<double> totAmount,
      Value<double> netAmount,
      Value<double?> returnTotal,
      Value<double?> cashAmount,
      Value<double?> chqAmount,
      Value<double?> creditAmount,
      Value<String?> discountType,
      Value<double?> discountAmount,
      Value<String> customerCode,
      Value<String> status,
      Value<bool> isUpload,
      Value<String> operator,
      Value<String?> cl,
      Value<String?> bc,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<String> storeCode,
      Value<String?> refNo,
    });

class $$TSLSumTempTableFilterComposer
    extends Composer<_$AppDatabase, $TSLSumTempTable> {
  $$TSLSumTempTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slDate => $composableBuilder(
    column: $table.slDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invNo => $composableBuilder(
    column: $table.invNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totAmount => $composableBuilder(
    column: $table.totAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netAmount => $composableBuilder(
    column: $table.netAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get returnTotal => $composableBuilder(
    column: $table.returnTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get chqAmount => $composableBuilder(
    column: $table.chqAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operator => $composableBuilder(
    column: $table.operator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cl => $composableBuilder(
    column: $table.cl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bc => $composableBuilder(
    column: $table.bc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refNo => $composableBuilder(
    column: $table.refNo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TSLSumTempTableOrderingComposer
    extends Composer<_$AppDatabase, $TSLSumTempTable> {
  $$TSLSumTempTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slDate => $composableBuilder(
    column: $table.slDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invNo => $composableBuilder(
    column: $table.invNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totAmount => $composableBuilder(
    column: $table.totAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netAmount => $composableBuilder(
    column: $table.netAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get returnTotal => $composableBuilder(
    column: $table.returnTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chqAmount => $composableBuilder(
    column: $table.chqAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operator => $composableBuilder(
    column: $table.operator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cl => $composableBuilder(
    column: $table.cl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bc => $composableBuilder(
    column: $table.bc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refNo => $composableBuilder(
    column: $table.refNo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TSLSumTempTableAnnotationComposer
    extends Composer<_$AppDatabase, $TSLSumTempTable> {
  $$TSLSumTempTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get slNo =>
      $composableBuilder(column: $table.slNo, builder: (column) => column);

  GeneratedColumn<String> get slDate =>
      $composableBuilder(column: $table.slDate, builder: (column) => column);

  GeneratedColumn<String> get invNo =>
      $composableBuilder(column: $table.invNo, builder: (column) => column);

  GeneratedColumn<double> get totAmount =>
      $composableBuilder(column: $table.totAmount, builder: (column) => column);

  GeneratedColumn<double> get netAmount =>
      $composableBuilder(column: $table.netAmount, builder: (column) => column);

  GeneratedColumn<double> get returnTotal => $composableBuilder(
    column: $table.returnTotal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get chqAmount =>
      $composableBuilder(column: $table.chqAmount, builder: (column) => column);

  GeneratedColumn<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get discountType => $composableBuilder(
    column: $table.discountType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get discountAmount => $composableBuilder(
    column: $table.discountAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isUpload =>
      $composableBuilder(column: $table.isUpload, builder: (column) => column);

  GeneratedColumn<String> get operator =>
      $composableBuilder(column: $table.operator, builder: (column) => column);

  GeneratedColumn<String> get cl =>
      $composableBuilder(column: $table.cl, builder: (column) => column);

  GeneratedColumn<String> get bc =>
      $composableBuilder(column: $table.bc, builder: (column) => column);

  GeneratedColumn<String> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<String> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get storeCode =>
      $composableBuilder(column: $table.storeCode, builder: (column) => column);

  GeneratedColumn<String> get refNo =>
      $composableBuilder(column: $table.refNo, builder: (column) => column);
}

class $$TSLSumTempTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TSLSumTempTable,
          TSLSumTempData,
          $$TSLSumTempTableFilterComposer,
          $$TSLSumTempTableOrderingComposer,
          $$TSLSumTempTableAnnotationComposer,
          $$TSLSumTempTableCreateCompanionBuilder,
          $$TSLSumTempTableUpdateCompanionBuilder,
          (
            TSLSumTempData,
            BaseReferences<_$AppDatabase, $TSLSumTempTable, TSLSumTempData>,
          ),
          TSLSumTempData,
          PrefetchHooks Function()
        > {
  $$TSLSumTempTableTableManager(_$AppDatabase db, $TSLSumTempTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TSLSumTempTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TSLSumTempTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TSLSumTempTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> slNo = const Value.absent(),
                Value<String> slDate = const Value.absent(),
                Value<String> invNo = const Value.absent(),
                Value<double> totAmount = const Value.absent(),
                Value<double> netAmount = const Value.absent(),
                Value<double?> returnTotal = const Value.absent(),
                Value<double?> cashAmount = const Value.absent(),
                Value<double?> chqAmount = const Value.absent(),
                Value<double?> creditAmount = const Value.absent(),
                Value<String?> discountType = const Value.absent(),
                Value<double?> discountAmount = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<String> operator = const Value.absent(),
                Value<String?> cl = const Value.absent(),
                Value<String?> bc = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<String> storeCode = const Value.absent(),
                Value<String?> refNo = const Value.absent(),
              }) => TSLSumTempCompanion(
                indexNo: indexNo,
                slNo: slNo,
                slDate: slDate,
                invNo: invNo,
                totAmount: totAmount,
                netAmount: netAmount,
                returnTotal: returnTotal,
                cashAmount: cashAmount,
                chqAmount: chqAmount,
                creditAmount: creditAmount,
                discountType: discountType,
                discountAmount: discountAmount,
                customerCode: customerCode,
                status: status,
                isUpload: isUpload,
                operator: operator,
                cl: cl,
                bc: bc,
                latitude: latitude,
                longitude: longitude,
                storeCode: storeCode,
                refNo: refNo,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String slNo,
                required String slDate,
                required String invNo,
                required double totAmount,
                required double netAmount,
                Value<double?> returnTotal = const Value.absent(),
                Value<double?> cashAmount = const Value.absent(),
                Value<double?> chqAmount = const Value.absent(),
                Value<double?> creditAmount = const Value.absent(),
                Value<String?> discountType = const Value.absent(),
                Value<double?> discountAmount = const Value.absent(),
                required String customerCode,
                required String status,
                Value<bool> isUpload = const Value.absent(),
                required String operator,
                Value<String?> cl = const Value.absent(),
                Value<String?> bc = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                required String storeCode,
                Value<String?> refNo = const Value.absent(),
              }) => TSLSumTempCompanion.insert(
                indexNo: indexNo,
                slNo: slNo,
                slDate: slDate,
                invNo: invNo,
                totAmount: totAmount,
                netAmount: netAmount,
                returnTotal: returnTotal,
                cashAmount: cashAmount,
                chqAmount: chqAmount,
                creditAmount: creditAmount,
                discountType: discountType,
                discountAmount: discountAmount,
                customerCode: customerCode,
                status: status,
                isUpload: isUpload,
                operator: operator,
                cl: cl,
                bc: bc,
                latitude: latitude,
                longitude: longitude,
                storeCode: storeCode,
                refNo: refNo,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TSLSumTempTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TSLSumTempTable,
      TSLSumTempData,
      $$TSLSumTempTableFilterComposer,
      $$TSLSumTempTableOrderingComposer,
      $$TSLSumTempTableAnnotationComposer,
      $$TSLSumTempTableCreateCompanionBuilder,
      $$TSLSumTempTableUpdateCompanionBuilder,
      (
        TSLSumTempData,
        BaseReferences<_$AppDatabase, $TSLSumTempTable, TSLSumTempData>,
      ),
      TSLSumTempData,
      PrefetchHooks Function()
    >;
typedef $$TSLSalesDetailTableCreateCompanionBuilder =
    TSLSalesDetailCompanion Function({
      Value<int> indexNo,
      required String slNo,
      required String itemCode,
      required String storeCode,
      Value<String?> description,
      Value<String?> batchNo,
      Value<double?> salesPrice,
      Value<double?> maxPrice,
      Value<double?> discount,
      Value<double?> disAmount,
      Value<double?> qty,
      Value<String?> status,
      Value<bool> isUpload,
      Value<bool> isReturn,
      Value<bool> isFree,
      Value<double?> freeQty,
      Value<String?> freeItem,
      Value<int?> returnQty,
      Value<String?> returnReason,
    });
typedef $$TSLSalesDetailTableUpdateCompanionBuilder =
    TSLSalesDetailCompanion Function({
      Value<int> indexNo,
      Value<String> slNo,
      Value<String> itemCode,
      Value<String> storeCode,
      Value<String?> description,
      Value<String?> batchNo,
      Value<double?> salesPrice,
      Value<double?> maxPrice,
      Value<double?> discount,
      Value<double?> disAmount,
      Value<double?> qty,
      Value<String?> status,
      Value<bool> isUpload,
      Value<bool> isReturn,
      Value<bool> isFree,
      Value<double?> freeQty,
      Value<String?> freeItem,
      Value<int?> returnQty,
      Value<String?> returnReason,
    });

class $$TSLSalesDetailTableFilterComposer
    extends Composer<_$AppDatabase, $TSLSalesDetailTable> {
  $$TSLSalesDetailTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxPrice => $composableBuilder(
    column: $table.maxPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get disAmount => $composableBuilder(
    column: $table.disAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReturn => $composableBuilder(
    column: $table.isReturn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFree => $composableBuilder(
    column: $table.isFree,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get freeQty => $composableBuilder(
    column: $table.freeQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get freeItem => $composableBuilder(
    column: $table.freeItem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get returnQty => $composableBuilder(
    column: $table.returnQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TSLSalesDetailTableOrderingComposer
    extends Composer<_$AppDatabase, $TSLSalesDetailTable> {
  $$TSLSalesDetailTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxPrice => $composableBuilder(
    column: $table.maxPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get disAmount => $composableBuilder(
    column: $table.disAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReturn => $composableBuilder(
    column: $table.isReturn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFree => $composableBuilder(
    column: $table.isFree,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get freeQty => $composableBuilder(
    column: $table.freeQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get freeItem => $composableBuilder(
    column: $table.freeItem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get returnQty => $composableBuilder(
    column: $table.returnQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TSLSalesDetailTableAnnotationComposer
    extends Composer<_$AppDatabase, $TSLSalesDetailTable> {
  $$TSLSalesDetailTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get slNo =>
      $composableBuilder(column: $table.slNo, builder: (column) => column);

  GeneratedColumn<String> get itemCode =>
      $composableBuilder(column: $table.itemCode, builder: (column) => column);

  GeneratedColumn<String> get storeCode =>
      $composableBuilder(column: $table.storeCode, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get batchNo =>
      $composableBuilder(column: $table.batchNo, builder: (column) => column);

  GeneratedColumn<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxPrice =>
      $composableBuilder(column: $table.maxPrice, builder: (column) => column);

  GeneratedColumn<double> get discount =>
      $composableBuilder(column: $table.discount, builder: (column) => column);

  GeneratedColumn<double> get disAmount =>
      $composableBuilder(column: $table.disAmount, builder: (column) => column);

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isUpload =>
      $composableBuilder(column: $table.isUpload, builder: (column) => column);

  GeneratedColumn<bool> get isReturn =>
      $composableBuilder(column: $table.isReturn, builder: (column) => column);

  GeneratedColumn<bool> get isFree =>
      $composableBuilder(column: $table.isFree, builder: (column) => column);

  GeneratedColumn<double> get freeQty =>
      $composableBuilder(column: $table.freeQty, builder: (column) => column);

  GeneratedColumn<String> get freeItem =>
      $composableBuilder(column: $table.freeItem, builder: (column) => column);

  GeneratedColumn<int> get returnQty =>
      $composableBuilder(column: $table.returnQty, builder: (column) => column);

  GeneratedColumn<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => column,
  );
}

class $$TSLSalesDetailTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TSLSalesDetailTable,
          TSLSalesDetailData,
          $$TSLSalesDetailTableFilterComposer,
          $$TSLSalesDetailTableOrderingComposer,
          $$TSLSalesDetailTableAnnotationComposer,
          $$TSLSalesDetailTableCreateCompanionBuilder,
          $$TSLSalesDetailTableUpdateCompanionBuilder,
          (
            TSLSalesDetailData,
            BaseReferences<
              _$AppDatabase,
              $TSLSalesDetailTable,
              TSLSalesDetailData
            >,
          ),
          TSLSalesDetailData,
          PrefetchHooks Function()
        > {
  $$TSLSalesDetailTableTableManager(
    _$AppDatabase db,
    $TSLSalesDetailTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TSLSalesDetailTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TSLSalesDetailTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TSLSalesDetailTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> slNo = const Value.absent(),
                Value<String> itemCode = const Value.absent(),
                Value<String> storeCode = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> batchNo = const Value.absent(),
                Value<double?> salesPrice = const Value.absent(),
                Value<double?> maxPrice = const Value.absent(),
                Value<double?> discount = const Value.absent(),
                Value<double?> disAmount = const Value.absent(),
                Value<double?> qty = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<bool> isReturn = const Value.absent(),
                Value<bool> isFree = const Value.absent(),
                Value<double?> freeQty = const Value.absent(),
                Value<String?> freeItem = const Value.absent(),
                Value<int?> returnQty = const Value.absent(),
                Value<String?> returnReason = const Value.absent(),
              }) => TSLSalesDetailCompanion(
                indexNo: indexNo,
                slNo: slNo,
                itemCode: itemCode,
                storeCode: storeCode,
                description: description,
                batchNo: batchNo,
                salesPrice: salesPrice,
                maxPrice: maxPrice,
                discount: discount,
                disAmount: disAmount,
                qty: qty,
                status: status,
                isUpload: isUpload,
                isReturn: isReturn,
                isFree: isFree,
                freeQty: freeQty,
                freeItem: freeItem,
                returnQty: returnQty,
                returnReason: returnReason,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String slNo,
                required String itemCode,
                required String storeCode,
                Value<String?> description = const Value.absent(),
                Value<String?> batchNo = const Value.absent(),
                Value<double?> salesPrice = const Value.absent(),
                Value<double?> maxPrice = const Value.absent(),
                Value<double?> discount = const Value.absent(),
                Value<double?> disAmount = const Value.absent(),
                Value<double?> qty = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<bool> isReturn = const Value.absent(),
                Value<bool> isFree = const Value.absent(),
                Value<double?> freeQty = const Value.absent(),
                Value<String?> freeItem = const Value.absent(),
                Value<int?> returnQty = const Value.absent(),
                Value<String?> returnReason = const Value.absent(),
              }) => TSLSalesDetailCompanion.insert(
                indexNo: indexNo,
                slNo: slNo,
                itemCode: itemCode,
                storeCode: storeCode,
                description: description,
                batchNo: batchNo,
                salesPrice: salesPrice,
                maxPrice: maxPrice,
                discount: discount,
                disAmount: disAmount,
                qty: qty,
                status: status,
                isUpload: isUpload,
                isReturn: isReturn,
                isFree: isFree,
                freeQty: freeQty,
                freeItem: freeItem,
                returnQty: returnQty,
                returnReason: returnReason,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TSLSalesDetailTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TSLSalesDetailTable,
      TSLSalesDetailData,
      $$TSLSalesDetailTableFilterComposer,
      $$TSLSalesDetailTableOrderingComposer,
      $$TSLSalesDetailTableAnnotationComposer,
      $$TSLSalesDetailTableCreateCompanionBuilder,
      $$TSLSalesDetailTableUpdateCompanionBuilder,
      (
        TSLSalesDetailData,
        BaseReferences<_$AppDatabase, $TSLSalesDetailTable, TSLSalesDetailData>,
      ),
      TSLSalesDetailData,
      PrefetchHooks Function()
    >;
typedef $$TSLSalesDetailTempTableCreateCompanionBuilder =
    TSLSalesDetailTempCompanion Function({
      Value<int> indexNo,
      required String slNo,
      required String itemCode,
      required String storeCode,
      Value<String?> description,
      Value<String?> batchNo,
      Value<double?> salesPrice,
      Value<double?> maxPrice,
      Value<double?> qty,
      Value<String?> status,
      Value<bool> isUpload,
      Value<bool> isReturn,
      Value<bool> isFree,
      Value<double?> freeQty,
      Value<String?> freeItem,
      Value<int?> returnQty,
      Value<String?> returnReason,
    });
typedef $$TSLSalesDetailTempTableUpdateCompanionBuilder =
    TSLSalesDetailTempCompanion Function({
      Value<int> indexNo,
      Value<String> slNo,
      Value<String> itemCode,
      Value<String> storeCode,
      Value<String?> description,
      Value<String?> batchNo,
      Value<double?> salesPrice,
      Value<double?> maxPrice,
      Value<double?> qty,
      Value<String?> status,
      Value<bool> isUpload,
      Value<bool> isReturn,
      Value<bool> isFree,
      Value<double?> freeQty,
      Value<String?> freeItem,
      Value<int?> returnQty,
      Value<String?> returnReason,
    });

class $$TSLSalesDetailTempTableFilterComposer
    extends Composer<_$AppDatabase, $TSLSalesDetailTempTable> {
  $$TSLSalesDetailTempTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxPrice => $composableBuilder(
    column: $table.maxPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReturn => $composableBuilder(
    column: $table.isReturn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFree => $composableBuilder(
    column: $table.isFree,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get freeQty => $composableBuilder(
    column: $table.freeQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get freeItem => $composableBuilder(
    column: $table.freeItem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get returnQty => $composableBuilder(
    column: $table.returnQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TSLSalesDetailTempTableOrderingComposer
    extends Composer<_$AppDatabase, $TSLSalesDetailTempTable> {
  $$TSLSalesDetailTempTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxPrice => $composableBuilder(
    column: $table.maxPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReturn => $composableBuilder(
    column: $table.isReturn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFree => $composableBuilder(
    column: $table.isFree,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get freeQty => $composableBuilder(
    column: $table.freeQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get freeItem => $composableBuilder(
    column: $table.freeItem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get returnQty => $composableBuilder(
    column: $table.returnQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TSLSalesDetailTempTableAnnotationComposer
    extends Composer<_$AppDatabase, $TSLSalesDetailTempTable> {
  $$TSLSalesDetailTempTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get slNo =>
      $composableBuilder(column: $table.slNo, builder: (column) => column);

  GeneratedColumn<String> get itemCode =>
      $composableBuilder(column: $table.itemCode, builder: (column) => column);

  GeneratedColumn<String> get storeCode =>
      $composableBuilder(column: $table.storeCode, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get batchNo =>
      $composableBuilder(column: $table.batchNo, builder: (column) => column);

  GeneratedColumn<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxPrice =>
      $composableBuilder(column: $table.maxPrice, builder: (column) => column);

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isUpload =>
      $composableBuilder(column: $table.isUpload, builder: (column) => column);

  GeneratedColumn<bool> get isReturn =>
      $composableBuilder(column: $table.isReturn, builder: (column) => column);

  GeneratedColumn<bool> get isFree =>
      $composableBuilder(column: $table.isFree, builder: (column) => column);

  GeneratedColumn<double> get freeQty =>
      $composableBuilder(column: $table.freeQty, builder: (column) => column);

  GeneratedColumn<String> get freeItem =>
      $composableBuilder(column: $table.freeItem, builder: (column) => column);

  GeneratedColumn<int> get returnQty =>
      $composableBuilder(column: $table.returnQty, builder: (column) => column);

  GeneratedColumn<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => column,
  );
}

class $$TSLSalesDetailTempTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TSLSalesDetailTempTable,
          TSLSalesDetailTempData,
          $$TSLSalesDetailTempTableFilterComposer,
          $$TSLSalesDetailTempTableOrderingComposer,
          $$TSLSalesDetailTempTableAnnotationComposer,
          $$TSLSalesDetailTempTableCreateCompanionBuilder,
          $$TSLSalesDetailTempTableUpdateCompanionBuilder,
          (
            TSLSalesDetailTempData,
            BaseReferences<
              _$AppDatabase,
              $TSLSalesDetailTempTable,
              TSLSalesDetailTempData
            >,
          ),
          TSLSalesDetailTempData,
          PrefetchHooks Function()
        > {
  $$TSLSalesDetailTempTableTableManager(
    _$AppDatabase db,
    $TSLSalesDetailTempTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TSLSalesDetailTempTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TSLSalesDetailTempTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TSLSalesDetailTempTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> slNo = const Value.absent(),
                Value<String> itemCode = const Value.absent(),
                Value<String> storeCode = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> batchNo = const Value.absent(),
                Value<double?> salesPrice = const Value.absent(),
                Value<double?> maxPrice = const Value.absent(),
                Value<double?> qty = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<bool> isReturn = const Value.absent(),
                Value<bool> isFree = const Value.absent(),
                Value<double?> freeQty = const Value.absent(),
                Value<String?> freeItem = const Value.absent(),
                Value<int?> returnQty = const Value.absent(),
                Value<String?> returnReason = const Value.absent(),
              }) => TSLSalesDetailTempCompanion(
                indexNo: indexNo,
                slNo: slNo,
                itemCode: itemCode,
                storeCode: storeCode,
                description: description,
                batchNo: batchNo,
                salesPrice: salesPrice,
                maxPrice: maxPrice,
                qty: qty,
                status: status,
                isUpload: isUpload,
                isReturn: isReturn,
                isFree: isFree,
                freeQty: freeQty,
                freeItem: freeItem,
                returnQty: returnQty,
                returnReason: returnReason,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String slNo,
                required String itemCode,
                required String storeCode,
                Value<String?> description = const Value.absent(),
                Value<String?> batchNo = const Value.absent(),
                Value<double?> salesPrice = const Value.absent(),
                Value<double?> maxPrice = const Value.absent(),
                Value<double?> qty = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<bool> isReturn = const Value.absent(),
                Value<bool> isFree = const Value.absent(),
                Value<double?> freeQty = const Value.absent(),
                Value<String?> freeItem = const Value.absent(),
                Value<int?> returnQty = const Value.absent(),
                Value<String?> returnReason = const Value.absent(),
              }) => TSLSalesDetailTempCompanion.insert(
                indexNo: indexNo,
                slNo: slNo,
                itemCode: itemCode,
                storeCode: storeCode,
                description: description,
                batchNo: batchNo,
                salesPrice: salesPrice,
                maxPrice: maxPrice,
                qty: qty,
                status: status,
                isUpload: isUpload,
                isReturn: isReturn,
                isFree: isFree,
                freeQty: freeQty,
                freeItem: freeItem,
                returnQty: returnQty,
                returnReason: returnReason,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TSLSalesDetailTempTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TSLSalesDetailTempTable,
      TSLSalesDetailTempData,
      $$TSLSalesDetailTempTableFilterComposer,
      $$TSLSalesDetailTempTableOrderingComposer,
      $$TSLSalesDetailTempTableAnnotationComposer,
      $$TSLSalesDetailTempTableCreateCompanionBuilder,
      $$TSLSalesDetailTempTableUpdateCompanionBuilder,
      (
        TSLSalesDetailTempData,
        BaseReferences<
          _$AppDatabase,
          $TSLSalesDetailTempTable,
          TSLSalesDetailTempData
        >,
      ),
      TSLSalesDetailTempData,
      PrefetchHooks Function()
    >;
typedef $$BankDetailsTableCreateCompanionBuilder =
    BankDetailsCompanion Function({
      Value<int> indexNo,
      required String code,
      required String name,
      Value<String?> branchCode,
      Value<String?> branchName,
    });
typedef $$BankDetailsTableUpdateCompanionBuilder =
    BankDetailsCompanion Function({
      Value<int> indexNo,
      Value<String> code,
      Value<String> name,
      Value<String?> branchCode,
      Value<String?> branchName,
    });

class $$BankDetailsTableFilterComposer
    extends Composer<_$AppDatabase, $BankDetailsTable> {
  $$BankDetailsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branchCode => $composableBuilder(
    column: $table.branchCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branchName => $composableBuilder(
    column: $table.branchName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BankDetailsTableOrderingComposer
    extends Composer<_$AppDatabase, $BankDetailsTable> {
  $$BankDetailsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branchCode => $composableBuilder(
    column: $table.branchCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branchName => $composableBuilder(
    column: $table.branchName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BankDetailsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BankDetailsTable> {
  $$BankDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get branchCode => $composableBuilder(
    column: $table.branchCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get branchName => $composableBuilder(
    column: $table.branchName,
    builder: (column) => column,
  );
}

class $$BankDetailsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BankDetailsTable,
          BankDetail,
          $$BankDetailsTableFilterComposer,
          $$BankDetailsTableOrderingComposer,
          $$BankDetailsTableAnnotationComposer,
          $$BankDetailsTableCreateCompanionBuilder,
          $$BankDetailsTableUpdateCompanionBuilder,
          (
            BankDetail,
            BaseReferences<_$AppDatabase, $BankDetailsTable, BankDetail>,
          ),
          BankDetail,
          PrefetchHooks Function()
        > {
  $$BankDetailsTableTableManager(_$AppDatabase db, $BankDetailsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BankDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BankDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BankDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> branchCode = const Value.absent(),
                Value<String?> branchName = const Value.absent(),
              }) => BankDetailsCompanion(
                indexNo: indexNo,
                code: code,
                name: name,
                branchCode: branchCode,
                branchName: branchName,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String code,
                required String name,
                Value<String?> branchCode = const Value.absent(),
                Value<String?> branchName = const Value.absent(),
              }) => BankDetailsCompanion.insert(
                indexNo: indexNo,
                code: code,
                name: name,
                branchCode: branchCode,
                branchName: branchName,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BankDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BankDetailsTable,
      BankDetail,
      $$BankDetailsTableFilterComposer,
      $$BankDetailsTableOrderingComposer,
      $$BankDetailsTableAnnotationComposer,
      $$BankDetailsTableCreateCompanionBuilder,
      $$BankDetailsTableUpdateCompanionBuilder,
      (
        BankDetail,
        BaseReferences<_$AppDatabase, $BankDetailsTable, BankDetail>,
      ),
      BankDetail,
      PrefetchHooks Function()
    >;
typedef $$UserLoginTableCreateCompanionBuilder =
    UserLoginCompanion Function({
      Value<int> indexNo,
      Value<int?> userId,
      required String macAddress,
      required String code,
      required String username,
      Value<String?> cluster,
      Value<String?> branch,
      Value<String?> status,
    });
typedef $$UserLoginTableUpdateCompanionBuilder =
    UserLoginCompanion Function({
      Value<int> indexNo,
      Value<int?> userId,
      Value<String> macAddress,
      Value<String> code,
      Value<String> username,
      Value<String?> cluster,
      Value<String?> branch,
      Value<String?> status,
    });

class $$UserLoginTableFilterComposer
    extends Composer<_$AppDatabase, $UserLoginTable> {
  $$UserLoginTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cluster => $composableBuilder(
    column: $table.cluster,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserLoginTableOrderingComposer
    extends Composer<_$AppDatabase, $UserLoginTable> {
  $$UserLoginTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cluster => $composableBuilder(
    column: $table.cluster,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserLoginTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserLoginTable> {
  $$UserLoginTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get macAddress => $composableBuilder(
    column: $table.macAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get cluster =>
      $composableBuilder(column: $table.cluster, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$UserLoginTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserLoginTable,
          UserLoginData,
          $$UserLoginTableFilterComposer,
          $$UserLoginTableOrderingComposer,
          $$UserLoginTableAnnotationComposer,
          $$UserLoginTableCreateCompanionBuilder,
          $$UserLoginTableUpdateCompanionBuilder,
          (
            UserLoginData,
            BaseReferences<_$AppDatabase, $UserLoginTable, UserLoginData>,
          ),
          UserLoginData,
          PrefetchHooks Function()
        > {
  $$UserLoginTableTableManager(_$AppDatabase db, $UserLoginTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserLoginTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserLoginTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserLoginTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                Value<String> macAddress = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String?> cluster = const Value.absent(),
                Value<String?> branch = const Value.absent(),
                Value<String?> status = const Value.absent(),
              }) => UserLoginCompanion(
                indexNo: indexNo,
                userId: userId,
                macAddress: macAddress,
                code: code,
                username: username,
                cluster: cluster,
                branch: branch,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                required String macAddress,
                required String code,
                required String username,
                Value<String?> cluster = const Value.absent(),
                Value<String?> branch = const Value.absent(),
                Value<String?> status = const Value.absent(),
              }) => UserLoginCompanion.insert(
                indexNo: indexNo,
                userId: userId,
                macAddress: macAddress,
                code: code,
                username: username,
                cluster: cluster,
                branch: branch,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserLoginTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserLoginTable,
      UserLoginData,
      $$UserLoginTableFilterComposer,
      $$UserLoginTableOrderingComposer,
      $$UserLoginTableAnnotationComposer,
      $$UserLoginTableCreateCompanionBuilder,
      $$UserLoginTableUpdateCompanionBuilder,
      (
        UserLoginData,
        BaseReferences<_$AppDatabase, $UserLoginTable, UserLoginData>,
      ),
      UserLoginData,
      PrefetchHooks Function()
    >;
typedef $$ChequeDetailsTableCreateCompanionBuilder =
    ChequeDetailsCompanion Function({
      Value<int> indexNo,
      required String slNo,
      required String customerCode,
      required String bank,
      required String branch,
      required String accNo,
      required String chqNo,
      required String chqDate,
      required double amount,
      required String type,
      Value<bool> isUpload,
    });
typedef $$ChequeDetailsTableUpdateCompanionBuilder =
    ChequeDetailsCompanion Function({
      Value<int> indexNo,
      Value<String> slNo,
      Value<String> customerCode,
      Value<String> bank,
      Value<String> branch,
      Value<String> accNo,
      Value<String> chqNo,
      Value<String> chqDate,
      Value<double> amount,
      Value<String> type,
      Value<bool> isUpload,
    });

class $$ChequeDetailsTableFilterComposer
    extends Composer<_$AppDatabase, $ChequeDetailsTable> {
  $$ChequeDetailsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accNo => $composableBuilder(
    column: $table.accNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chqNo => $composableBuilder(
    column: $table.chqNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chqDate => $composableBuilder(
    column: $table.chqDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChequeDetailsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChequeDetailsTable> {
  $$ChequeDetailsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accNo => $composableBuilder(
    column: $table.accNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chqNo => $composableBuilder(
    column: $table.chqNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chqDate => $composableBuilder(
    column: $table.chqDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChequeDetailsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChequeDetailsTable> {
  $$ChequeDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get slNo =>
      $composableBuilder(column: $table.slNo, builder: (column) => column);

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bank =>
      $composableBuilder(column: $table.bank, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get accNo =>
      $composableBuilder(column: $table.accNo, builder: (column) => column);

  GeneratedColumn<String> get chqNo =>
      $composableBuilder(column: $table.chqNo, builder: (column) => column);

  GeneratedColumn<String> get chqDate =>
      $composableBuilder(column: $table.chqDate, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get isUpload =>
      $composableBuilder(column: $table.isUpload, builder: (column) => column);
}

class $$ChequeDetailsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChequeDetailsTable,
          ChequeDetail,
          $$ChequeDetailsTableFilterComposer,
          $$ChequeDetailsTableOrderingComposer,
          $$ChequeDetailsTableAnnotationComposer,
          $$ChequeDetailsTableCreateCompanionBuilder,
          $$ChequeDetailsTableUpdateCompanionBuilder,
          (
            ChequeDetail,
            BaseReferences<_$AppDatabase, $ChequeDetailsTable, ChequeDetail>,
          ),
          ChequeDetail,
          PrefetchHooks Function()
        > {
  $$ChequeDetailsTableTableManager(_$AppDatabase db, $ChequeDetailsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChequeDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChequeDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChequeDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> slNo = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> bank = const Value.absent(),
                Value<String> branch = const Value.absent(),
                Value<String> accNo = const Value.absent(),
                Value<String> chqNo = const Value.absent(),
                Value<String> chqDate = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
              }) => ChequeDetailsCompanion(
                indexNo: indexNo,
                slNo: slNo,
                customerCode: customerCode,
                bank: bank,
                branch: branch,
                accNo: accNo,
                chqNo: chqNo,
                chqDate: chqDate,
                amount: amount,
                type: type,
                isUpload: isUpload,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String slNo,
                required String customerCode,
                required String bank,
                required String branch,
                required String accNo,
                required String chqNo,
                required String chqDate,
                required double amount,
                required String type,
                Value<bool> isUpload = const Value.absent(),
              }) => ChequeDetailsCompanion.insert(
                indexNo: indexNo,
                slNo: slNo,
                customerCode: customerCode,
                bank: bank,
                branch: branch,
                accNo: accNo,
                chqNo: chqNo,
                chqDate: chqDate,
                amount: amount,
                type: type,
                isUpload: isUpload,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChequeDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChequeDetailsTable,
      ChequeDetail,
      $$ChequeDetailsTableFilterComposer,
      $$ChequeDetailsTableOrderingComposer,
      $$ChequeDetailsTableAnnotationComposer,
      $$ChequeDetailsTableCreateCompanionBuilder,
      $$ChequeDetailsTableUpdateCompanionBuilder,
      (
        ChequeDetail,
        BaseReferences<_$AppDatabase, $ChequeDetailsTable, ChequeDetail>,
      ),
      ChequeDetail,
      PrefetchHooks Function()
    >;
typedef $$ArrearsListTableCreateCompanionBuilder =
    ArrearsListCompanion Function({
      Value<int> indexNo,
      required String mobRef,
      Value<String?> nno,
      Value<String?> agrNo,
      Value<String?> customerId,
      Value<String?> customerName,
      Value<String?> address,
      Value<String?> nic,
      Value<String?> tp,
      Value<String?> totPaid,
      Value<String?> totBal,
      Value<String?> balance,
      Value<String?> storeId,
      Value<String?> installment,
      Value<String?> otherChargers,
      Value<String?> penalty,
      Value<String?> root,
    });
typedef $$ArrearsListTableUpdateCompanionBuilder =
    ArrearsListCompanion Function({
      Value<int> indexNo,
      Value<String> mobRef,
      Value<String?> nno,
      Value<String?> agrNo,
      Value<String?> customerId,
      Value<String?> customerName,
      Value<String?> address,
      Value<String?> nic,
      Value<String?> tp,
      Value<String?> totPaid,
      Value<String?> totBal,
      Value<String?> balance,
      Value<String?> storeId,
      Value<String?> installment,
      Value<String?> otherChargers,
      Value<String?> penalty,
      Value<String?> root,
    });

class $$ArrearsListTableFilterComposer
    extends Composer<_$AppDatabase, $ArrearsListTable> {
  $$ArrearsListTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobRef => $composableBuilder(
    column: $table.mobRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nno => $composableBuilder(
    column: $table.nno,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agrNo => $composableBuilder(
    column: $table.agrNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nic => $composableBuilder(
    column: $table.nic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tp => $composableBuilder(
    column: $table.tp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get totPaid => $composableBuilder(
    column: $table.totPaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get totBal => $composableBuilder(
    column: $table.totBal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeId => $composableBuilder(
    column: $table.storeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get installment => $composableBuilder(
    column: $table.installment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get otherChargers => $composableBuilder(
    column: $table.otherChargers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get penalty => $composableBuilder(
    column: $table.penalty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get root => $composableBuilder(
    column: $table.root,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ArrearsListTableOrderingComposer
    extends Composer<_$AppDatabase, $ArrearsListTable> {
  $$ArrearsListTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobRef => $composableBuilder(
    column: $table.mobRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nno => $composableBuilder(
    column: $table.nno,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agrNo => $composableBuilder(
    column: $table.agrNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nic => $composableBuilder(
    column: $table.nic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tp => $composableBuilder(
    column: $table.tp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get totPaid => $composableBuilder(
    column: $table.totPaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get totBal => $composableBuilder(
    column: $table.totBal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeId => $composableBuilder(
    column: $table.storeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get installment => $composableBuilder(
    column: $table.installment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get otherChargers => $composableBuilder(
    column: $table.otherChargers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get penalty => $composableBuilder(
    column: $table.penalty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get root => $composableBuilder(
    column: $table.root,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArrearsListTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArrearsListTable> {
  $$ArrearsListTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get mobRef =>
      $composableBuilder(column: $table.mobRef, builder: (column) => column);

  GeneratedColumn<String> get nno =>
      $composableBuilder(column: $table.nno, builder: (column) => column);

  GeneratedColumn<String> get agrNo =>
      $composableBuilder(column: $table.agrNo, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get nic =>
      $composableBuilder(column: $table.nic, builder: (column) => column);

  GeneratedColumn<String> get tp =>
      $composableBuilder(column: $table.tp, builder: (column) => column);

  GeneratedColumn<String> get totPaid =>
      $composableBuilder(column: $table.totPaid, builder: (column) => column);

  GeneratedColumn<String> get totBal =>
      $composableBuilder(column: $table.totBal, builder: (column) => column);

  GeneratedColumn<String> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<String> get storeId =>
      $composableBuilder(column: $table.storeId, builder: (column) => column);

  GeneratedColumn<String> get installment => $composableBuilder(
    column: $table.installment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get otherChargers => $composableBuilder(
    column: $table.otherChargers,
    builder: (column) => column,
  );

  GeneratedColumn<String> get penalty =>
      $composableBuilder(column: $table.penalty, builder: (column) => column);

  GeneratedColumn<String> get root =>
      $composableBuilder(column: $table.root, builder: (column) => column);
}

class $$ArrearsListTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ArrearsListTable,
          ArrearsListData,
          $$ArrearsListTableFilterComposer,
          $$ArrearsListTableOrderingComposer,
          $$ArrearsListTableAnnotationComposer,
          $$ArrearsListTableCreateCompanionBuilder,
          $$ArrearsListTableUpdateCompanionBuilder,
          (
            ArrearsListData,
            BaseReferences<_$AppDatabase, $ArrearsListTable, ArrearsListData>,
          ),
          ArrearsListData,
          PrefetchHooks Function()
        > {
  $$ArrearsListTableTableManager(_$AppDatabase db, $ArrearsListTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArrearsListTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArrearsListTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArrearsListTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> mobRef = const Value.absent(),
                Value<String?> nno = const Value.absent(),
                Value<String?> agrNo = const Value.absent(),
                Value<String?> customerId = const Value.absent(),
                Value<String?> customerName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> nic = const Value.absent(),
                Value<String?> tp = const Value.absent(),
                Value<String?> totPaid = const Value.absent(),
                Value<String?> totBal = const Value.absent(),
                Value<String?> balance = const Value.absent(),
                Value<String?> storeId = const Value.absent(),
                Value<String?> installment = const Value.absent(),
                Value<String?> otherChargers = const Value.absent(),
                Value<String?> penalty = const Value.absent(),
                Value<String?> root = const Value.absent(),
              }) => ArrearsListCompanion(
                indexNo: indexNo,
                mobRef: mobRef,
                nno: nno,
                agrNo: agrNo,
                customerId: customerId,
                customerName: customerName,
                address: address,
                nic: nic,
                tp: tp,
                totPaid: totPaid,
                totBal: totBal,
                balance: balance,
                storeId: storeId,
                installment: installment,
                otherChargers: otherChargers,
                penalty: penalty,
                root: root,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String mobRef,
                Value<String?> nno = const Value.absent(),
                Value<String?> agrNo = const Value.absent(),
                Value<String?> customerId = const Value.absent(),
                Value<String?> customerName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> nic = const Value.absent(),
                Value<String?> tp = const Value.absent(),
                Value<String?> totPaid = const Value.absent(),
                Value<String?> totBal = const Value.absent(),
                Value<String?> balance = const Value.absent(),
                Value<String?> storeId = const Value.absent(),
                Value<String?> installment = const Value.absent(),
                Value<String?> otherChargers = const Value.absent(),
                Value<String?> penalty = const Value.absent(),
                Value<String?> root = const Value.absent(),
              }) => ArrearsListCompanion.insert(
                indexNo: indexNo,
                mobRef: mobRef,
                nno: nno,
                agrNo: agrNo,
                customerId: customerId,
                customerName: customerName,
                address: address,
                nic: nic,
                tp: tp,
                totPaid: totPaid,
                totBal: totBal,
                balance: balance,
                storeId: storeId,
                installment: installment,
                otherChargers: otherChargers,
                penalty: penalty,
                root: root,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ArrearsListTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ArrearsListTable,
      ArrearsListData,
      $$ArrearsListTableFilterComposer,
      $$ArrearsListTableOrderingComposer,
      $$ArrearsListTableAnnotationComposer,
      $$ArrearsListTableCreateCompanionBuilder,
      $$ArrearsListTableUpdateCompanionBuilder,
      (
        ArrearsListData,
        BaseReferences<_$AppDatabase, $ArrearsListTable, ArrearsListData>,
      ),
      ArrearsListData,
      PrefetchHooks Function()
    >;
typedef $$ArrearsListItemTableCreateCompanionBuilder =
    ArrearsListItemCompanion Function({
      Value<int> indexNo,
      required String mobRef,
      required String itemName,
    });
typedef $$ArrearsListItemTableUpdateCompanionBuilder =
    ArrearsListItemCompanion Function({
      Value<int> indexNo,
      Value<String> mobRef,
      Value<String> itemName,
    });

class $$ArrearsListItemTableFilterComposer
    extends Composer<_$AppDatabase, $ArrearsListItemTable> {
  $$ArrearsListItemTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobRef => $composableBuilder(
    column: $table.mobRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ArrearsListItemTableOrderingComposer
    extends Composer<_$AppDatabase, $ArrearsListItemTable> {
  $$ArrearsListItemTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobRef => $composableBuilder(
    column: $table.mobRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArrearsListItemTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArrearsListItemTable> {
  $$ArrearsListItemTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get mobRef =>
      $composableBuilder(column: $table.mobRef, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);
}

class $$ArrearsListItemTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ArrearsListItemTable,
          ArrearsListItemData,
          $$ArrearsListItemTableFilterComposer,
          $$ArrearsListItemTableOrderingComposer,
          $$ArrearsListItemTableAnnotationComposer,
          $$ArrearsListItemTableCreateCompanionBuilder,
          $$ArrearsListItemTableUpdateCompanionBuilder,
          (
            ArrearsListItemData,
            BaseReferences<
              _$AppDatabase,
              $ArrearsListItemTable,
              ArrearsListItemData
            >,
          ),
          ArrearsListItemData,
          PrefetchHooks Function()
        > {
  $$ArrearsListItemTableTableManager(
    _$AppDatabase db,
    $ArrearsListItemTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArrearsListItemTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArrearsListItemTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArrearsListItemTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> mobRef = const Value.absent(),
                Value<String> itemName = const Value.absent(),
              }) => ArrearsListItemCompanion(
                indexNo: indexNo,
                mobRef: mobRef,
                itemName: itemName,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String mobRef,
                required String itemName,
              }) => ArrearsListItemCompanion.insert(
                indexNo: indexNo,
                mobRef: mobRef,
                itemName: itemName,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ArrearsListItemTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ArrearsListItemTable,
      ArrearsListItemData,
      $$ArrearsListItemTableFilterComposer,
      $$ArrearsListItemTableOrderingComposer,
      $$ArrearsListItemTableAnnotationComposer,
      $$ArrearsListItemTableCreateCompanionBuilder,
      $$ArrearsListItemTableUpdateCompanionBuilder,
      (
        ArrearsListItemData,
        BaseReferences<
          _$AppDatabase,
          $ArrearsListItemTable,
          ArrearsListItemData
        >,
      ),
      ArrearsListItemData,
      PrefetchHooks Function()
    >;
typedef $$ReceiptTableCreateCompanionBuilder =
    ReceiptCompanion Function({
      Value<int> receiptNo,
      Value<String?> date,
      Value<int?> nno,
      Value<String?> time,
      Value<int?> sesCode,
      Value<String?> agreementNo,
      Value<String?> customerId,
      Value<double?> amount,
      Value<double?> paidAmount,
      Value<String?> payType,
      Value<double?> chequeAmount,
      Value<double?> cashAmount,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<String?> status,
      Value<bool> isUpload,
    });
typedef $$ReceiptTableUpdateCompanionBuilder =
    ReceiptCompanion Function({
      Value<int> receiptNo,
      Value<String?> date,
      Value<int?> nno,
      Value<String?> time,
      Value<int?> sesCode,
      Value<String?> agreementNo,
      Value<String?> customerId,
      Value<double?> amount,
      Value<double?> paidAmount,
      Value<String?> payType,
      Value<double?> chequeAmount,
      Value<double?> cashAmount,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<String?> status,
      Value<bool> isUpload,
    });

class $$ReceiptTableFilterComposer
    extends Composer<_$AppDatabase, $ReceiptTable> {
  $$ReceiptTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nno => $composableBuilder(
    column: $table.nno,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sesCode => $composableBuilder(
    column: $table.sesCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agreementNo => $composableBuilder(
    column: $table.agreementNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payType => $composableBuilder(
    column: $table.payType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get chequeAmount => $composableBuilder(
    column: $table.chequeAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReceiptTableOrderingComposer
    extends Composer<_$AppDatabase, $ReceiptTable> {
  $$ReceiptTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nno => $composableBuilder(
    column: $table.nno,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sesCode => $composableBuilder(
    column: $table.sesCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agreementNo => $composableBuilder(
    column: $table.agreementNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payType => $composableBuilder(
    column: $table.payType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chequeAmount => $composableBuilder(
    column: $table.chequeAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReceiptTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReceiptTable> {
  $$ReceiptTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get receiptNo =>
      $composableBuilder(column: $table.receiptNo, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get nno =>
      $composableBuilder(column: $table.nno, builder: (column) => column);

  GeneratedColumn<String> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<int> get sesCode =>
      $composableBuilder(column: $table.sesCode, builder: (column) => column);

  GeneratedColumn<String> get agreementNo => $composableBuilder(
    column: $table.agreementNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payType =>
      $composableBuilder(column: $table.payType, builder: (column) => column);

  GeneratedColumn<double> get chequeAmount => $composableBuilder(
    column: $table.chequeAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cashAmount => $composableBuilder(
    column: $table.cashAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<String> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isUpload =>
      $composableBuilder(column: $table.isUpload, builder: (column) => column);
}

class $$ReceiptTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReceiptTable,
          ReceiptData,
          $$ReceiptTableFilterComposer,
          $$ReceiptTableOrderingComposer,
          $$ReceiptTableAnnotationComposer,
          $$ReceiptTableCreateCompanionBuilder,
          $$ReceiptTableUpdateCompanionBuilder,
          (
            ReceiptData,
            BaseReferences<_$AppDatabase, $ReceiptTable, ReceiptData>,
          ),
          ReceiptData,
          PrefetchHooks Function()
        > {
  $$ReceiptTableTableManager(_$AppDatabase db, $ReceiptTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReceiptTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReceiptTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReceiptTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> receiptNo = const Value.absent(),
                Value<String?> date = const Value.absent(),
                Value<int?> nno = const Value.absent(),
                Value<String?> time = const Value.absent(),
                Value<int?> sesCode = const Value.absent(),
                Value<String?> agreementNo = const Value.absent(),
                Value<String?> customerId = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<double?> paidAmount = const Value.absent(),
                Value<String?> payType = const Value.absent(),
                Value<double?> chequeAmount = const Value.absent(),
                Value<double?> cashAmount = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
              }) => ReceiptCompanion(
                receiptNo: receiptNo,
                date: date,
                nno: nno,
                time: time,
                sesCode: sesCode,
                agreementNo: agreementNo,
                customerId: customerId,
                amount: amount,
                paidAmount: paidAmount,
                payType: payType,
                chequeAmount: chequeAmount,
                cashAmount: cashAmount,
                latitude: latitude,
                longitude: longitude,
                status: status,
                isUpload: isUpload,
              ),
          createCompanionCallback:
              ({
                Value<int> receiptNo = const Value.absent(),
                Value<String?> date = const Value.absent(),
                Value<int?> nno = const Value.absent(),
                Value<String?> time = const Value.absent(),
                Value<int?> sesCode = const Value.absent(),
                Value<String?> agreementNo = const Value.absent(),
                Value<String?> customerId = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<double?> paidAmount = const Value.absent(),
                Value<String?> payType = const Value.absent(),
                Value<double?> chequeAmount = const Value.absent(),
                Value<double?> cashAmount = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
              }) => ReceiptCompanion.insert(
                receiptNo: receiptNo,
                date: date,
                nno: nno,
                time: time,
                sesCode: sesCode,
                agreementNo: agreementNo,
                customerId: customerId,
                amount: amount,
                paidAmount: paidAmount,
                payType: payType,
                chequeAmount: chequeAmount,
                cashAmount: cashAmount,
                latitude: latitude,
                longitude: longitude,
                status: status,
                isUpload: isUpload,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReceiptTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReceiptTable,
      ReceiptData,
      $$ReceiptTableFilterComposer,
      $$ReceiptTableOrderingComposer,
      $$ReceiptTableAnnotationComposer,
      $$ReceiptTableCreateCompanionBuilder,
      $$ReceiptTableUpdateCompanionBuilder,
      (ReceiptData, BaseReferences<_$AppDatabase, $ReceiptTable, ReceiptData>),
      ReceiptData,
      PrefetchHooks Function()
    >;
typedef $$ReceiptHistoryTableCreateCompanionBuilder =
    ReceiptHistoryCompanion Function({
      Value<int> indexNo,
      Value<String?> receiptNo,
      Value<String?> date,
      Value<String?> time,
      Value<int?> sesCode,
      Value<String?> agreementNo,
      Value<double?> amount,
      Value<double?> paidAmount,
      Value<String?> payType,
      Value<String?> chequeNo,
      Value<String?> chequeDate,
      Value<String?> bank,
      Value<String?> branch,
      Value<String?> accountNo,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<String?> status,
    });
typedef $$ReceiptHistoryTableUpdateCompanionBuilder =
    ReceiptHistoryCompanion Function({
      Value<int> indexNo,
      Value<String?> receiptNo,
      Value<String?> date,
      Value<String?> time,
      Value<int?> sesCode,
      Value<String?> agreementNo,
      Value<double?> amount,
      Value<double?> paidAmount,
      Value<String?> payType,
      Value<String?> chequeNo,
      Value<String?> chequeDate,
      Value<String?> bank,
      Value<String?> branch,
      Value<String?> accountNo,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<String?> status,
    });

class $$ReceiptHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $ReceiptHistoryTable> {
  $$ReceiptHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sesCode => $composableBuilder(
    column: $table.sesCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agreementNo => $composableBuilder(
    column: $table.agreementNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payType => $composableBuilder(
    column: $table.payType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chequeNo => $composableBuilder(
    column: $table.chequeNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chequeDate => $composableBuilder(
    column: $table.chequeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountNo => $composableBuilder(
    column: $table.accountNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReceiptHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $ReceiptHistoryTable> {
  $$ReceiptHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sesCode => $composableBuilder(
    column: $table.sesCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agreementNo => $composableBuilder(
    column: $table.agreementNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payType => $composableBuilder(
    column: $table.payType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chequeNo => $composableBuilder(
    column: $table.chequeNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chequeDate => $composableBuilder(
    column: $table.chequeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountNo => $composableBuilder(
    column: $table.accountNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReceiptHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReceiptHistoryTable> {
  $$ReceiptHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get receiptNo =>
      $composableBuilder(column: $table.receiptNo, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<int> get sesCode =>
      $composableBuilder(column: $table.sesCode, builder: (column) => column);

  GeneratedColumn<String> get agreementNo => $composableBuilder(
    column: $table.agreementNo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payType =>
      $composableBuilder(column: $table.payType, builder: (column) => column);

  GeneratedColumn<String> get chequeNo =>
      $composableBuilder(column: $table.chequeNo, builder: (column) => column);

  GeneratedColumn<String> get chequeDate => $composableBuilder(
    column: $table.chequeDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bank =>
      $composableBuilder(column: $table.bank, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get accountNo =>
      $composableBuilder(column: $table.accountNo, builder: (column) => column);

  GeneratedColumn<String> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<String> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$ReceiptHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReceiptHistoryTable,
          ReceiptHistoryData,
          $$ReceiptHistoryTableFilterComposer,
          $$ReceiptHistoryTableOrderingComposer,
          $$ReceiptHistoryTableAnnotationComposer,
          $$ReceiptHistoryTableCreateCompanionBuilder,
          $$ReceiptHistoryTableUpdateCompanionBuilder,
          (
            ReceiptHistoryData,
            BaseReferences<
              _$AppDatabase,
              $ReceiptHistoryTable,
              ReceiptHistoryData
            >,
          ),
          ReceiptHistoryData,
          PrefetchHooks Function()
        > {
  $$ReceiptHistoryTableTableManager(
    _$AppDatabase db,
    $ReceiptHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReceiptHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReceiptHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReceiptHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String?> receiptNo = const Value.absent(),
                Value<String?> date = const Value.absent(),
                Value<String?> time = const Value.absent(),
                Value<int?> sesCode = const Value.absent(),
                Value<String?> agreementNo = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<double?> paidAmount = const Value.absent(),
                Value<String?> payType = const Value.absent(),
                Value<String?> chequeNo = const Value.absent(),
                Value<String?> chequeDate = const Value.absent(),
                Value<String?> bank = const Value.absent(),
                Value<String?> branch = const Value.absent(),
                Value<String?> accountNo = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<String?> status = const Value.absent(),
              }) => ReceiptHistoryCompanion(
                indexNo: indexNo,
                receiptNo: receiptNo,
                date: date,
                time: time,
                sesCode: sesCode,
                agreementNo: agreementNo,
                amount: amount,
                paidAmount: paidAmount,
                payType: payType,
                chequeNo: chequeNo,
                chequeDate: chequeDate,
                bank: bank,
                branch: branch,
                accountNo: accountNo,
                latitude: latitude,
                longitude: longitude,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String?> receiptNo = const Value.absent(),
                Value<String?> date = const Value.absent(),
                Value<String?> time = const Value.absent(),
                Value<int?> sesCode = const Value.absent(),
                Value<String?> agreementNo = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<double?> paidAmount = const Value.absent(),
                Value<String?> payType = const Value.absent(),
                Value<String?> chequeNo = const Value.absent(),
                Value<String?> chequeDate = const Value.absent(),
                Value<String?> bank = const Value.absent(),
                Value<String?> branch = const Value.absent(),
                Value<String?> accountNo = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<String?> status = const Value.absent(),
              }) => ReceiptHistoryCompanion.insert(
                indexNo: indexNo,
                receiptNo: receiptNo,
                date: date,
                time: time,
                sesCode: sesCode,
                agreementNo: agreementNo,
                amount: amount,
                paidAmount: paidAmount,
                payType: payType,
                chequeNo: chequeNo,
                chequeDate: chequeDate,
                bank: bank,
                branch: branch,
                accountNo: accountNo,
                latitude: latitude,
                longitude: longitude,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReceiptHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReceiptHistoryTable,
      ReceiptHistoryData,
      $$ReceiptHistoryTableFilterComposer,
      $$ReceiptHistoryTableOrderingComposer,
      $$ReceiptHistoryTableAnnotationComposer,
      $$ReceiptHistoryTableCreateCompanionBuilder,
      $$ReceiptHistoryTableUpdateCompanionBuilder,
      (
        ReceiptHistoryData,
        BaseReferences<_$AppDatabase, $ReceiptHistoryTable, ReceiptHistoryData>,
      ),
      ReceiptHistoryData,
      PrefetchHooks Function()
    >;
typedef $$CustomerVisitTableTableCreateCompanionBuilder =
    CustomerVisitTableCompanion Function({
      Value<int> id,
      required String customerCode,
      required String customerName,
      required String visitDate,
      required String visitTime,
      Value<String?> reason,
      Value<String?> otherReason,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<bool> synced,
    });
typedef $$CustomerVisitTableTableUpdateCompanionBuilder =
    CustomerVisitTableCompanion Function({
      Value<int> id,
      Value<String> customerCode,
      Value<String> customerName,
      Value<String> visitDate,
      Value<String> visitTime,
      Value<String?> reason,
      Value<String?> otherReason,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<bool> synced,
    });

class $$CustomerVisitTableTableFilterComposer
    extends Composer<_$AppDatabase, $CustomerVisitTableTable> {
  $$CustomerVisitTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visitDate => $composableBuilder(
    column: $table.visitDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visitTime => $composableBuilder(
    column: $table.visitTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get otherReason => $composableBuilder(
    column: $table.otherReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomerVisitTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomerVisitTableTable> {
  $$CustomerVisitTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visitDate => $composableBuilder(
    column: $table.visitDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visitTime => $composableBuilder(
    column: $table.visitTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get otherReason => $composableBuilder(
    column: $table.otherReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomerVisitTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomerVisitTableTable> {
  $$CustomerVisitTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get visitDate =>
      $composableBuilder(column: $table.visitDate, builder: (column) => column);

  GeneratedColumn<String> get visitTime =>
      $composableBuilder(column: $table.visitTime, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get otherReason => $composableBuilder(
    column: $table.otherReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<String> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$CustomerVisitTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomerVisitTableTable,
          CustomerVisitTableData,
          $$CustomerVisitTableTableFilterComposer,
          $$CustomerVisitTableTableOrderingComposer,
          $$CustomerVisitTableTableAnnotationComposer,
          $$CustomerVisitTableTableCreateCompanionBuilder,
          $$CustomerVisitTableTableUpdateCompanionBuilder,
          (
            CustomerVisitTableData,
            BaseReferences<
              _$AppDatabase,
              $CustomerVisitTableTable,
              CustomerVisitTableData
            >,
          ),
          CustomerVisitTableData,
          PrefetchHooks Function()
        > {
  $$CustomerVisitTableTableTableManager(
    _$AppDatabase db,
    $CustomerVisitTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomerVisitTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomerVisitTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomerVisitTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> visitDate = const Value.absent(),
                Value<String> visitTime = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> otherReason = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => CustomerVisitTableCompanion(
                id: id,
                customerCode: customerCode,
                customerName: customerName,
                visitDate: visitDate,
                visitTime: visitTime,
                reason: reason,
                otherReason: otherReason,
                latitude: latitude,
                longitude: longitude,
                synced: synced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String customerCode,
                required String customerName,
                required String visitDate,
                required String visitTime,
                Value<String?> reason = const Value.absent(),
                Value<String?> otherReason = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => CustomerVisitTableCompanion.insert(
                id: id,
                customerCode: customerCode,
                customerName: customerName,
                visitDate: visitDate,
                visitTime: visitTime,
                reason: reason,
                otherReason: otherReason,
                latitude: latitude,
                longitude: longitude,
                synced: synced,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomerVisitTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomerVisitTableTable,
      CustomerVisitTableData,
      $$CustomerVisitTableTableFilterComposer,
      $$CustomerVisitTableTableOrderingComposer,
      $$CustomerVisitTableTableAnnotationComposer,
      $$CustomerVisitTableTableCreateCompanionBuilder,
      $$CustomerVisitTableTableUpdateCompanionBuilder,
      (
        CustomerVisitTableData,
        BaseReferences<
          _$AppDatabase,
          $CustomerVisitTableTable,
          CustomerVisitTableData
        >,
      ),
      CustomerVisitTableData,
      PrefetchHooks Function()
    >;
typedef $$LocationDataTableTableCreateCompanionBuilder =
    LocationDataTableCompanion Function({
      Value<int> id,
      required double latitude,
      required double longitude,
      required double accuracy,
      required String timestamp,
      Value<String?> branch,
      Value<String?> cluster,
      Value<String?> route,
      Value<String?> username,
      Value<String?> userId,
      Value<bool> synced,
    });
typedef $$LocationDataTableTableUpdateCompanionBuilder =
    LocationDataTableCompanion Function({
      Value<int> id,
      Value<double> latitude,
      Value<double> longitude,
      Value<double> accuracy,
      Value<String> timestamp,
      Value<String?> branch,
      Value<String?> cluster,
      Value<String?> route,
      Value<String?> username,
      Value<String?> userId,
      Value<bool> synced,
    });

class $$LocationDataTableTableFilterComposer
    extends Composer<_$AppDatabase, $LocationDataTableTable> {
  $$LocationDataTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cluster => $composableBuilder(
    column: $table.cluster,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocationDataTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LocationDataTableTable> {
  $$LocationDataTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cluster => $composableBuilder(
    column: $table.cluster,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocationDataTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocationDataTableTable> {
  $$LocationDataTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<String> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get cluster =>
      $composableBuilder(column: $table.cluster, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$LocationDataTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocationDataTableTable,
          LocationDataTableData,
          $$LocationDataTableTableFilterComposer,
          $$LocationDataTableTableOrderingComposer,
          $$LocationDataTableTableAnnotationComposer,
          $$LocationDataTableTableCreateCompanionBuilder,
          $$LocationDataTableTableUpdateCompanionBuilder,
          (
            LocationDataTableData,
            BaseReferences<
              _$AppDatabase,
              $LocationDataTableTable,
              LocationDataTableData
            >,
          ),
          LocationDataTableData,
          PrefetchHooks Function()
        > {
  $$LocationDataTableTableTableManager(
    _$AppDatabase db,
    $LocationDataTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocationDataTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocationDataTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocationDataTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<double> accuracy = const Value.absent(),
                Value<String> timestamp = const Value.absent(),
                Value<String?> branch = const Value.absent(),
                Value<String?> cluster = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => LocationDataTableCompanion(
                id: id,
                latitude: latitude,
                longitude: longitude,
                accuracy: accuracy,
                timestamp: timestamp,
                branch: branch,
                cluster: cluster,
                route: route,
                username: username,
                userId: userId,
                synced: synced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required double latitude,
                required double longitude,
                required double accuracy,
                required String timestamp,
                Value<String?> branch = const Value.absent(),
                Value<String?> cluster = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => LocationDataTableCompanion.insert(
                id: id,
                latitude: latitude,
                longitude: longitude,
                accuracy: accuracy,
                timestamp: timestamp,
                branch: branch,
                cluster: cluster,
                route: route,
                username: username,
                userId: userId,
                synced: synced,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocationDataTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocationDataTableTable,
      LocationDataTableData,
      $$LocationDataTableTableFilterComposer,
      $$LocationDataTableTableOrderingComposer,
      $$LocationDataTableTableAnnotationComposer,
      $$LocationDataTableTableCreateCompanionBuilder,
      $$LocationDataTableTableUpdateCompanionBuilder,
      (
        LocationDataTableData,
        BaseReferences<
          _$AppDatabase,
          $LocationDataTableTable,
          LocationDataTableData
        >,
      ),
      LocationDataTableData,
      PrefetchHooks Function()
    >;
typedef $$TReturnSumTableCreateCompanionBuilder =
    TReturnSumCompanion Function({
      Value<int> indexNo,
      required String returnNo,
      required String returnDate,
      required double totAmount,
      required String customerCode,
      Value<String> status,
      Value<bool> isUpload,
      required String operator,
      Value<String?> cl,
      Value<String?> bc,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<String?> storeCode,
    });
typedef $$TReturnSumTableUpdateCompanionBuilder =
    TReturnSumCompanion Function({
      Value<int> indexNo,
      Value<String> returnNo,
      Value<String> returnDate,
      Value<double> totAmount,
      Value<String> customerCode,
      Value<String> status,
      Value<bool> isUpload,
      Value<String> operator,
      Value<String?> cl,
      Value<String?> bc,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<String?> storeCode,
    });

class $$TReturnSumTableFilterComposer
    extends Composer<_$AppDatabase, $TReturnSumTable> {
  $$TReturnSumTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnNo => $composableBuilder(
    column: $table.returnNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnDate => $composableBuilder(
    column: $table.returnDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totAmount => $composableBuilder(
    column: $table.totAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operator => $composableBuilder(
    column: $table.operator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cl => $composableBuilder(
    column: $table.cl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bc => $composableBuilder(
    column: $table.bc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TReturnSumTableOrderingComposer
    extends Composer<_$AppDatabase, $TReturnSumTable> {
  $$TReturnSumTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnNo => $composableBuilder(
    column: $table.returnNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnDate => $composableBuilder(
    column: $table.returnDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totAmount => $composableBuilder(
    column: $table.totAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operator => $composableBuilder(
    column: $table.operator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cl => $composableBuilder(
    column: $table.cl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bc => $composableBuilder(
    column: $table.bc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TReturnSumTableAnnotationComposer
    extends Composer<_$AppDatabase, $TReturnSumTable> {
  $$TReturnSumTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get returnNo =>
      $composableBuilder(column: $table.returnNo, builder: (column) => column);

  GeneratedColumn<String> get returnDate => $composableBuilder(
    column: $table.returnDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totAmount =>
      $composableBuilder(column: $table.totAmount, builder: (column) => column);

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isUpload =>
      $composableBuilder(column: $table.isUpload, builder: (column) => column);

  GeneratedColumn<String> get operator =>
      $composableBuilder(column: $table.operator, builder: (column) => column);

  GeneratedColumn<String> get cl =>
      $composableBuilder(column: $table.cl, builder: (column) => column);

  GeneratedColumn<String> get bc =>
      $composableBuilder(column: $table.bc, builder: (column) => column);

  GeneratedColumn<String> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<String> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get storeCode =>
      $composableBuilder(column: $table.storeCode, builder: (column) => column);
}

class $$TReturnSumTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TReturnSumTable,
          TReturnSumData,
          $$TReturnSumTableFilterComposer,
          $$TReturnSumTableOrderingComposer,
          $$TReturnSumTableAnnotationComposer,
          $$TReturnSumTableCreateCompanionBuilder,
          $$TReturnSumTableUpdateCompanionBuilder,
          (
            TReturnSumData,
            BaseReferences<_$AppDatabase, $TReturnSumTable, TReturnSumData>,
          ),
          TReturnSumData,
          PrefetchHooks Function()
        > {
  $$TReturnSumTableTableManager(_$AppDatabase db, $TReturnSumTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TReturnSumTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TReturnSumTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TReturnSumTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> returnNo = const Value.absent(),
                Value<String> returnDate = const Value.absent(),
                Value<double> totAmount = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<String> operator = const Value.absent(),
                Value<String?> cl = const Value.absent(),
                Value<String?> bc = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<String?> storeCode = const Value.absent(),
              }) => TReturnSumCompanion(
                indexNo: indexNo,
                returnNo: returnNo,
                returnDate: returnDate,
                totAmount: totAmount,
                customerCode: customerCode,
                status: status,
                isUpload: isUpload,
                operator: operator,
                cl: cl,
                bc: bc,
                latitude: latitude,
                longitude: longitude,
                storeCode: storeCode,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String returnNo,
                required String returnDate,
                required double totAmount,
                required String customerCode,
                Value<String> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                required String operator,
                Value<String?> cl = const Value.absent(),
                Value<String?> bc = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<String?> storeCode = const Value.absent(),
              }) => TReturnSumCompanion.insert(
                indexNo: indexNo,
                returnNo: returnNo,
                returnDate: returnDate,
                totAmount: totAmount,
                customerCode: customerCode,
                status: status,
                isUpload: isUpload,
                operator: operator,
                cl: cl,
                bc: bc,
                latitude: latitude,
                longitude: longitude,
                storeCode: storeCode,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TReturnSumTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TReturnSumTable,
      TReturnSumData,
      $$TReturnSumTableFilterComposer,
      $$TReturnSumTableOrderingComposer,
      $$TReturnSumTableAnnotationComposer,
      $$TReturnSumTableCreateCompanionBuilder,
      $$TReturnSumTableUpdateCompanionBuilder,
      (
        TReturnSumData,
        BaseReferences<_$AppDatabase, $TReturnSumTable, TReturnSumData>,
      ),
      TReturnSumData,
      PrefetchHooks Function()
    >;
typedef $$TReturnDetailTableCreateCompanionBuilder =
    TReturnDetailCompanion Function({
      Value<int> indexNo,
      required String returnNo,
      required String itemCode,
      Value<String?> storeCode,
      Value<String?> description,
      Value<double?> salesPrice,
      Value<double?> qty,
      Value<String?> status,
      Value<bool> isUpload,
      Value<String?> returnReason,
    });
typedef $$TReturnDetailTableUpdateCompanionBuilder =
    TReturnDetailCompanion Function({
      Value<int> indexNo,
      Value<String> returnNo,
      Value<String> itemCode,
      Value<String?> storeCode,
      Value<String?> description,
      Value<double?> salesPrice,
      Value<double?> qty,
      Value<String?> status,
      Value<bool> isUpload,
      Value<String?> returnReason,
    });

class $$TReturnDetailTableFilterComposer
    extends Composer<_$AppDatabase, $TReturnDetailTable> {
  $$TReturnDetailTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnNo => $composableBuilder(
    column: $table.returnNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TReturnDetailTableOrderingComposer
    extends Composer<_$AppDatabase, $TReturnDetailTable> {
  $$TReturnDetailTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get indexNo => $composableBuilder(
    column: $table.indexNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnNo => $composableBuilder(
    column: $table.returnNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeCode => $composableBuilder(
    column: $table.storeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpload => $composableBuilder(
    column: $table.isUpload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TReturnDetailTableAnnotationComposer
    extends Composer<_$AppDatabase, $TReturnDetailTable> {
  $$TReturnDetailTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get indexNo =>
      $composableBuilder(column: $table.indexNo, builder: (column) => column);

  GeneratedColumn<String> get returnNo =>
      $composableBuilder(column: $table.returnNo, builder: (column) => column);

  GeneratedColumn<String> get itemCode =>
      $composableBuilder(column: $table.itemCode, builder: (column) => column);

  GeneratedColumn<String> get storeCode =>
      $composableBuilder(column: $table.storeCode, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get salesPrice => $composableBuilder(
    column: $table.salesPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isUpload =>
      $composableBuilder(column: $table.isUpload, builder: (column) => column);

  GeneratedColumn<String> get returnReason => $composableBuilder(
    column: $table.returnReason,
    builder: (column) => column,
  );
}

class $$TReturnDetailTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TReturnDetailTable,
          TReturnDetailData,
          $$TReturnDetailTableFilterComposer,
          $$TReturnDetailTableOrderingComposer,
          $$TReturnDetailTableAnnotationComposer,
          $$TReturnDetailTableCreateCompanionBuilder,
          $$TReturnDetailTableUpdateCompanionBuilder,
          (
            TReturnDetailData,
            BaseReferences<
              _$AppDatabase,
              $TReturnDetailTable,
              TReturnDetailData
            >,
          ),
          TReturnDetailData,
          PrefetchHooks Function()
        > {
  $$TReturnDetailTableTableManager(_$AppDatabase db, $TReturnDetailTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TReturnDetailTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TReturnDetailTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TReturnDetailTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                Value<String> returnNo = const Value.absent(),
                Value<String> itemCode = const Value.absent(),
                Value<String?> storeCode = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<double?> salesPrice = const Value.absent(),
                Value<double?> qty = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<String?> returnReason = const Value.absent(),
              }) => TReturnDetailCompanion(
                indexNo: indexNo,
                returnNo: returnNo,
                itemCode: itemCode,
                storeCode: storeCode,
                description: description,
                salesPrice: salesPrice,
                qty: qty,
                status: status,
                isUpload: isUpload,
                returnReason: returnReason,
              ),
          createCompanionCallback:
              ({
                Value<int> indexNo = const Value.absent(),
                required String returnNo,
                required String itemCode,
                Value<String?> storeCode = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<double?> salesPrice = const Value.absent(),
                Value<double?> qty = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> isUpload = const Value.absent(),
                Value<String?> returnReason = const Value.absent(),
              }) => TReturnDetailCompanion.insert(
                indexNo: indexNo,
                returnNo: returnNo,
                itemCode: itemCode,
                storeCode: storeCode,
                description: description,
                salesPrice: salesPrice,
                qty: qty,
                status: status,
                isUpload: isUpload,
                returnReason: returnReason,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TReturnDetailTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TReturnDetailTable,
      TReturnDetailData,
      $$TReturnDetailTableFilterComposer,
      $$TReturnDetailTableOrderingComposer,
      $$TReturnDetailTableAnnotationComposer,
      $$TReturnDetailTableCreateCompanionBuilder,
      $$TReturnDetailTableUpdateCompanionBuilder,
      (
        TReturnDetailData,
        BaseReferences<_$AppDatabase, $TReturnDetailTable, TReturnDetailData>,
      ),
      TReturnDetailData,
      PrefetchHooks Function()
    >;
typedef $$CompanyTableCreateCompanionBuilder =
    CompanyCompanion Function({
      Value<int> id,
      required String code,
      required String name,
    });
typedef $$CompanyTableUpdateCompanionBuilder =
    CompanyCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> name,
    });

class $$CompanyTableFilterComposer
    extends Composer<_$AppDatabase, $CompanyTable> {
  $$CompanyTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompanyTableOrderingComposer
    extends Composer<_$AppDatabase, $CompanyTable> {
  $$CompanyTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompanyTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompanyTable> {
  $$CompanyTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$CompanyTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompanyTable,
          CompanyData,
          $$CompanyTableFilterComposer,
          $$CompanyTableOrderingComposer,
          $$CompanyTableAnnotationComposer,
          $$CompanyTableCreateCompanionBuilder,
          $$CompanyTableUpdateCompanionBuilder,
          (
            CompanyData,
            BaseReferences<_$AppDatabase, $CompanyTable, CompanyData>,
          ),
          CompanyData,
          PrefetchHooks Function()
        > {
  $$CompanyTableTableManager(_$AppDatabase db, $CompanyTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompanyTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompanyTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompanyTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => CompanyCompanion(id: id, code: code, name: name),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
              }) => CompanyCompanion.insert(id: id, code: code, name: name),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompanyTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompanyTable,
      CompanyData,
      $$CompanyTableFilterComposer,
      $$CompanyTableOrderingComposer,
      $$CompanyTableAnnotationComposer,
      $$CompanyTableCreateCompanionBuilder,
      $$CompanyTableUpdateCompanionBuilder,
      (CompanyData, BaseReferences<_$AppDatabase, $CompanyTable, CompanyData>),
      CompanyData,
      PrefetchHooks Function()
    >;
typedef $$ReturnReasonTableTableCreateCompanionBuilder =
    ReturnReasonTableCompanion Function({
      Value<int> id,
      required String code,
      required String description,
    });
typedef $$ReturnReasonTableTableUpdateCompanionBuilder =
    ReturnReasonTableCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> description,
    });

class $$ReturnReasonTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReturnReasonTableTable> {
  $$ReturnReasonTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReturnReasonTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReturnReasonTableTable> {
  $$ReturnReasonTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReturnReasonTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReturnReasonTableTable> {
  $$ReturnReasonTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$ReturnReasonTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReturnReasonTableTable,
          ReturnReasonTableData,
          $$ReturnReasonTableTableFilterComposer,
          $$ReturnReasonTableTableOrderingComposer,
          $$ReturnReasonTableTableAnnotationComposer,
          $$ReturnReasonTableTableCreateCompanionBuilder,
          $$ReturnReasonTableTableUpdateCompanionBuilder,
          (
            ReturnReasonTableData,
            BaseReferences<
              _$AppDatabase,
              $ReturnReasonTableTable,
              ReturnReasonTableData
            >,
          ),
          ReturnReasonTableData,
          PrefetchHooks Function()
        > {
  $$ReturnReasonTableTableTableManager(
    _$AppDatabase db,
    $ReturnReasonTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReturnReasonTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReturnReasonTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReturnReasonTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> description = const Value.absent(),
              }) => ReturnReasonTableCompanion(
                id: id,
                code: code,
                description: description,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String description,
              }) => ReturnReasonTableCompanion.insert(
                id: id,
                code: code,
                description: description,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReturnReasonTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReturnReasonTableTable,
      ReturnReasonTableData,
      $$ReturnReasonTableTableFilterComposer,
      $$ReturnReasonTableTableOrderingComposer,
      $$ReturnReasonTableTableAnnotationComposer,
      $$ReturnReasonTableTableCreateCompanionBuilder,
      $$ReturnReasonTableTableUpdateCompanionBuilder,
      (
        ReturnReasonTableData,
        BaseReferences<
          _$AppDatabase,
          $ReturnReasonTableTable,
          ReturnReasonTableData
        >,
      ),
      ReturnReasonTableData,
      PrefetchHooks Function()
    >;
typedef $$MainCategoryTableTableCreateCompanionBuilder =
    MainCategoryTableCompanion Function({
      Value<int> id,
      required String code,
      required String description,
      Value<int?> departmentId,
    });
typedef $$MainCategoryTableTableUpdateCompanionBuilder =
    MainCategoryTableCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> description,
      Value<int?> departmentId,
    });

class $$MainCategoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $MainCategoryTableTable> {
  $$MainCategoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MainCategoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MainCategoryTableTable> {
  $$MainCategoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MainCategoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MainCategoryTableTable> {
  $$MainCategoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => column,
  );
}

class $$MainCategoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MainCategoryTableTable,
          MainCategoryTableData,
          $$MainCategoryTableTableFilterComposer,
          $$MainCategoryTableTableOrderingComposer,
          $$MainCategoryTableTableAnnotationComposer,
          $$MainCategoryTableTableCreateCompanionBuilder,
          $$MainCategoryTableTableUpdateCompanionBuilder,
          (
            MainCategoryTableData,
            BaseReferences<
              _$AppDatabase,
              $MainCategoryTableTable,
              MainCategoryTableData
            >,
          ),
          MainCategoryTableData,
          PrefetchHooks Function()
        > {
  $$MainCategoryTableTableTableManager(
    _$AppDatabase db,
    $MainCategoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MainCategoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MainCategoryTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MainCategoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int?> departmentId = const Value.absent(),
              }) => MainCategoryTableCompanion(
                id: id,
                code: code,
                description: description,
                departmentId: departmentId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String description,
                Value<int?> departmentId = const Value.absent(),
              }) => MainCategoryTableCompanion.insert(
                id: id,
                code: code,
                description: description,
                departmentId: departmentId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MainCategoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MainCategoryTableTable,
      MainCategoryTableData,
      $$MainCategoryTableTableFilterComposer,
      $$MainCategoryTableTableOrderingComposer,
      $$MainCategoryTableTableAnnotationComposer,
      $$MainCategoryTableTableCreateCompanionBuilder,
      $$MainCategoryTableTableUpdateCompanionBuilder,
      (
        MainCategoryTableData,
        BaseReferences<
          _$AppDatabase,
          $MainCategoryTableTable,
          MainCategoryTableData
        >,
      ),
      MainCategoryTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CustomerTableTableManager get customer =>
      $$CustomerTableTableManager(_db, _db.customer);
  $$ItemTableTableTableManager get itemTable =>
      $$ItemTableTableTableManager(_db, _db.itemTable);
  $$RootTableTableTableManager get rootTable =>
      $$RootTableTableTableManager(_db, _db.rootTable);
  $$StoreTableTableManager get store =>
      $$StoreTableTableManager(_db, _db.store);
  $$OperatorTableTableManager get operator =>
      $$OperatorTableTableManager(_db, _db.operator);
  $$UserProfileTableTableManager get userProfile =>
      $$UserProfileTableTableManager(_db, _db.userProfile);
  $$ItemMovementTableTableManager get itemMovement =>
      $$ItemMovementTableTableManager(_db, _db.itemMovement);
  $$ItemFreeTableTableManager get itemFree =>
      $$ItemFreeTableTableManager(_db, _db.itemFree);
  $$TSLSumTableTableManager get tSLSum =>
      $$TSLSumTableTableManager(_db, _db.tSLSum);
  $$TSLSumTempTableTableManager get tSLSumTemp =>
      $$TSLSumTempTableTableManager(_db, _db.tSLSumTemp);
  $$TSLSalesDetailTableTableManager get tSLSalesDetail =>
      $$TSLSalesDetailTableTableManager(_db, _db.tSLSalesDetail);
  $$TSLSalesDetailTempTableTableManager get tSLSalesDetailTemp =>
      $$TSLSalesDetailTempTableTableManager(_db, _db.tSLSalesDetailTemp);
  $$BankDetailsTableTableManager get bankDetails =>
      $$BankDetailsTableTableManager(_db, _db.bankDetails);
  $$UserLoginTableTableManager get userLogin =>
      $$UserLoginTableTableManager(_db, _db.userLogin);
  $$ChequeDetailsTableTableManager get chequeDetails =>
      $$ChequeDetailsTableTableManager(_db, _db.chequeDetails);
  $$ArrearsListTableTableManager get arrearsList =>
      $$ArrearsListTableTableManager(_db, _db.arrearsList);
  $$ArrearsListItemTableTableManager get arrearsListItem =>
      $$ArrearsListItemTableTableManager(_db, _db.arrearsListItem);
  $$ReceiptTableTableManager get receipt =>
      $$ReceiptTableTableManager(_db, _db.receipt);
  $$ReceiptHistoryTableTableManager get receiptHistory =>
      $$ReceiptHistoryTableTableManager(_db, _db.receiptHistory);
  $$CustomerVisitTableTableTableManager get customerVisitTable =>
      $$CustomerVisitTableTableTableManager(_db, _db.customerVisitTable);
  $$LocationDataTableTableTableManager get locationDataTable =>
      $$LocationDataTableTableTableManager(_db, _db.locationDataTable);
  $$TReturnSumTableTableManager get tReturnSum =>
      $$TReturnSumTableTableManager(_db, _db.tReturnSum);
  $$TReturnDetailTableTableManager get tReturnDetail =>
      $$TReturnDetailTableTableManager(_db, _db.tReturnDetail);
  $$CompanyTableTableManager get company =>
      $$CompanyTableTableManager(_db, _db.company);
  $$ReturnReasonTableTableTableManager get returnReasonTable =>
      $$ReturnReasonTableTableTableManager(_db, _db.returnReasonTable);
  $$MainCategoryTableTableTableManager get mainCategoryTable =>
      $$MainCategoryTableTableTableManager(_db, _db.mainCategoryTable);
}
