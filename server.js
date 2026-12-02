// REQUIRES
const express = require("express");
const app = express();
//const app = require("express")();
app.use(express.json());

const fs = require("fs");


// just like a simple web server like Apache web server
// we are mapping file system paths to the app's virtual paths
app.use("/js", express.static("./public/js"));
app.use("/svg", express.static("./public/svg"));
app.use("/css", express.static("./public/css"));
app.use("/img", express.static("./public/img"));


app.get("/", function (req, res) {
    let doc = fs.readFileSync("./app/html/index.html", "utf8");
    res.send(doc);
});

app.get("/langs_popularity", (req, res) => {
    let doc = fs.readFileSync("./app/data/languages_by_popularity.json")
    res.setHeader("Content-Type", "application/json")
    res.send(doc)
})

app.get("/langs_difficulty", (req, res) => {
    let doc = fs.readFileSync("./app/data/languages_by_difficulty.html")
    res.setHeader("Content-Type", "application/html")
    res.send(doc)
})

// for page not found (i.e., 404)
app.use(function (req, res, next) {
    // this could be a separate file too - but you'd have to make sure that you have the path
    // correct, otherewise, you'd get a 404 on the 404 (actually a 500 on the 404)
    res.status(404).send("<html><head><title>Page not found!</title></head><body><p>Nothing here.</p></body></html>");
});

// RUN SERVER
let port = 8000;
app.listen(port, function () {
    console.log("Assignment 05 listening on port " + port + "!");
});
