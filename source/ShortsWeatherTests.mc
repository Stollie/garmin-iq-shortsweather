import Toybox.Lang;
import Toybox.System;
import Toybox.Test;

(:test)
function shortsAtThreshold(logger as Logger) as Boolean {
    return ShortsWeatherService.isShortsWeather(17);
}

(:test)
function shortsAboveThreshold(logger as Logger) as Boolean {
    return ShortsWeatherService.isShortsWeather(25.5);
}

(:test)
function noShortsBelowThreshold(logger as Logger) as Boolean {
    return !ShortsWeatherService.isShortsWeather(16.9);
}

(:test)
function noShortsBelowZero(logger as Logger) as Boolean {
    return !ShortsWeatherService.isShortsWeather(-5);
}

(:test)
function celsiusRounds(logger as Logger) as Boolean {
    var s = ShortsWeatherService.formatTemperature(16.6, System.UNIT_METRIC);
    logger.debug(s);
    return s.equals("17°");
}

(:test)
function fahrenheitRoundsUp(logger as Logger) as Boolean {
    // 17 C = 62.6 F
    var s = ShortsWeatherService.formatTemperature(17, System.UNIT_STATUTE);
    logger.debug(s);
    return s.equals("63°");
}

(:test)
function fahrenheitRoundsDown(logger as Logger) as Boolean {
    // 16.9 C = 62.42 F
    var s = ShortsWeatherService.formatTemperature(16.9, System.UNIT_STATUTE);
    logger.debug(s);
    return s.equals("62°");
}
