class TimeSpan {
  final DateTime start;
  final DateTime end;

  TimeSpan(this.start, this.end) {
    if (!start.isBefore(end)) {
      throw ArgumentError('start must be before end');
    }
  }

  bool overlaps(TimeSpan other) =>
      start.isBefore(other.end) && other.start.isBefore(end);

  Duration get duration => end.difference(start);
}
