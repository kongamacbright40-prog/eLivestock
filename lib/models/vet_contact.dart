enum VetRole { vet, clinic, extensionOfficer, agrovet }

class VetContact {
  const VetContact({
    required this.name,
    required this.role,
    required this.description,
    required this.phone,
    required this.area,
  });

  final String name;
  final VetRole role;
  final String description;
  final String phone;
  final String area;
}
