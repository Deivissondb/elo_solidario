import '../entities/donation.dart';

abstract class DonationRepository {
  Future<void> createDonation(Donation donation);
  Stream<List<Donation>> getNearbyDonations();
  Future<void> reserveDonation(String donationId, String collectorId);
  Future<void> completeDonation(String donationId);
}
