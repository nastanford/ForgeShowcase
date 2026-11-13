component
{

  /**
   * Runs a request through middleware in order. Each middleware has
   *   function handle(required req, required next) { ...; return next(req); }
   * and may stop early by returning its own response, or change the response on the way out.
   */
  function init(array middleware = [])
  {
    variables.middleware = arguments.middleware;
    return this;
  }

  function process(required any req, required any destination, numeric position = 1)
  {
    if (arguments.position > arrayLen(variables.middleware))
    {
      return arguments.destination(arguments.req);
    }

    var pipeline = this;
    var destination = arguments.destination;
    var nextPosition = arguments.position + 1;

    return variables.middleware[arguments.position].handle(arguments.req, function (nextReq)
    {
      return pipeline.process(nextReq, destination, nextPosition);
    });
  }

}
