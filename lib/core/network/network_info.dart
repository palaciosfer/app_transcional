class NetworkInfo {
  const NetworkInfo();

  Future<bool> get isConnected async {
    // Punto de extensión para implementar verificación real de conectividad.
    return true;
  }
}
