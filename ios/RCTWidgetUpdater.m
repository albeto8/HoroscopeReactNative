#import <React/RCTBridgeModule.h>
#import <React/RCTConvert.h>

// Register the Swift class `RCTWidgetUpdater` as a React Native module
@interface RCT_EXTERN_MODULE(RCTWidgetUpdater, NSObject)

// Expose the methods to JS with proper ObjC signatures
RCT_EXTERN_METHOD(setSign:(nonnull NSString *)sign)
RCT_EXTERN_METHOD(getSign:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject)

@end
