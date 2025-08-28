# go_dating_task

A Flutter app that shows how to handle data from Cache And Mock Network API. Uses GetX for state management.


## How it works

The app loads data from cache at first (so it's fast), then fetches fresh data from the mock API.

**Data Handeling**: I have used GetxController for Handeling Data. At First When user comes on screen i first check when last data was saved in local storage using GetStorage Package. then if it was saved before or more before 5 minutes then i calls a mock api that get the random product data else i have used sqflite db to store and get data from local database. Also Every time mock api hits it changes/update product list in local storage.

**GetX State Management**: I used GetX because it makes reactive updates simple. The ProductListController manages the app state and automatically updates the UI when data changes.

**Caching**: Data is cached for 5 minutes. After that, it's considered stale and triggers a network refresh. And i have used Sqflite database for this.

**Delays in Data fetching**: At First when user comes i gets products from cache and shows Fetched From Cache status for 2 seconds. Then i hit mock api and it shows Fetching from Network for 2 seconds and then after 2 seconds it shows Data Fetched.# go_dating_task
