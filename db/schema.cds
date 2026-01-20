namespace contractManagement;
using { cuid, Currency } from '@sap/cds/common';

entity Suppliers : cuid {
  companyName: String(100);
  contactPerson: String(100);
  email: String(100);
  phone: String(20);
  address: String(200);
  status: String(20);
  registrationDate: Date;
}

entity PurchaseContracts : cuid {
  contractNumber: String(50);
  title: String(200);
  description: String(500);
  startDate: Date;
  endDate: Date;
  totalContractValue: Decimal(15,2);
  Currency: Currency;
  status: String(20);
  termsAndConditions: String(1000);
  supplier: Association to Suppliers;
}

entity ContractBudgets : cuid {
  budgetCategory: String(100);
  targetAmount: Decimal(15,2);
  Currency: Currency;
  spentAmount: Decimal(15,2);
  remainingAmount: Decimal(15,2) = (targetAmount - spentAmount) stored;
  variancePercentage: Decimal(5,2) = (CASE WHEN targetAmount > 0 THEN ((spentAmount - targetAmount) / targetAmount) * 100 ELSE 0 END) stored;
  lastUpdated: DateTime;
  contract: Association to PurchaseContracts;
}

