class WeatherModel {
  Coord? coord;
  List<Weather>? weather;
  String? base;
  Main? main;
  double? visibility;
  Wind? wind;
  Rain? rain;
  Clouds? clouds;
  double? dt;
  Sys? sys;
  double? timezone;
  double? id;
  String? name;
  double? cod;

  WeatherModel({
    this.coord,
    this.weather,
    this.base,
    this.main,
    this.visibility,
    this.wind,
    this.rain,
    this.clouds,
    this.dt,
    this.sys,
    this.timezone,
    this.id,
    this.name,
    this.cod,
  });

  WeatherModel.fromJson(Map<String, dynamic> json) {
    coord = json['coord'] != null ? Coord.fromJson(json['coord']) : null;

    if (json['weather'] != null) {
      weather = <Weather>[];
      json['weather'].forEach((v) {
        weather!.add(Weather.fromJson(v));
      });
    }

    base = json['base'];
    main = json['main'] != null ? Main.fromJson(json['main']) : null;

    visibility = (json['visibility'] as num?)?.toDouble();
    wind = json['wind'] != null ? Wind.fromJson(json['wind']) : null;
    rain = json['rain'] != null ? Rain.fromJson(json['rain']) : null;
    clouds = json['clouds'] != null ? Clouds.fromJson(json['clouds']) : null;

    dt = (json['dt'] as num?)?.toDouble();
    sys = json['sys'] != null ? Sys.fromJson(json['sys']) : null;

    timezone = (json['timezone'] as num?)?.toDouble();
    id = (json['id'] as num?)?.toDouble();

    name = json['name'];

    cod = (json['cod'] as num?)?.toDouble();
  }
}

class Coord {
  double? lon;
  double? lat;

  Coord({this.lon, this.lat});

  Coord.fromJson(Map<String, dynamic> json) {
    lon = (json['lon'] as num?)?.toDouble();
    lat = (json['lat'] as num?)?.toDouble();
  }
}

class Weather {
  double? id;
  String? main;
  String? description;
  String? icon;

  Weather({this.id, this.main, this.description, this.icon});

  Weather.fromJson(Map<String, dynamic> json) {
    id = (json['id'] as num?)?.toDouble();
    main = json['main'];
    description = json['description'];
    icon = json['icon'];
  }
}

class Main {
  double? temp;
  double? feelsLike;
  double? tempMin;
  double? tempMax;
  double? pressure;
  double? humidity;
  double? seaLevel;
  double? grndLevel;

  Main({
    this.temp,
    this.feelsLike,
    this.tempMin,
    this.tempMax,
    this.pressure,
    this.humidity,
    this.seaLevel,
    this.grndLevel,
  });

  Main.fromJson(Map<String, dynamic> json) {
    temp = (json['temp'] as num?)?.toDouble();
    feelsLike = (json['feels_like'] as num?)?.toDouble();
    tempMin = (json['temp_min'] as num?)?.toDouble();
    tempMax = (json['temp_max'] as num?)?.toDouble();
    pressure = (json['pressure'] as num?)?.toDouble();
    humidity = (json['humidity'] as num?)?.toDouble();
    seaLevel = (json['sea_level'] as num?)?.toDouble();
    grndLevel = (json['grnd_level'] as num?)?.toDouble();
  }
}

class Wind {
  double? speed;
  double? deg;
  double? gust;

  Wind({this.speed, this.deg, this.gust});

  Wind.fromJson(Map<String, dynamic> json) {
    speed = (json['speed'] as num?)?.toDouble();
    deg = (json['deg'] as num?)?.toDouble();
    gust = (json['gust'] as num?)?.toDouble();
  }
}

class Rain {
  double? d1h;

  Rain({this.d1h});

  Rain.fromJson(Map<String, dynamic> json) {
    d1h = (json['1h'] as num?)?.toDouble();
  }
}

class Clouds {
  double? all;

  Clouds({this.all});

  Clouds.fromJson(Map<String, dynamic> json) {
    all = (json['all'] as num?)?.toDouble();
  }
}

class Sys {
  double? type;
  double? id;
  String? country;
  double? sunrise;
  double? sunset;

  Sys({
    this.type,
    this.id,
    this.country,
    this.sunrise,
    this.sunset,
  });

  Sys.fromJson(Map<String, dynamic> json) {
    type = (json['type'] as num?)?.toDouble();
    id = (json['id'] as num?)?.toDouble();
    country = json['country'];
    sunrise = (json['sunrise'] as num?)?.toDouble();
    sunset = (json['sunset'] as num?)?.toDouble();
  }
}
