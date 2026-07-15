set -e
mkdir -p .
cat > settings.gradle << 'GHAEOF'
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "BudgetPlan"
include ':app'
GHAEOF
mkdir -p .
cat > build.gradle << 'GHAEOF'
// Top-level build file. The Android Gradle Plugin version is pinned here.
plugins {
    id 'com.android.application' version '8.5.2' apply false
}
GHAEOF
mkdir -p .
cat > gradle.properties << 'GHAEOF'
org.gradle.jvmargs=-Xmx2048m -Dfile.encoding=UTF-8
android.useAndroidX=true
android.nonTransitiveRClass=true
GHAEOF
mkdir -p app
cat > app/build.gradle << 'GHAEOF'
plugins {
    id 'com.android.application'
}

android {
    namespace 'com.vinz.budgetplan'
    compileSdk 34

    defaultConfig {
        applicationId "com.vinz.budgetplan"
        minSdk 26
        targetSdk 34
        versionCode 1
        versionName "1.0"
    }

    buildTypes {
        release {
            minifyEnabled false
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_17
        targetCompatibility JavaVersion.VERSION_17
    }
}

// No external libraries needed: the app is a single Activity that shows
// the bundled HTML in a system WebView. Keeping dependencies empty makes
// the cloud build fast and reliable.
dependencies {
}
GHAEOF
mkdir -p app/src/main
cat > app/src/main/AndroidManifest.xml << 'GHAEOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <!-- No INTERNET permission: the app is fully offline and loads
         its HTML from inside the APK (assets). -->

    <application
        android:allowBackup="true"
        android:icon="@mipmap/ic_launcher"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:label="@string/app_name"
        android:theme="@style/AppTheme"
        android:hardwareAccelerated="true"
        android:supportsRtl="true">

        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTask"
            android:windowSoftInputMode="adjustResize"
            android:configChanges="orientation|screenSize|keyboardHidden|screenLayout|smallestScreenSize|uiMode">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
GHAEOF
mkdir -p app/src/main/java/com/vinz/budgetplan
cat > app/src/main/java/com/vinz/budgetplan/MainActivity.java << 'GHAEOF'
package com.vinz.budgetplan;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.os.Bundle;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

public class MainActivity extends Activity {

    private WebView web;

    @SuppressLint("SetJavaScriptEnabled")
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        web = new WebView(this);

        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);        // the app is JS-driven
        s.setDomStorageEnabled(true);        // enables localStorage (data persistence)
        s.setDatabaseEnabled(true);
        s.setAllowFileAccess(true);
        s.setLoadWithOverviewMode(true);
        s.setUseWideViewPort(false);
        s.setSupportZoom(false);
        s.setBuiltInZoomControls(false);
        s.setDefaultTextEncodingName("utf-8");

        // Keep all navigation inside the WebView (no external browser).
        web.setWebViewClient(new WebViewClient());

        // Load the HTML bundled inside the APK.
        web.loadUrl("file:///android_asset/index.html");

        setContentView(web);
    }

    // Use the phone's Back button to navigate within the app if possible.
    @Override
    public void onBackPressed() {
        if (web != null && web.canGoBack()) {
            web.goBack();
        } else {
            super.onBackPressed();
        }
    }
}
GHAEOF
mkdir -p app/src/main/res/values
cat > app/src/main/res/values/strings.xml << 'GHAEOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="app_name">Budget Plan</string>
</resources>
GHAEOF
mkdir -p app/src/main/res/values
cat > app/src/main/res/values/styles.xml << 'GHAEOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="AppTheme" parent="@android:style/Theme.Material.Light.NoActionBar">
        <item name="android:windowBackground">@android:color/white</item>
        <item name="android:statusBarColor">#F3F4F2</item>
        <item name="android:windowLightStatusBar">true</item>
        <item name="android:navigationBarColor">#F3F4F2</item>
        <item name="android:windowLightNavigationBar">true</item>
    </style>
</resources>
GHAEOF
mkdir -p app/src/main/res/values
cat > app/src/main/res/values/colors.xml << 'GHAEOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#3A8A55</color>
</resources>
GHAEOF
mkdir -p app/src/main/res/drawable
cat > app/src/main/res/drawable/ic_launcher_foreground.xml << 'GHAEOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">

    <!-- Three ascending bars + a baseline, centered in the icon safe zone -->
    <path android:fillColor="#FFFFFF" android:pathData="M36,60 h11 v20 h-11 z" />
    <path android:fillColor="#FFFFFF" android:pathData="M51,48 h11 v32 h-11 z" />
    <path android:fillColor="#FFFFFF" android:pathData="M66,36 h11 v44 h-11 z" />
    <path android:fillColor="#FFFFFF" android:pathData="M33,82 h47 v4 h-47 z" />
</vector>
GHAEOF
mkdir -p app/src/main/res/mipmap-anydpi-v26
cat > app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml << 'GHAEOF'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>
GHAEOF
cp app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml
mkdir -p app/src/main/assets
HTMLSRC="index.html"
if [ ! -f "$HTMLSRC" ]; then HTMLSRC="$(ls *.html 2>/dev/null | head -n1)"; fi
if [ -z "$HTMLSRC" ] || [ ! -f "$HTMLSRC" ]; then echo "ERROR: walang .html sa repo root"; exit 1; fi
cp "$HTMLSRC" app/src/main/assets/index.html
echo "Using HTML: $HTMLSRC"
