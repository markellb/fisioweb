// Mock data
import 'package:fisioapp/models/appointment.dart';
import 'package:fisioapp/models/pacient.dart';
import 'package:fisioapp/models/payment_method_data.dart';
import 'package:fisioapp/models/question_option.dart';
import 'package:fisioapp/models/question_page.dart';
import 'package:fisioapp/models/therapist.dart';
import 'dart:math';

final List<String> categories = [
  'Espalda',
  'Cuello',
  'Deportiva',
  'Neurológica',
  'Pediátrica',
  'Respiratoria',
  'Geriátrica',
  'Ortopédica',
  'Obstétrica',
  'Manual',
];

final Pacient pacient = Pacient(
  name: 'Juan Pérez',
  phone: '666666666',
  email: 'juan.perez@gmail.com',
  address: 'Calle Fisioterapia 123, Madrid',
  image: 'assets/images/therapists/patient.jpg',
  birthDate: '1990-01-01',
  gender: 'Masculino',
  height: 180,
  weight: 70,
  id: '1',
  city: 'Madrid',
  state: 'Madrid',
  zip: '28001',
  country: 'España',
  paymentMethods: _generateMockPaymentMethods('cus_1', 'Juan Pérez'),
);

List<String> _getRandomSpecialties() {
  final random = Random();
  final numSpecialties = random.nextInt(3) + 1; // 1 to 3 specialties
  final specialties = List<String>.from(categories);
  specialties.shuffle(random);
  return specialties.take(numSpecialties).toList();
}

String _generateAbout(String specialty) {
  final random = Random();
  final years = random.nextInt(15) + 5; // 5-20 años de experiencia
  final patients = random.nextInt(1000) + 500; // 500-1500 pacientes
  return 'Especialista en fisioterapia $specialty con más de $years años de experiencia. '
      'He tratado a más de $patients pacientes con excelentes resultados. '
      'Mi enfoque combina técnicas manuales tradicionales con los últimos avances en rehabilitación funcional, '
      'adaptando cada tratamiento a las necesidades específicas del paciente.';
}

// First, create the therapists without appointments
List<Therapist> _createTherapists() {
  return [
    Therapist(
      id: '1',
      name: 'Dra. Ana López',
      studies: 'Grado en Fisioterapia, Universidad Complutense de Madrid',
      phone: '666111222',
      email: 'ana.lopez@fisioapp.com',
      address: 'Calle Salud 123',
      city: 'Madrid',
      state: 'Madrid',
      zip: '28001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist1.jpg',
      rating: 4.8,
      reviews: ['Excelente profesional', 'Muy atenta y profesional', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 45.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('deportiva'),
      appointments: [], // Initialize with empty list
    ),
    Therapist(
      id: '2',
      name: 'Dr. Carlos Ruiz',
      studies: 'Grado en Fisioterapia, Universidad de Barcelona',
      phone: '666222333',
      email: 'carlos.ruiz@fisioapp.com',
      address: 'Av. Reposo 456',
      city: 'Barcelona',
      state: 'Barcelona',
      zip: '08001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist2.jpg',
      rating: 4.9,
      reviews: ['Muy profesional', 'Excelente diagnóstico', 'Tratamiento efectivo'],
      specialties: _getRandomSpecialties(),
      price: 50.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('neurológica'),
      appointments: [],
    ),
    Therapist(
      id: '3',
      name: 'Dra. María González',
      studies: 'Grado en Fisioterapia, Universidad de Valencia',
      phone: '666333444',
      email: 'maria.gonzalez@fisioapp.com',
      address: 'Calle Deportes 789',
      city: 'Valencia',
      state: 'Valencia',
      zip: '46001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist3.jpg',
      rating: 4.7,
      reviews: ['Gran profesional', 'Muy dedicada', 'Excelente trato'],
      specialties: _getRandomSpecialties(),
      price: 48.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('pediátrica'),
      appointments: [],
    ),
    Therapist(
      id: '4',
      name: 'Dr. Javier Martínez',
      studies: 'Grado en Fisioterapia, Universidad de Sevilla',
      phone: '666444555',
      email: 'javier.martinez@fisioapp.com',
      address: 'Av. Neurólogos 234',
      city: 'Sevilla',
      state: 'Sevilla',
      zip: '41001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist4.jpg',
      rating: 4.9,
      reviews: ['Excelente profesional', 'Muy detallista', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 55.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('respiratoria'),
      appointments: [],
    ),
    Therapist(
      id: '5',
      name: 'Dra. Laura Sánchez',
      studies: 'Grado en Fisioterapia, Universidad de Málaga',
      phone: '666555666',
      email: 'laura.sanchez@fisioapp.com',
      address: 'Calle Niños 567',
      city: 'Málaga',
      state: 'Málaga',
      zip: '29001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist5.jpg',
      rating: 4.8,
      reviews: ['Muy profesional', 'Excelente con niños', 'Gran paciencia'],
      specialties: _getRandomSpecialties(),
      price: 47.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('geriátrica'),
      appointments: [],
    ),
    Therapist(
      id: '6',
      name: 'Dr. Roberto Díaz',
      studies: 'Grado en Fisioterapia, Universidad del País Vasco',
      phone: '666666777',
      email: 'roberto.diaz@fisioapp.com',
      address: 'Av. Tercera Edad 890',
      city: 'Bilbao',
      state: 'Vizcaya',
      zip: '48001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist6.jpg',
      rating: 4.7,
      reviews: ['Excelente trato', 'Muy profesional', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 46.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('ortopédica'),
      appointments: [],
    ),
    Therapist(
      id: '7',
      name: 'Dra. Patricia Torres',
      studies: 'Grado en Fisioterapia, Universidad de Zaragoza',
      phone: '666777888',
      email: 'patricia.torres@fisioapp.com',
      address: 'Calle Pulmones 345',
      city: 'Zaragoza',
      state: 'Zaragoza',
      zip: '50001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist7.jpg',
      rating: 4.8,
      reviews: ['Muy profesional', 'Excelente diagnóstico', 'Tratamiento efectivo'],
      specialties: _getRandomSpecialties(),
      price: 49.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('respiratoria'),
      appointments: [],
    ),
    Therapist(
      id: '8',
      name: 'Dr. Miguel Ángel Vega',
      studies: 'Grado en Fisioterapia, Universidad de Granada',
      phone: '666888999',
      email: 'miguel.vega@fisioapp.com',
      address: 'Av. Huesos 678',
      city: 'Granada',
      state: 'Granada',
      zip: '18001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist8.jpg',
      rating: 4.9,
      reviews: ['Excelente profesional', 'Muy detallista', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 52.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('ortopédica'),
      appointments: [],
    ),
    Therapist(
      id: '9',
      name: 'Dra. Carmen Flores',
      studies: 'Grado en Fisioterapia, Universidad de Alicante',
      phone: '666999000',
      email: 'carmen.flores@fisioapp.com',
      address: 'Calle Maternidad 901',
      city: 'Alicante',
      state: 'Alicante',
      zip: '03001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist9.jpg',
      rating: 4.8,
      reviews: ['Muy profesional', 'Excelente trato', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 48.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('obstétrica'),
      appointments: [],
    ),
    Therapist(
      id: '10',
      name: 'Dr. Antonio Morales',
      studies: 'Grado en Fisioterapia, Universidad de Murcia',
      phone: '666000111',
      email: 'antonio.morales@fisioapp.com',
      address: 'Av. Terapia 234',
      city: 'Murcia',
      state: 'Murcia',
      zip: '30001',
      country: 'España',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist10.jpg',
      rating: 4.7,
      reviews: ['Excelente profesional', 'Muy atento', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 45.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('manual'),
      appointments: [],
    ),
    Therapist(
      id: '11',
      name: 'Dra. Elena Vargas',
      studies: 'Grado en Fisioterapia, Universidad de Palma',
      phone: '666111222',
      email: 'elena.vargas@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist11.jpg',
      address: 'Calle Salud 456, Palma',
      city: 'Palma',
      state: 'Baleares',
      zip: '07001',
      country: 'España',
      rating: 4.8,
      reviews: ['Muy profesional', 'Excelente diagnóstico', 'Tratamiento efectivo'],
      specialties: _getRandomSpecialties(),
      price: 47.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('deportiva'),
      appointments: [],
    ),
    Therapist(
      id: '12',
      name: 'Dr. Francisco Gutiérrez',
      studies: 'Grado en Fisioterapia, Universidad de Las Palmas',
      phone: '666222333',
      email: 'francisco.gutierrez@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist12.jpg',
      address: 'Av. Reposo 789, Las Palmas',
      city: 'Las Palmas',
      state: 'Baleares',
      zip: '35001',
      country: 'España',
      rating: 4.9,
      reviews: ['Excelente profesional', 'Muy detallista', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 51.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('neurológica'),
      appointments: [],
    ),
    Therapist(
      id: '13',
      name: 'Dra. Isabel Moreno',
      studies: 'Grado en Fisioterapia, Universidad de Las Palmas',
      phone: '666333444',
      email: 'isabel.moreno@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist13.jpg',
      address: 'Calle Deportes 123, Santa Cruz',
      city: 'Santa Cruz',
      state: 'Baleares',
      zip: '38001',
      country: 'España',
      rating: 4.7,
      reviews: ['Muy profesional', 'Excelente trato', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 46.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('pediátrica'),
      appointments: [],
    ),
    Therapist(
      id: '14',
      name: 'Dr. Manuel Ortiz',
      studies: 'Grado en Fisioterapia, Universidad de Córdoba',
      phone: '666444555',
      email: 'manuel.ortiz@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist14.jpg',
      address: 'Av. Neurólogos 567, Córdoba',
      city: 'Córdoba',
      state: 'Córdoba',
      zip: '14001',
      country: 'España',
      rating: 4.8,
      reviews: ['Excelente profesional', 'Muy atento', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 49.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('respiratoria'),
      appointments: [],
    ),
    Therapist(
      id: '15',
      name: 'Dra. Rosa Jiménez',
      studies: 'Grado en Fisioterapia, Universidad de Valladolid',
      phone: '666555666',
      email: 'rosa.jimenez@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist15.jpg',
      address: 'Calle Niños 890, Valladolid',
      city: 'Valladolid',
      state: 'Valladolid',
      zip: '47001',
      country: 'España',
      rating: 4.9,
      reviews: ['Muy profesional', 'Excelente con niños', 'Gran paciencia'],
      specialties: _getRandomSpecialties(),
      price: 48.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('geriátrica'),
      appointments: [],
    ),
    Therapist(
      id: '16',
      name: 'Dr. José Luis Ramírez',
      studies: 'Grado en Fisioterapia, Universidad de Vigo',
      phone: '666666777',
      email: 'jose.ramirez@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist16.jpg',
      address: 'Av. Tercera Edad 234, Vigo',
      city: 'Vigo',
      state: 'Pontevedra',
      zip: '36201',
      country: 'España',
      rating: 4.7,
      reviews: ['Excelente trato', 'Muy profesional', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 45.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('ortopédica'),
      appointments: [],
    ),
    Therapist(
      id: '17',
      name: 'Dra. Teresa Molina',
      studies: 'Grado en Fisioterapia, Universidad de Gijón',
      phone: '666777888',
      email: 'teresa.molina@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist17.jpg',
      address: 'Calle Pulmones 678, Gijón',
      city: 'Gijón',
      state: 'Asturias',
      zip: '33201',
      country: 'España',
      rating: 4.8,
      reviews: ['Muy profesional', 'Excelente diagnóstico', 'Tratamiento efectivo'],
      specialties: _getRandomSpecialties(),
      price: 47.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('respiratoria'),
      appointments: [],
    ),
    Therapist(
      id: '18',
      name: 'Dr. Juan Carlos Soto',
      studies: 'Grado en Fisioterapia, Universidad de Elche',
      phone: '666888999',
      email: 'juan.soto@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist18.jpg',
      address: 'Av. Huesos 901, Elche',
      city: 'Elche',
      state: 'Alicante',
      zip: '03201',
      country: 'España',
      rating: 4.9,
      reviews: ['Excelente profesional', 'Muy detallista', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 50.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('ortopédica'),
      appointments: [],
    ),
    Therapist(
      id: '19',
      name: 'Dra. Lucía Herrera',
      studies: 'Grado en Fisioterapia, Universidad de A Coruña',
      phone: '666999000',
      email: 'lucia.herrera@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist19.jpg',
      address: 'Calle Maternidad 345, A Coruña',
      city: 'A Coruña',
      state: 'A Coruña',
      zip: '15001',
      country: 'España',
      rating: 4.8,
      reviews: ['Muy profesional', 'Excelente trato', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 46.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('obstétrica'),
      appointments: [],
    ),
    Therapist(
      id: '20',
      name: 'Dr. Pedro Navarro',
      studies: 'Grado en Fisioterapia, Universidad de Vitoria',
      phone: '666000111',
      email: 'pedro.navarro@fisioapp.com',
      website: 'https://www.fisioapp.com',
      image: 'assets/images/therapists/therapist20.jpg',
      address: 'Av. Terapia 567, Vitoria',
      city: 'Vitoria',
      state: 'Alava',
      zip: '01001',
      country: 'España',
      rating: 4.7,
      reviews: ['Excelente profesional', 'Muy atento', 'Gran experiencia'],
      specialties: _getRandomSpecialties(),
      price: 44.0,
      yearsExperience: Random().nextInt(15) + 5,
      pacientes: Random().nextInt(1000) + 500,
      about: _generateAbout('manual'),
      appointments: [],
    ),
  ];
}

// Create initial therapists list
final List<Therapist> _initialTherapists = _createTherapists();

Map<String, List<Appointment>> _generateMockAppointments() {
  final random = Random();
  final now = DateTime.now();
  final appointmentsByTherapist = <String, List<Appointment>>{};
  
  // Initialize empty lists for each therapist
  for (final therapist in _initialTherapists) {
    appointmentsByTherapist[therapist.id] = [];
  }
  
  // Generate appointments for each therapist
  for (final therapist in _initialTherapists) {
    // Create a set to track used time slots for this therapist
    final usedTimeSlots = <DateTime>{};
    
    for (var i = 0; i < 500; i++) {
      // Generate a random date within the next 60 days
      final daysToAdd = random.nextInt(60);
      final baseDate = now.add(Duration(days: daysToAdd));
      
      // Generate a random time between 8:00 AM and 8:00 PM
      // There are 48 possible 15-minute slots in a 12-hour period (8:00-20:00)
      final slotIndex = random.nextInt(48);
      final hours = 8 + (slotIndex ~/ 4); // 8 + (0-11) = 8-19
      final minutes = (slotIndex % 4) * 15; // 0, 15, 30, 45
      
      final appointmentDate = DateTime(
        baseDate.year,
        baseDate.month,
        baseDate.day,
        hours,
        minutes,
      );
      
      // Skip if this time slot is already used
      if (usedTimeSlots.contains(appointmentDate)) {
        continue;
      }
      
      // Add to used slots
      usedTimeSlots.add(appointmentDate);
      
      // Generate a random status with weighted probabilities
      final statusRandom = random.nextInt(100);
      AppointmentStatus status;
      if (statusRandom < 60) {
        status = AppointmentStatus.confirmada;
      } else if (statusRandom < 70) {
        status = AppointmentStatus.pendiente;
      } else if (statusRandom < 85) {
        status = AppointmentStatus.libre;
      } else if (statusRandom < 95) {
        status = AppointmentStatus.cancelada;
      } else {
        status = AppointmentStatus.realizada;
      }
      
      // Select a random specialty from the therapist's specialties
      final specialty = therapist.specialties[random.nextInt(therapist.specialties.length)];
      
      final appointment = Appointment(
        therapist: therapist,
        pacient: mockPatients[random.nextInt(mockPatients.length)],
        specialty: 'Fisioterapia $specialty',
        dateTime: appointmentDate,
        status: status,
      );
      
      appointmentsByTherapist[therapist.id]!.add(appointment);
    }
  }
  
  // Sort appointments by date for each therapist
  for (final therapistId in appointmentsByTherapist.keys) {
    appointmentsByTherapist[therapistId]!.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }
  
  return appointmentsByTherapist;
}

// Generate appointments and store them
final Map<String, List<Appointment>> _appointmentsByTherapist = _generateMockAppointments();

// Create final therapists list with appointments
final List<Therapist> mockTherapists = _initialTherapists.map((therapist) {
  return Therapist(
    id: therapist.id,
    name: therapist.name,
    studies: therapist.studies,
    phone: therapist.phone,
    email: therapist.email,
    address: therapist.address,
    city: therapist.city,
    state: therapist.state,
    zip: therapist.zip,
    country: therapist.country,
    website: therapist.website,
    image: therapist.image,
    rating: therapist.rating,
    reviews: therapist.reviews,
    specialties: therapist.specialties,
    price: therapist.price,
    yearsExperience: therapist.yearsExperience,
    pacientes: therapist.pacientes,
    about: therapist.about,
    appointments: _appointmentsByTherapist[therapist.id] ?? [],
  );
}).toList();

// Create a flat list of all appointments for backward compatibility
final List<Appointment> mockAppointments = _appointmentsByTherapist.values.expand((x) => x).toList();

final myID = '1';

List<PaymentMethodData> _generateMockPaymentMethods(String customerId, String titular) {
  final random = Random();
  final paymentMethods = <PaymentMethodData>[];
  
  // Tipos de tarjetas comunes
  final cardBrands = ['visa', 'mastercard', 'amex'];
  final cardTypes = ['credit', 'debit'];
  final countries = ['ES', 'US', 'GB', 'DE', 'FR'];
  
  // Generar 3 métodos de pago por cliente
  for (var i = 0; i < 3; i++) {
    final brand = cardBrands[random.nextInt(cardBrands.length)];
    final type = cardTypes[random.nextInt(cardTypes.length)];
    final country = countries[random.nextInt(countries.length)];
    
    // Generar últimos 4 dígitos aleatorios
    final last4 = (1000 + random.nextInt(9000)).toString();
    
    // Generar fecha de creación aleatoria en los últimos 2 años
    final now = DateTime.now();
    final twoYearsAgo = now.subtract(const Duration(days: 730));
    final randomDays = random.nextInt(730);
    final createdAt = twoYearsAgo.add(Duration(days: randomDays));
    
    // El primer método será el predeterminado
    final isDefault = i == 0;
    
    paymentMethods.add(
      PaymentMethodData(
        id: 'pm_${random.nextInt(1000000)}',
        titular: titular,
        expiryDate: '${random.nextInt(12) + 1}/${random.nextInt(10) + 25}',
        type: 'card',
        brand: brand,
        last4: last4,
        country: country,
        funding: type,
        customerId: customerId,
        isDefault: isDefault,
        createdAt: createdAt,
      ),
    );
  }
  
  return paymentMethods;
}

// Actualizar mockPatients con métodos de pago
final List<Pacient> mockPatients = [
  Pacient(
    id: '1',
    name: 'Juan Pérez',
    image: 'assets/images/patients/patient1.jpg',
    phone: '666111222',
    email: 'juan.perez@gmail.com',
    address: 'Calle Mayor 123',
    city: 'Madrid',
    state: 'Madrid',
    zip: '28001',
    country: 'España',
    birthDate: '1985-06-15',
    gender: 'Masculino',
    height: 180,
    weight: 75,
    paymentMethods: _generateMockPaymentMethods('cus_1', 'Juan Pérez'),
  ),
  Pacient(
    id: '2',
    name: 'María García',
    image: 'assets/images/patients/patient2.jpg',
    phone: '666222333',
    email: 'maria.garcia@gmail.com',
    address: 'Avenida Libertad 45',
    city: 'Barcelona',
    state: 'Barcelona',
    zip: '08001',
    country: 'España',
    birthDate: '1990-03-22',
    gender: 'Femenino',
    height: 165,
    weight: 58,
    paymentMethods: _generateMockPaymentMethods('cus_2', 'María García'),
  ),
  Pacient(
    id: '3',
    name: 'Carlos Rodríguez',
    image: 'assets/images/patients/patient3.jpg',
    phone: '666333444',
    email: 'carlos.rodriguez@gmail.com',
    address: 'Plaza España 7',
    city: 'Valencia',
    state: 'Valencia',
    zip: '46001',
    country: 'España',
    birthDate: '1978-11-30',
    gender: 'Masculino',
    height: 175,
    weight: 82,
    paymentMethods: _generateMockPaymentMethods('cus_3', 'Carlos Rodríguez'),
  ),
  Pacient(
    id: '4',
    name: 'Ana Martínez',
    image: 'assets/images/patients/patient4.jpg',
    phone: '666444555',
    email: 'ana.martinez@gmail.com',
    address: 'Calle Real 89',
    city: 'Sevilla',
    state: 'Sevilla',
    zip: '41001',
    country: 'España',
    birthDate: '1995-08-14',
    gender: 'Femenino',
    height: 170,
    weight: 62,
    paymentMethods: _generateMockPaymentMethods('cus_4', 'Ana Martínez'),
  ),
  Pacient(
    id: '5',
    name: 'Miguel López',
    image: 'assets/images/patients/patient5.jpg',
    phone: '666555666',
    email: 'miguel.lopez@gmail.com',
    address: 'Avenida del Mar 23',
    city: 'Málaga',
    state: 'Málaga',
    zip: '29001',
    country: 'España',
    birthDate: '1982-04-05',
    gender: 'Masculino',
    height: 182,
    weight: 78,
    paymentMethods: _generateMockPaymentMethods('cus_5', 'Miguel López'),
  ),
  Pacient(
    id: '6',
    name: 'Laura Sánchez',
    image: 'assets/images/patients/patient6.jpg',
    phone: '666666777',
    email: 'laura.sanchez@gmail.com',
    address: 'Calle Nueva 12',
    city: 'Bilbao',
    state: 'Vizcaya',
    zip: '48001',
    country: 'España',
    birthDate: '1988-12-18',
    gender: 'Femenino',
    height: 168,
    weight: 55,
    paymentMethods: _generateMockPaymentMethods('cus_6', 'Laura Sánchez'),
  ),
  Pacient(
    id: '7',
    name: 'Roberto Díaz',
    image: 'assets/images/patients/patient7.jpg',
    phone: '666777888',
    email: 'roberto.diaz@gmail.com',
    address: 'Plaza Mayor 34',
    city: 'Zaragoza',
    state: 'Zaragoza',
    zip: '50001',
    country: 'España',
    birthDate: '1975-09-25',
    gender: 'Masculino',
    height: 178,
    weight: 85,
    paymentMethods: _generateMockPaymentMethods('cus_7', 'Roberto Díaz'),
  ),
  Pacient(
    id: '8',
    name: 'Carmen Torres',
    image: 'assets/images/patients/patient8.jpg',
    phone: '666888999',
    email: 'carmen.torres@gmail.com',
    address: 'Avenida Central 56',
    city: 'Granada',
    state: 'Granada',
    zip: '18001',
    country: 'España',
    birthDate: '1992-07-11',
    gender: 'Femenino',
    height: 163,
    weight: 60,
    paymentMethods: _generateMockPaymentMethods('cus_8', 'Carmen Torres'),
  ),
  Pacient(
    id: '9',
    name: 'Javier Flores',
    image: 'assets/images/patients/patient9.jpg',
    phone: '666999000',
    email: 'javier.flores@gmail.com',
    address: 'Calle del Sol 78',
    city: 'Alicante',
    state: 'Alicante',
    zip: '03001',
    country: 'España',
    birthDate: '1980-02-28',
    gender: 'Masculino',
    height: 176,
    weight: 72,
    paymentMethods: _generateMockPaymentMethods('cus_9', 'Javier Flores'),
  ),
  Pacient(
    id: '10',
    name: 'Patricia Vega',
    image: 'assets/images/patients/patient10.jpg',
    phone: '666000111',
    email: 'patricia.vega@gmail.com',
    address: 'Avenida del Puerto 90',
    city: 'Murcia',
    state: 'Murcia',
    zip: '30001',
    country: 'España',
    birthDate: '1987-05-20',
    gender: 'Femenino',
    height: 167,
    weight: 59,
    paymentMethods: _generateMockPaymentMethods('cus_10', 'Patricia Vega'),
  ),
];

final List<QuestionPage> mockupQuestionPages = [
  // 1. Motivo principal de la cita
  QuestionPage(
    id: 'main_reason',
    title: '¿Cuál es el motivo principal de tu visita?',
    description: 'Puedes seleccionar múltiples motivos',
    options: [
      QuestionOption(
        label: 'Dolor agudo',
        isSelected: false,
      ),
      QuestionOption(
        label: 'Dolor crónico',
        isSelected: false,
      ),
      QuestionOption(
        label: 'Rehabilitación postquirúrgica',
        isSelected: false,
      ),
      QuestionOption(
        label: 'Lesión deportiva',
        isSelected: false,
      ),
      QuestionOption(
        label: 'Mejora de movilidad o postura',
        isSelected: false,
      ),
      QuestionOption(
        label: 'Otro',
        isSelected: false,
      ),
    ],
    useGridLayout: false,
    gridCrossAxisCount: 1,
    allowMultipleSelection: true,
  ),
  // 2. Zona afectada
  QuestionPage(
    id: 'affected_areas',
    title: '¿En qué zona(s) sientes molestias o dolor?',
    description: 'Puedes seleccionar múltiples zonas',
    options: [
      QuestionOption(label: 'Cuello', isSelected: false),
      QuestionOption(label: 'Espalda alta', isSelected: false),
      QuestionOption(label: 'Espalda baja', isSelected: false),
      QuestionOption(label: 'Hombro', isSelected: false),
      QuestionOption(label: 'Codo / antebrazo', isSelected: false),
      QuestionOption(label: 'Muñeca / mano', isSelected: false),
      QuestionOption(label: 'Cadera / pelvis', isSelected: false),
      QuestionOption(label: 'Rodilla', isSelected: false),
      QuestionOption(label: 'Tobillo / pie', isSelected: false),
      QuestionOption(label: 'Generalizado', isSelected: false),
      QuestionOption(label: 'Otro', isSelected: false),
    ],
    useGridLayout: false,
    gridCrossAxisCount: 1,
    allowMultipleSelection: true,
  ),
  // 3. Síntomas
  QuestionPage(
    id: 'symptoms',
    title: '¿Qué síntomas sientes en la zona afectada?',
    description: 'Puedes seleccionar múltiples síntomas',
    options: [
      QuestionOption(label: 'Dolor', isSelected: false),
      QuestionOption(label: 'Hormigueo / adormecimiento', isSelected: false),
      QuestionOption(label: 'Inflamación', isSelected: false),
      QuestionOption(label: 'Pérdida de fuerza', isSelected: false),
      QuestionOption(label: 'Pérdida de movilidad', isSelected: false),
      QuestionOption(label: 'Otro', isSelected: false),
    ],
    useGridLayout: false,
    gridCrossAxisCount: 1,
    allowMultipleSelection: true,
  ),
  // 4. Duración e inicio
  QuestionPage(
    id: 'duration',
    title: '¿Cuándo comenzaron los síntomas?',
    options: [
      QuestionOption(label: 'Hoy / ayer', isSelected: false),
      QuestionOption(label: 'Hace menos de una semana', isSelected: false),
      QuestionOption(label: 'Entre 1 semana y 1 mes', isSelected: false),
      QuestionOption(label: 'Más de 1 mes', isSelected: false),
    ],
    useGridLayout: false,
    gridCrossAxisCount: 1,
    allowMultipleSelection: false,
  ),
  QuestionPage(
    id: 'onset',
    title: '¿Cómo empezó?',
    description: 'Puedes seleccionar múltiples zonas',
    options: [
      QuestionOption(label: 'De forma repentina (por un movimiento o accidente)', isSelected: false),
      QuestionOption(label: 'Progresiva (empezó poco a poco)', isSelected: false),
      QuestionOption(label: 'Relacionado con el trabajo', isSelected: false),
      QuestionOption(label: 'Relacionado con el deporte', isSelected: false),
      QuestionOption(label: 'No lo sé', isSelected: false),
    ],
    useGridLayout: false,
    gridCrossAxisCount: 1,
    allowMultipleSelection: true,
  ),
  // 5. Antecedentes y limitaciones
  QuestionPage(
    id: 'previous_treatment',
    title: '¿Has tenido tratamiento previo para esto?',
    description: 'Puedes seleccionar múltiples zonas',
    options: [
      QuestionOption(label: 'No', isSelected: false),
      QuestionOption(label: 'Sí, con fisioterapia', isSelected: false),
      QuestionOption(label: 'Sí, con medicación', isSelected: false),
      QuestionOption(label: 'Sí, con cirugía', isSelected: false),
      QuestionOption(label: 'Otro', isSelected: false),
    ],
    useGridLayout: false,
    gridCrossAxisCount: 1,
    allowMultipleSelection: true,
  ),
  QuestionPage(
    id: 'other_treatment',
    title: '¿Qué tratamiento has recibido?',
    description: 'Puedes seleccionar múltiples zonas',
    options: [
      QuestionOption(label: 'Masajes', isSelected: false),
      QuestionOption(label: 'Ejercicios', isSelected: false),
      QuestionOption(label: 'Otro', isSelected: false),
    ],
    useGridLayout: false,
    gridCrossAxisCount: 1,
    allowMultipleSelection: true,
  ),
  QuestionPage(
    id: 'limitations',
    title: '¿Qué actividades tienes limitadas por esto?',
    description: 'Puedes seleccionar múltiples actividades',
    options: [
      QuestionOption(label: 'Dormir', isSelected: false),
      QuestionOption(label: 'Caminar', isSelected: false),
      QuestionOption(label: 'Trabajar', isSelected: false),
      QuestionOption(label: 'Hacer ejercicio', isSelected: false),
      QuestionOption(label: 'Conducir', isSelected: false),
      QuestionOption(label: 'Agacharme o levantar cosas', isSelected: false),
      QuestionOption(label: 'Otro', isSelected: false),
    ],
    useGridLayout: false,
    gridCrossAxisCount: 1,
    allowMultipleSelection: true,
  ),
];