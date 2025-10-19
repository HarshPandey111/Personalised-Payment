class InterestCalc {
  // Calendar months difference with day adjustment
  static int elapsedMonths(DateTime start, DateTime now) {
    if (now.isBefore(start)) return 0;
    int months = (now.year - start.year) * 12 + (now.month - start.month);
    if (now.day < start.day) months -= 1;
    return months < 0 ? 0 : months;
  }

  static double simpleInterest({
    required double principal,
    required double monthlyRatePercent,
    required int months,
  }) {
    return principal * (monthlyRatePercent / 100.0) * months;
  }

  static double totalAmount(double principal, double si) => principal + si;

  // Daily interest calculation
  static double dailyInterest({
    required double principal,
    required double monthlyRatePercent,
    required int daysPassed,
  }) {
    final double dailyRate = (monthlyRatePercent / 100) / 30;
    return principal * dailyRate * daysPassed;
  }
}