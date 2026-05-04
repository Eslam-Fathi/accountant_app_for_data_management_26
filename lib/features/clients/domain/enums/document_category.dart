enum DocumentCategory {
  personalId,
  taxId,
  authorizationDoc,
  commercialRegister,
  financerDataDoc,
  vatCertificate,
  commercialGuildMembership,
  licenses,
  foundationCertificates,
  leaseContracts,
  ownership,
  titleDeed,
  additionalDocs;

  String get dbValue => switch (this) {
    personalId               => 'personal_id',
    taxId                    => 'tax_id',
    authorizationDoc         => 'authorization_doc',
    commercialRegister       => 'commercial_register',
    financerDataDoc          => 'financer_data_doc',
    vatCertificate           => 'vat_certificate',
    commercialGuildMembership => 'commercial_guild_membership',
    licenses                 => 'licenses',
    foundationCertificates   => 'foundation_certificates',
    leaseContracts           => 'lease_contracts',
    ownership                => 'ownership',
    titleDeed                => 'title_deed',
    additionalDocs           => 'additional_docs',
  };

  String get displayLabel => switch (this) {
    personalId               => 'Personal ID',
    taxId                    => 'Tax ID Document',
    authorizationDoc         => 'Authorization Document',
    commercialRegister       => 'Commercial Register',
    financerDataDoc          => 'Financial Data Document',
    vatCertificate           => 'VAT Certificate',
    commercialGuildMembership => 'Commercial Guild Membership',
    licenses                 => 'Licenses',
    foundationCertificates   => 'Foundation Certificates',
    leaseContracts           => 'Lease Contracts',
    ownership                => 'Ownership Documents',
    titleDeed                => 'Title Deed',
    additionalDocs           => 'Additional Documents',
  };

  static DocumentCategory fromDbValue(String value) {
    return DocumentCategory.values.firstWhere((e) => e.dbValue == value);
  }
}
