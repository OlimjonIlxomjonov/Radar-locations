class MapEvents {
  MapEvents();
}

class RadarsLocationEvent extends MapEvents {}

class RadarsLocationInsideScreenEvent extends MapEvents {
  List<List<double>> coord;

  RadarsLocationInsideScreenEvent(this.coord);
}

class RadarsByIdEvent extends MapEvents {
  final int id;

  RadarsByIdEvent(this.id);
}
