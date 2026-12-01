#!/bin/bash
set -e
P=app/src/main
mkdir -p $P/assets $P/java/com/chem/yemen10 $P/res/values
cp index.html $P/assets/index.html
cat > settings.gradle <<'X'
pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement { repositories { google(); mavenCentral() } }
rootProject.name = "ChemBook"
include ':app'
X
cat > build.gradle <<'X'
plugins { id 'com.android.application' version '8.1.4' apply false }
X
cat > gradle.properties <<'X'
org.gradle.jvmargs=-Xmx2g
android.useAndroidX=false
X
cat > app/build.gradle <<'X'
plugins { id 'com.android.application' }
android {
    namespace 'com.chem.yemen10'
    compileSdk 34
    defaultConfig {
        applicationId 'com.chem.yemen10'
        minSdk 19
        targetSdk 34
        versionCode 1
        versionName '1.0'
    }
    compileOptions { sourceCompatibility JavaVersion.VERSION_1_8; targetCompatibility JavaVersion.VERSION_1_8 }
    buildTypes { release { minifyEnabled false } }
}
X
cat > $P/AndroidManifest.xml <<'X'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application android:label="كيمياء أول ثانوي" android:allowBackup="true" android:supportsRtl="true" android:theme="@android:style/Theme.DeviceDefault.NoActionBar">
        <activity android:name=".MainActivity" android:exported="true" android:configChanges="orientation|screenSize|keyboardHidden">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
    </application>
</manifest>
X
cat > $P/java/com/chem/yemen10/MainActivity.java <<'X'
package com.chem.yemen10;
import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
public class MainActivity extends Activity {
    private WebView w;
    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        w = new WebView(this);
        setContentView(w);
        WebSettings s = w.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        w.setWebViewClient(new WebViewClient() {
            @Override public boolean shouldOverrideUrlLoading(WebView v, String u) {
                if (u.startsWith("file:")) { return false; }
                try { startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(u))); } catch (Exception e) { }
                return true;
            }
        });
        w.loadUrl("file:///android_asset/index.html");
    }
    @Override public void onBackPressed() {
        if (w.canGoBack()) { w.goBack(); } else { super.onBackPressed(); }
    }
}
X
