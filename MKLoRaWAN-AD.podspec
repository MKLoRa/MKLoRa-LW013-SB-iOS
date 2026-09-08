#
# Be sure to run `pod lib lint MKLoRaWAN-AD.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'MKLoRaWAN-AD'
  s.version          = '0.0.2'
  s.summary          = 'A short description of MKLoRaWAN-AD.'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'https://github.com/lovexiaoxia/MKLoRaWAN-AD'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKLoRaWAN-AD.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '18.0'
  
  s.resource_bundles = {
    'MKLoRaWAN-AD' => ['MKLoRaWAN-AD/Assets/*.png']
  }
  
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKLoRaWAN-AD/Classes/CTMediator/**/*.{h,m}'
    
    ss.dependency 'MKBaseModuleLibrary'
    
    ss.dependency 'CTMediator'
  end
  
  s.subspec 'DatabaseManager' do |ss|
    
    ss.source_files = 'MKLoRaWAN-AD/Classes/DatabaseManager/**/*.{h,m}'
    
    ss.dependency 'MKBaseModuleLibrary'
    
    ss.dependency 'FMDB'
  end
  
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKLoRaWAN-AD/Classes/SDK/**/*.{h,m}'
    
    ss.dependency 'MKBaseBleModule'
  end
  
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKLoRaWAN-AD/Classes/Target/**/*.{h,m}'
    
    ss.dependency 'MKLoRaWAN-AD/Functions'
  end
  
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKLoRaWAN-AD/Classes/ConnectModule/**/*.{h,m}'
    
    ss.dependency 'MKLoRaWAN-AD/SDK'
    
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  s.subspec 'Expand' do |ss|
    ss.source_files = 'MKLoRaWAN-AD/Classes/Expand/**/*.{h,m}'
    
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
  end
  
  s.subspec 'Functions' do |ss|
    
    ss.source_files = 'MKLoRaWAN-AD/Classes/Functions/**/*.{h,m}'
    
    ss.dependency 'MKLoRaWAN-AD/SDK'
    ss.dependency 'MKLoRaWAN-AD/DatabaseManager'
    ss.dependency 'MKLoRaWAN-AD/CTMediator'
    ss.dependency 'MKLoRaWAN-AD/ConnectModule'
    ss.dependency 'MKLoRaWAN-AD/Expand'
    
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'NordicDFU', '4.16.0'
    ss.dependency 'MKIotDMApp/LoginManager'
  end
  
end
