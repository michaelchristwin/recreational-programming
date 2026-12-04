import asynchttpserver, asyncdispatch
import strformat

proc hello(req: Request) {.async.} =
    await req.respond(Http200, "hello\n")

proc headers(req: Request) {.async.} =
    var response = ""
    for (name, value) in req.headers.pairs:
        response.add(&"{name}: {value}\n")
    await req.respond(Http200, response)

proc main() {.async.} =
    var server = newAsyncHttpServer()
    proc handler(req: Request) {.async.} =
        case req.url.path
        of "/hello":
            await hello(req)
        of "/headers":
            await headers(req)
        else:
            await req.respond(Http404,"Not Found")
    waitFor server.serve(Port(8090), handler)

waitFor main()