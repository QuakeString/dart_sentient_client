import 'package:test/test.dart';
import 'package:thingsboard_pe_client/thingsboard_client.dart';

void main() {
  const uuid = '01a21446-dc0a-7480-bc08-93588dfe6f80';

  test('reads the ThingsBoard assignee id', () {
    final a = AlarmAssignee.fromJson({
      'id': {'entityType': 'USER', 'id': uuid},
      'email': 'ps@example.com',
    });
    expect(a.id!.id, uuid);
    expect(a.id!.entityType, EntityType.USER);
  });

  test('reads a bare uuid string as the assignee id (SENTIENT <= 4.4.3.10)', () {
    final a = AlarmAssignee.fromJson({'id': uuid, 'firstName': null, 'email': 'ps@example.com', 'avatarVersion': 1});
    expect(a.id!.id, uuid);
    expect(a.email, 'ps@example.com');
  });

  test('an assignee without id or email still reads', () {
    final a = AlarmAssignee.fromJson({'firstName': 'P'});
    expect(a.id, isNull);
    expect(a.email, '');
  });

  test('the photo version is read for assignees and users', () {
    final a = AlarmAssignee.fromJson({'id': uuid, 'email': 'ps@example.com', 'avatarVersion': 1795798534905});
    expect(a.avatarVersion, 1795798534905);
    final u = UserInfo.fromJson({
      'id': {'entityType': 'USER', 'id': uuid},
      'email': 'ps@example.com',
      'additionalInfo': {'avatarVersion': 7},
    });
    expect(u.avatarVersion, 7);
    expect(UserInfo.fromJson({'id': {'entityType': 'USER', 'id': uuid}, 'email': 'x'}).avatarVersion, isNull);
  });
}
