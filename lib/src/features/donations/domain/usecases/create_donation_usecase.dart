import '../entities/donation.dart';
import '../repositories/donation_repository.dart';

class CreateDonationUseCase {
  final DonationRepository repository;

  CreateDonationUseCase(this.repository);

  Future<void> execute(Donation donation) async {
    if (donation.title.isEmpty) {
      throw Exception("O título da doação não pode ser vazio.");
    }
    return await repository.createDonation(donation);
  }
}
