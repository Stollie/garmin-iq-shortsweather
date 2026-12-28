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

    static function getWeatherState() {
        if (!(Toybox has :Weather && Toybox.Weather has :getCurrentConditions)) {
            // For debugging purposes as this should never happen on the supported devices
            System.println("The device doesn't support Weather");
        }

        var currentConditions = Toybox.Weather.getCurrentConditions();

        var weatherState = new WeatherState();

        // If we don't have weather data available
        if (currentConditions == null || currentConditions.temperature == null) {
            weatherState.answer = WatchUi.loadResource($.Rez.Strings.NoWeatherData) as String;
            weatherState.answerColor = Graphics.COLOR_YELLOW;
        // Set answer
        } else if (isShortsWeather(currentConditions.temperature)) {
            weatherState.answer = WatchUi.loadResource($.Rez.Strings.Yes) as String;
            weatherState.answerColor = Graphics.COLOR_GREEN;
            weatherState.reason = getReason(currentConditions);
            weatherState.temperature = currentConditions.temperature;
        } else {
            weatherState.answer = WatchUi.loadResource($.Rez.Strings.No) as String;
            weatherState.answerColor = Graphics.COLOR_RED;
            weatherState.reason = getReason(currentConditions);
            weatherState.temperature = currentConditions.temperature;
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

    private static function getReason(currentConditions) {
        return formatTemperature(currentConditions.temperature, System.getDeviceSettings().temperatureUnits);
    }
}

(:glance)
class WeatherState {
    function initialize() {
    }

    public var answer;
    public var answerColor;
    public var reason;
    public var temperature = null;
}