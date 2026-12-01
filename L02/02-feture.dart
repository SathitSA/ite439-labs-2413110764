Future<List<String>> fetchNames() async {
  await Future.delayed(const Duration(seconds: 2));
  return ['mouse', 'labtop', 'keyboard'];
}

Future<String> safeFetch({required bool shouldFail}) async {
  try {
    if (shouldFail) {
      throw Exception('เคลือข่ายขัดข้อง');
    }
    final item = await fetchNames();
    return 'โหลดสำเร็จ : ${item.length} รายการ';
  } catch (e) {
    return 'โหลดไม่สำเร็จ : $e';
  }
} //end of method safeFetch()

void main() async {
  print('เริ่มโหลด');

  final name = await fetchNames();
  print(name);
  print('โหลดเสร็จ');

  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
} //end of main