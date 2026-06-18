enum DoctorStatus { pending, approved, rejected }

class DoctorRegistration {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String specialty;
  final String hospital;
  final String licenseNumber;
  final String experience;
  final DateTime registeredAt;
  DoctorStatus status;
  final String avatarInitials;

  DoctorRegistration({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.specialty,
    required this.hospital,
    required this.licenseNumber,
    required this.experience,
    required this.registeredAt,
    this.status = DoctorStatus.pending,
    required this.avatarInitials,
  });
}

// Dummy data
List<DoctorRegistration> mockDoctors = [
  DoctorRegistration(
    id: '1',
    name: 'د. أحمد محمد علي',
    email: 'ahmed.ali@email.com',
    phone: '01012345678',
    specialty: 'طب القلب والأوعية الدموية',
    hospital: 'مستشفى القاهرة الدولي',
    licenseNumber: 'MED-2024-001',
    experience: '12 سنة',
    registeredAt: DateTime.now().subtract(const Duration(hours: 2)),
    status: DoctorStatus.pending,
    avatarInitials: 'أم',
  ),
  DoctorRegistration(
    id: '2',
    name: 'د. سارة يوسف إبراهيم',
    email: 'sara.youssef@email.com',
    phone: '01098765432',
    specialty: 'طب الأطفال',
    hospital: 'مستشفى مصر الجديدة',
    licenseNumber: 'MED-2024-002',
    experience: '8 سنين',
    registeredAt: DateTime.now().subtract(const Duration(hours: 5)),
    status: DoctorStatus.pending,
    avatarInitials: 'سي',
  ),
  DoctorRegistration(
    id: '3',
    name: 'د. خالد عبد الرحمن',
    email: 'khaled.rahman@email.com',
    phone: '01156789012',
    specialty: 'جراحة عامة',
    hospital: 'مستشفى المعادي العسكري',
    licenseNumber: 'MED-2024-003',
    experience: '15 سنة',
    registeredAt: DateTime.now().subtract(const Duration(days: 1)),
    status: DoctorStatus.approved,
    avatarInitials: 'خع',
  ),
  DoctorRegistration(
    id: '4',
    name: 'د. منى حسن فاروق',
    email: 'mona.hassan@email.com',
    phone: '01234567890',
    specialty: 'أمراض جلدية',
    hospital: 'مركز الجلدية التخصصي',
    licenseNumber: 'MED-2024-004',
    experience: '6 سنين',
    registeredAt: DateTime.now().subtract(const Duration(days: 2)),
    status: DoctorStatus.rejected,
    avatarInitials: 'مح',
  ),
  DoctorRegistration(
    id: '5',
    name: 'د. عمر صلاح الدين',
    email: 'omar.salah@email.com',
    phone: '01512345678',
    specialty: 'طب العيون',
    hospital: 'مركز النور للعيون',
    licenseNumber: 'MED-2024-005',
    experience: '10 سنين',
    registeredAt: DateTime.now().subtract(const Duration(minutes: 30)),
    status: DoctorStatus.pending,
    avatarInitials: 'عص',
  ),
];
