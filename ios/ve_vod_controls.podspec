#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint ve_vod_controls.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 've_vod_controls'
  s.version          = '1.1.6'
  s.summary          = 'A video player encapsulated based on ve_vod plug-in, with controller and basic operations.'
  s.description      = <<-DESC
A video player encapsulated based on ve_vod plug-in, with controller and basic operations.
                       DESC
  s.homepage         = 'https://github.com/LeoLi-Byte'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'LeoLi-Byte' => 'sdgrlwh@163.com' }
  s.source           = { :path => '.' }
  s.source_files = 've_vod_controls/Sources/ve_vod_controls/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  # If your plugin requires a privacy manifest, for example if it uses any
  # required reason APIs, update the PrivacyInfo.xcprivacy file to describe your
  # plugin's privacy impact, and then uncomment this line. For more information,
  # see https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
  s.resource_bundles = {'ve_vod_controls_privacy' => ['ve_vod_controls/Sources/ve_vod_controls/PrivacyInfo.xcprivacy']}
end
