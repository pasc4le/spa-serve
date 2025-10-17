package main

import (
	"fmt"
	"log"
	"net/http"
	"os"
	"path/filepath"
)

func IndexFileHandler(entrypoint string) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		p := filepath.Join(".", r.URL.Path)

		_, err := os.Stat(p)

		if err == nil {
			http.ServeFile(w, r, p)
			return
		}

		http.ServeFile(w, r, entrypoint)
	}
}

func main() {
	port := "8080"

	http.HandleFunc("/", IndexFileHandler("index.html"))

	fmt.Printf("✅ Server listening on http://localhost:%s\n", port)
	fmt.Println("   All non-asset requests will be redirected to index.html.")
	fmt.Println("   Press Ctrl+C to stop the server.")

	err := http.ListenAndServe(":"+port, nil)
	if err != nil {
		log.Fatalf("❌ Could not start server: %s\n", err)
	}
}
