import '../models/item_models.dart';

class MockRepository {
  // Simulate fetching a list of items (summaries)
  Future<List<ItemListModel>> getItems() async {
    await Future.delayed(
      const Duration(seconds: 1),
    ); // Simulate network latency
    return List.generate(
      20,
      (index) => ItemListModel(
        id: '$index',
        title: 'Item ${index + 1}',
        shortDescription:
            'Short description for Item ${index + 1}', // Summary only
      ),
    );
  }

  // Simulate fetching full details for an item
  Future<ItemDetailModel> getItemDetail(String id) async {
    await Future.delayed(
      const Duration(milliseconds: 500),
    ); // Simulate network latency

    // In a real app, you might fetch fresh data.
    // Here we just generate the "full" content based on ID.
    return ItemDetailModel(
      id: id,
      title: 'Item ${int.parse(id) + 1} (Detailed)',
      fullDescription:
          'This is the FULL detailed content for Item ${int.parse(id) + 1}. \n\n'
          'It includes more information that was fetched separately from the list. '
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
          'Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      extraData: 'Some heavy data loaded only on detail view.',
    );
  }
}
