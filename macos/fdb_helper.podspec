Pod::Spec.new do |s|
  s.name             = 'fdb_helper'
  s.version          = '1.8.0'
  s.summary          = 'fdb_helper Flutter plugin — native tap injection and VM service extensions.'
  s.homepage         = 'https://github.com/busycats/fdb_helper'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'fdb' => 'fdb@example.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'FlutterMacOS'
  s.platform         = :osx, '10.14'
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'SWIFT_ACTIVE_COMPILATION_CONDITIONS[config=Debug]' => '$(inherited) FDB_HELPER_NATIVE_TAP_REAL',
    'SWIFT_ACTIVE_COMPILATION_CONDITIONS[config=Profile]' => '$(inherited) FDB_HELPER_NATIVE_TAP_REAL',
  }
  s.swift_version    = '5.0'
end
