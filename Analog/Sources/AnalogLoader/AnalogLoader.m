//
//  AnalogLoader.m
//  Analog
//

#import <AnalogTweak.h>

__attribute__((constructor)) static void init() {
    [AnalogTweak setup];
}
