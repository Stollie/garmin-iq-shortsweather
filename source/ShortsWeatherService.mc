import Toybox.WatchUi;
import Toybox.Weather;
import Toybox.Graphics;
import Toybox.System;
import Toybox.Lang;
import Toybox.Math;

(:glance)
class ShortsWeatherService {

    function initialize() {
    }

    static function getWeatherState() as WeatherState {
        if (!(Toybox has :Weather && Toybox.Weather has :getCurrentConditions)) {
            // For debugging purposes as this should never happen on the supported devices
            System.println("The device doesn't support Weather");
        }

        var currentConditions = Toybox.Weather.getCurrentConditions();
        var temperature = currentConditions != null ? currentConditions.temperature : null;

        var weatherState = new WeatherState();

        // If we don't have weather data available
        if (temperature == null) {
            weatherState.answer = WatchUi.loadResource($.Rez.Strings.NoWeatherData) as String;
            weatherState.answerColor = Graphics.COLOR_YELLOW;
        // Set answer
        } else {
            if (isShortsWeather(temperature)) {
                weatherState.answer = WatchUi.loadResource($.Rez.Strings.Yes) as String;
                weatherState.answerColor = Graphics.COLOR_GREEN;
            } else {
                weatherState.answer = WatchUi.loadResource($.Rez.Strings.No) as String;
                weatherState.answerColor = Graphics.COLOR_RED;
            }
            weatherState.reason = formatTemperature(temperature, System.getDeviceSettings().temperatureUnits);
            weatherState.temperature = temperature;
        }

        return weatherState;
    }

    // Pure decision: is it warm enough for shorts? Temperature in Celsius.
    static function isShortsWeather(tempC as Numeric) as Boolean {
        return tempC >= 17;
    }

    // Pure formatting: Celsius input, shown in the given unit system, rounded.
    static function formatTemperature(tempC as Numeric, units as System.UnitsSystem) as String {
        var temperature = tempC;

        if (units == System.UNIT_STATUTE) {
            temperature = (temperature * (9.0 / 5)) + 32;
        }

        return Math.round(temperature).format("%d") + "°";
    }
}

(:glance)
class WeatherState {
    function initialize() {
    }

    public var answer as String = "";
    public var answerColor as Graphics.ColorType = Graphics.COLOR_WHITE;
    public var reason as String?;
    public var temperature as Numeric?;
}