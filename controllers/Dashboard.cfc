component {

  function index() {

    return new forgecf.Layout().renderView(
      title = "Executive Dashboard",
      view = "dashboard/index",
      data = {
        openRequests = 147,
        pendingReviews = 23,
        applications = 58,
        activeUsers = 412
      }
    );

  }

}
/*

        openRequests = 147,
        pendingReviews = 23,
        applications = 58,
        activeUsers = 412

*/
