enum DonationStatus { available, pending, completed, canceled }

class Donation {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final DonationStatus status;
  final String donorId;

  Donation({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    this.status = DonationStatus.available,
    required this.donorId,
  });
}
