#import <UIKit/UIKit.h>
#import <UMoth/UMoth-Swift.h>

#if UNITY_XCODE_PROJECT_TYPE_SWIFT
#import <UnityAPI/UnityAPI-Swift.h>
#else
#import "UnityInterface.h"
#endif

void UMothBridge_RegisterUnityBridge(void) {
    
    static dispatch_once_t dispatch;
    dispatch_once(&dispatch, ^{

        [UMothUnityBridge setRootViewControllerProvider:^UIViewController * _Nullable {

#if UNITY_XCODE_PROJECT_TYPE_SWIFT
            return [[UnityPlayer shared] rootViewController];
#else
            return UnityGetGLViewController();
#endif
        }];
    });
}
