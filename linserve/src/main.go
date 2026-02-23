package main

import (
	"flag"
	"fmt"
	"log"
	"net/http"
	"os"
	"path"
)

var filepath string
var port string
var help bool

func main() {
	workingDir, _ := os.Getwd()

	flag.StringVar(&filepath, "path", workingDir, "specify a file path to serve, default is working directory")
	flag.StringVar(&port, "port", ":80", "specify a port to serve on")
	flag.BoolVar(&help, "help", false, "prints helptext")
	flag.Parse()

	if help {
		PrintHelp()
		os.Exit(0)
	}

	logfile, _ := os.OpenFile(path.Join(filepath, "/linserve-log.txt"), os.O_APPEND|os.O_WRONLY|os.O_CREATE, 0644)
	log.SetOutput(logfile)

	http.HandleFunc("/", WrapServeFiles)
	fmt.Println("starting server with filepath: " + filepath + " port: " + port)
	log.Println("starting server with filepath: " + filepath + " port: " + port)
	log.Fatal(http.ListenAndServe(port, nil))
}

// Serve file and log which file we served
func WrapServeFiles(w http.ResponseWriter, r *http.Request) {
	files := http.FileServer(http.Dir(filepath))
	w.Header().Set("content-type", "text/plain")
	files.ServeHTTP(w, r)
	fmt.Println(r.URL.Path)
	log.Println(r.URL.Path)
}

func PrintHelp() {
	fmt.Println()
	fmt.Println("a simple fileserver to serve the directory the executable is in on port 80")
	fmt.Println()
	flag.Usage()
}
