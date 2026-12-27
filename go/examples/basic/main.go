// Example: credentials come from HITECHCLOUD_EINVOICE_KEY / HITECHCLOUD_EINVOICE_SECRET.
package main

import (
	"context"
	"fmt"
	"log"

	einvoice "github.com/hitechcloudvn/hitechcloud-einvoice-sdk/go"
)

func main() {
	client, err := einvoice.NewClient(einvoice.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Account.Ping(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
