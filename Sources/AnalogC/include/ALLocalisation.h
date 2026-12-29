#import <Foundation/Foundation.h>

@interface ALLocalisation : NSObject
@property (nonatomic, copy) NSString * language;
@property (nonatomic, retain) NSMutableDictionary *translations;
+(ALLocalisation *)sharedInstance;
+(NSString *)stringForKey:(NSString *)key;
@end
