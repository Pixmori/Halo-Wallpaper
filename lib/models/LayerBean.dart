class LayerBean {
  String? layer1;
  String? layer2;
  String? layer3;

  LayerBean({this.layer1, this.layer2, this.layer3});

  factory LayerBean.fromJson(Map<String, dynamic> json) {
    return LayerBean(
      layer1: json['layer1'],
      layer2: json['layer2'],
      layer3: json['layer3'],
    );
  }

  factory LayerBean.toJson(LayerBean bean) {
    return LayerBean(
      layer1: bean.layer1,
      layer2: bean.layer2,
      layer3: bean.layer3,
    );
  }
}
