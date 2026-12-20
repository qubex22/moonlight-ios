//
//  KeyboardInputField.m
//  Moonlight
//
//  Created by Cameron Gutman on 12/2/22.
//  Copyright © 2022 Moonlight Game Streaming Project. All rights reserved.
//

#import "KeyboardInputField.h"

@implementation KeyboardInputField

- (UIEditingInteractionConfiguration) editingInteractionConfiguration {
    // Suppress the Undo menu that appears with a 3 finger tap
    return UIEditingInteractionConfigurationNone;
}

- (BOOL)canBecomeFocused {
    // Apps built with the iOS 26 SDK get UIKit focus navigation from game controllers.
    // The hidden text field is the only UIKit control in the stream view, so the controller's
    // select (A) button would focus and activate it, popping up the on-screen keyboard.
    // The field is only ever activated programmatically (three-finger tap), so keep it out
    // of the focus engine.
    return NO;
}

@end
