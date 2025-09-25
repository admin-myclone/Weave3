/// Helper class to represent a range of tiles
class TileRange {
  final (int, int) xrange;
  final (int, int) yrange;

  TileRange(this.xrange, this.yrange);

  int get width => (xrange.$2 - xrange.$1 + 1);
  int get height => (yrange.$2 - yrange.$1 + 1);
  int get tileCount => width * height;

  @override
  String toString() => 'TileRange($xrange, $yrange)';
}
