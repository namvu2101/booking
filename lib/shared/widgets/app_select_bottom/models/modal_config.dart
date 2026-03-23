class ModalConfig {
  final double? initialSize;
  final double? minSize;
  final double? maxSize;
  final bool snap;
  final bool drag;

  ModalConfig({
    this.initialSize,
    this.minSize,
    this.maxSize,
    this.snap = true,
    this.drag = false,
  });
}
