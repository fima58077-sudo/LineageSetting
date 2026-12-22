#import <UIKit/UIKit.h>

// LineageSettings: visual styling for the stock iOS Settings app.
// This does not replace Apple's settings controllers or alter their functionality.

static UIColor *LSBackground(void) {
    if (@available(iOS 13.0, *)) return [UIColor secondarySystemBackgroundColor];
    return [UIColor colorWithWhite:0.96 alpha:1.0];
}

static UIColor *LSCard(void) {
    if (@available(iOS 13.0, *)) return [UIColor systemBackgroundColor];
    return UIColor.whiteColor;
}

static UIColor *LSAccent(void) {
    return [UIColor colorWithRed:0.25 green:0.43 blue:0.34 alpha:1.0];
}

%group LineageSettings

%hook PSListController
- (void)viewDidLoad {
    %orig;
    self.view.backgroundColor = LSBackground();
    if (@available(iOS 13.0, *)) {
        self.navigationController.navigationBar.prefersLargeTitles = YES;
        self.navigationController.navigationBar.tintColor = LSAccent();
    }
    if ([self respondsToSelector:@selector(table)]) {
        UITableView *table = [self valueForKey:@"table"];
        if ([table isKindOfClass:UITableView.class]) {
            table.backgroundColor = LSBackground();
            table.separatorColor = [UIColor colorWithWhite:0.55 alpha:0.18];
            table.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
        }
    }
}
%end

%hook UITableViewCell
- (void)layoutSubviews {
    %orig;
    // Only style cells while hosted by the Settings app (the plist filters the process).
    self.backgroundColor = LSCard();
    self.tintColor = LSAccent();
    if (@available(iOS 13.0, *)) {
        self.textLabel.textColor = UIColor.labelColor;
        self.detailTextLabel.textColor = UIColor.secondaryLabelColor;
    }
    self.layer.cornerRadius = 13.0;
    self.layer.masksToBounds = YES;
}
%end

%end

%ctor {
    @autoreleasepool {
        %init(LineageSettings);
    }
}
