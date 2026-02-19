import '../../domain/entities/donation.dart';

class DonationModel extends Donation {
  DonationModel({
    required super.id,
    required super.title,
    required super.description,
    required super.imageUrl,
    required super.latitude,
    required super.longitude,
    required super.donorId,
    super.status,
  });

  // Converte JSON do Banco para o Objeto
  factory DonationModel.fromJson(Map<String, dynamic> json, String id) {
    return DonationModel(
      id: id,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      donorId: json['donorId'] ?? '',
      status: DonationStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => DonationStatus.available,
      ),
    );
  }

  // Converte o Objeto para JSON para salvar no Banco
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'donorId': donorId,
      'status': status.name,
    };
  }
}
