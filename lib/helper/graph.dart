class GraphData {
  double total=0;
  double pending=0;
  double complete=0;

  double getPending() {
    return total>0? (total - complete) / total * 100:0;

  }

  double getComplete() {
    return complete>0? (complete / total) * 100:0;
  }
}
