import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class ShortsWeatherApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }

    // Return the initial view of your application here
    // The main view is not part of the glance scope, which is fine here
    (:typecheck(disableGlanceCheck))
    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [new ShortsWeatherView()];
    }

    (:glance)
    function getGlanceView() as [GlanceView] or [GlanceView, GlanceViewDelegate] or Null {
        return [new ShortsWeatherGlanceView()];
    }
}

function getApp() as ShortsWeatherApp {
    return Application.getApp() as ShortsWeatherApp;
}