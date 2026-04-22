# carbon_intensity_dashboard

- Testing done on an iOS simulator

## Decisions made

- Used clean architecture to abstract code
- Used cubits for state management to allow for clean states but full bloc not required as events aren't needed. 
- Used 5 minute refreshes as the data is at 30 minute intervals so didn't feel the need for more often.


## Assumptions made

- If the data comes back, all the fields are always there except for actual, the ints are always ints, the dates are always correct dates. 
- 500 is a sensible maximum for the intensity indicator 


## Things to think about if I had more time
- Should the loaders be separate for each widget depending on how quickly they load
- Different types of errors/error ui
- Moving constants, themes etc into a separate file
- TESTS! 
- Unit tests for cubits/repositories if necessary
- Widget/golden tests for UI
- Animate loading
- Timer when app is in the background
- Sometimes the actual data comes back as null - what to do in this situation
- Timezones
- Add the forecast data to the graph
- Change the icons
- Proper logging
