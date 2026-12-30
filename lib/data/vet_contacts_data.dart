import '../models/vet_contact.dart';

const List<VetContact> vetContacts = [
  VetContact(
    name: 'Dr Bright',
    role: VetRole.vet,
    description: 'Treats poultry and cattle. Open Monday to Saturday.',
    phone: '+237654028402',
    area: 'Yaounde',
  ),
  VetContact(
    name: 'Messasi Livestock clinic',
    role: VetRole.clinic,
    description: 'treats all animals. Emergency surgery available.',
    phone: '+237678308750',
    area: 'Bafoussam',
  ),
  VetContact(
    name: 'Regional Delegation of MINLIV',
    role: VetRole.extensionOfficer,
    description: 'Goverment advice for cattle, goats and pigs.',
    phone: '+237693614596',
    area: 'Mfou',
  ),
];
