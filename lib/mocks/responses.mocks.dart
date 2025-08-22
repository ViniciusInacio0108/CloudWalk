class ResponsesMocks {
  static const Map<String, dynamic> mockedJsonResponse1 = {
    'action': 'create',
    'data': {
      'id': '1',
      'name': 'Coffee',
      'date': '',
      'amount': 4.5,
    }
  };

  static const Map<String, dynamic> mockedJsonResponse2 = {
    'action': 'update',
    'data': {
      'id': '1',
      'name': 'Coffee',
      'description': 'Great coffee by the way.',
      'date': '',
      'amount': 5.0,
    }
  };

  static const Map<String, dynamic> mockedJsonResponse3 = {
    'action': 'delete',
    'data': {'id': '1'}
  };
}
