//
//  ViewController.m
//  RemoveDuplicateStrings
//
//  Created by Brian Mendez on 12/4/15.
//

#import "ViewController.h"

@interface ViewController ()
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    // Given an array of strings, return a new array that has removed all duplicate
    // strings from the array (without changing the order)
    // Example: ['foo', 'bar', 'baz', 'bar', 'foo'] → ['foo', 'bar', 'baz']

    NSArray *array = @[@"foo", @"bar", @"baz", @"bar", @"foo"];

    // ✅ Recommended clean solution
    NSArray *noDupesArray = [self removeDuplicatesFromArray:array];

    // ⚠️ Older / flawed attempts (kept for reference)
    // NSMutableArray *noDupesArray = [self removeDuplicatesFromArrayUsingLoop:[array mutableCopy]];
    // NSMutableArray *noDupesArray = [self removeDuplicatesFromArrayUsingDictionary:[array mutableCopy]];

    NSLog(@"%@", noDupesArray);
}

#pragma mark - ✅ Clean & Correct Solution (Preserves Order)

- (NSArray *)removeDuplicatesFromArray:(NSArray *)array {
    NSMutableArray *result = [NSMutableArray array];

    for (NSString *item in array) {
        if (![result containsObject:item]) {
            [result addObject:item];
        }
    }

    return result;
}

#pragma mark - ⚠️ Original Loop Attempt (Compiles but Incorrect Logic)

- (NSMutableArray *)removeDuplicatesFromArrayUsingLoop:(NSMutableArray *)array {
    NSMutableArray *tempArray = [[NSMutableArray alloc] init];
    NSString *marker = @"xxx";

    for (NSInteger i = 0; i < array.count; i++) {
        if ([array[i] isEqualToString:marker]) {
            continue;
        }

        for (NSInteger j = i + 1; j < array.count; j++) {
            if ([array[j] isEqualToString:array[i]]) {
                array[j] = marker;
            }
        }

        if (![array[i] isEqualToString:marker]) {
            [tempArray addObject:array[i]];
        }
    }

    return tempArray;
}

#pragma mark - ⚠️ Dictionary Attempt (Compiles but Order Not Guaranteed)

- (NSMutableArray *)removeDuplicatesFromArrayUsingDictionary:(NSMutableArray *)array {
    NSMutableDictionary *dict = [NSMutableDictionary dictionary];

    for (NSString *obj in array) {
        dict[obj] = @YES;
    }

    return [dict.allKeys mutableCopy];
}

@end
