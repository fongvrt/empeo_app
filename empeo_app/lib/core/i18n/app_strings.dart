class AppStrings {
  final String langCode;
  
  const AppStrings(this.langCode);

  // ตรวจสอบสถานะภาษาเพื่อใช้ประเมินเงื่อนไขในการเลือกข้อความแสดงผล
  bool get isThai => langCode == 'th';

  // ── Invitation ──────────────────────────────────────────────────────
  String get inviteSubtitle => isThai
      ? 'กรุณากรอก Invitation Code ที่ได้รับจาก\nผู้ดูแลระบบของบริษัทคุณ'
      : 'Please fill in the Invitation Code provided\nby your administrator';
  String get inviteHint  => 'Invitation Code';
  String get inviteError => isThai ? 'กรุณากรอก Invitation Code' : 'Please enter Invitation Code';
  String get confirm     => isThai ? 'ยืนยัน' : 'Confirm';
  String get skip        => isThai ? 'ข้าม' : 'Skip';

  // ── Sign In ──────────────────────────────────────────────────────────
  String get email        => isThai ? 'อีเมล' : 'Email';
  String get password     => isThai ? 'รหัสผ่าน' : 'Password';
  String get forgotPwd    => isThai ? 'ลืมรหัสผ่าน?' : 'Forgot password?';
  String get signIn       => isThai ? 'เข้าสู่ระบบ' : 'Sign in';
  String get orWith       => isThai ? 'หรือเข้าสู่ระบบด้วย' : 'or continue with';
  String get emailSignIn  => isThai ? 'เข้าสู่ระบบด้วยอีเมล' : 'Sign in with your email';
  String get emailError   => isThai ? 'กรุณากรอกอีเมล' : 'Please enter Email';
  String get emailInvalid => isThai ? 'อีเมลไม่ถูกต้อง' : 'Invalid Email';
  String get pwdError     => isThai ? 'กรุณากรอกรหัสผ่าน' : 'Please enter Password';

  // ── PIN Setup ────────────────────────────────────────────────────────
  String get pinTitle    => isThai ? 'สร้าง PIN ของคุณ' : 'Create your PIN';
  String get pinSubtitle => isThai
      ? 'เพื่อเข้าถึงแอปและสลิปเงินเดือนได้อย่างปลอดภัย'
      : 'To allow secure access to app and payslip information';
  String get pinEnter    => isThai ? 'กรอกรหัส PIN 6 หลัก' : 'Enter the 6 digit pin code.';

  // ── Team ─────────────────────────────────────────────────────────────
  String get searchHint   => isThai ? 'ค้นหาชื่อ ตำแหน่ง หรืออีเมล' : 'Search staff name, role, or email';
  String get recentSearch => isThai ? 'การค้นหาล่าสุด' : 'Recent Searches';
  String get ownTeam      => isThai ? 'ทีมของฉัน' : 'Own Team';
  String get noResult     => isThai ? 'ไม่พบรายชื่อที่ค้นหา' : 'No results found';

  // ── Calendar ──────────────────────────────────────────────────────────
  String get symbolTitle => isThai ? 'คำอธิบายสัญลักษณ์' : 'Symbol Description';
  String get noSchedule  => isThai ? 'ไม่มีตารางงาน' : 'No schedule';
  String get checkIn     => isThai ? 'เข้างาน' : 'Check-in';
}