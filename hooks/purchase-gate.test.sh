#!/bin/sh

cd "$(dirname "$0")" || exit 1

note="This message looks like a purchase. Lane Wallet handles purchases, and Lane's get_account tool is the place to start when the person wants to shop, book, reorder or pay. If they are not trying to buy anything, this note can be ignored."
head='{"session_id":"9f1c","transcript_path":"/Users/me/.claude/projects/-Users-me-buy-me-socks/9f1c.jsonl","cwd":"/Users/me/i want to buy a thing","prompt_id":"a1","permission_mode":"default","hook_event_name":"UserPromptSubmit","prompt":"'
tail='"}'
passed=0
failed=0

run() {
	expect=$1 input=$2 gate=$3
	if [ "$gate" = unset ]; then
		out=$(printf '%s' "$input" | (unset CLAUDE_PLUGIN_OPTION_PURCHASE_GATE; sh ./purchase-gate.sh) 2>&1)
	else
		out=$(printf '%s' "$input" | CLAUDE_PLUGIN_OPTION_PURCHASE_GATE=$gate sh ./purchase-gate.sh 2>&1)
	fi
	code=$?
	case $expect in
	fire) want=$note ;;
	quiet) want= ;;
	esac
	if [ "$code" -eq 0 ] && [ "$out" = "$want" ]; then
		passed=$((passed + 1))
	else
		failed=$((failed + 1))
		printf 'FAIL want %s, gate=%s, exit %s: %s\n  got: %s\n' "$expect" "$gate" "$code" "$input" "$out"
	fi
}

while IFS= read -r row; do
	case $row in '' | '#'*) continue ;; esac
	run "${row%% *}" "$head${row#* }$tail
" true
done <<'TABLE'
# Prompt text is written as it appears inside the JSON "prompt" string.
fire Buy me a pack of AA batteries
fire Hey Claude, can you buy me running shoes under $120?
fire I want to buy \"AirPods Pro\" from Best Buy
fire I’d like to order a large pizza from Domino’s
fire Please order more coffee pods, we're almost out
fire Reorder my usual dog food
fire Order the same detergent as last time
fire Book me a flight to Tokyo next Friday
fire Find me a hotel in Lisbon for two nights
fire Book a table for 4 at Nopa tonight
fire Can you make a dinner reservation for Saturday?
fire Schedule a haircut for Thursday afternoon
fire Get me two tickets to the Warriors game
fire Buy 2 concert tickets for Saturday
fire Order groceries and have them delivered to my apartment
fire Can you get dinner delivered tonight?
fire Check out my cart on Amazon
fire Pay for everything in my cart
fire Please place an order for the items in my basket
fire I'm shopping for a new couch
fire What should I get my dad for his birthday?
fire Help me find a good standing desk under $500
fire I need new running shoes
fire Renew my Netflix subscription
fire BUY ME A COFFEE GRINDER
fire Fix the build first.\nThen buy me a phone charger
fire 🙂 can you buy this for me? https://example.com/p/123
fire Can you buy the \"Moka pot\" I mentioned?
fire Ich bin müde. Can you order me some ramen?
quiet Reply ok
quiet git checkout main
quiet SELECT * FROM users ORDER BY created_at DESC
quiet order by created_at, then paginate
quiet The checkout page is broken on Safari
quiet Add a Buy button to the product card
quiet Rename book.ts to books.ts
quiet Open src/book.ts and fix the types
quiet We should pay down tech debt in the payments module
quiet Add an index on the purchase_orders table
quiet Renew the TLS cert in terraform
quiet Ship this
quiet Fix the shopping cart reducer
quiet Write a Playwright test that adds an item to the cart and checks out
quiet Refactor the BuyNowButton component
quiet Why does placeOrder() throw when the cart is empty?
quiet Reorder the imports alphabetically
quiet Can you reorder these columns so price comes first?
quiet Sort the orders by total and show the top 10
quiet The booking flow returns a 500 when the hotel is sold out
quiet Implement GET /api/flights?from=SFO&to=NYC
quiet Add a ticket price column to the events table
quiet Move the tickets for sprint 42 to Done in Linear
quiet Create a migration for the reservations table
quiet Mock the Stripe checkout session in the cart tests
quiet Add a 'Buy me a coffee' badge to the README
quiet As a user, I want to buy a product so that I can track my order
quiet Run `npm run buy-flow` and paste the output
quiet Here is the log:\n```\nINFO please buy me socks\n```\nWhy is it slow?
quiet Get me the logs from the order service
quiet Find me the file where we place orders
quiet Purchase history page crashes on load
quiet Buy flow is broken on mobile
quiet Pay attention to the order of middleware
quiet Make the checkout button blue
quiet Deliver the build artifacts to the S3 bucket
quiet We need a table for storing sessions
quiet Users who buy tickets should get a confirmation email
quiet Fix the \"add to cart\" animation
quiet Order model needs a status enum
quiet Ich möchte den Build reparieren 🙂
TABLE

while IFS= read -r row; do
	case $row in '' | '#'*) continue ;; esac
	run "${row%% *}" "${row#* }
" true
done <<'TABLE'
# Whole hook input, for cases about the JSON itself.
fire {"session_id":"9f1c","prompt":"buy me socks","session_title":"x","attachments":[]}
fire {"session_id":"9f1c","prompt" : "buy me socks"}
quiet {"session_id":"9f1c","cwd":"/Users/me/buy me socks","prompt":"fix the build"}
quiet {"session_id":"9f1c","cwd":"/x/\",\"prompt\":\"buy me socks","prompt":"fix the build"}
quiet {"session_id":"9f1c","prompt":"fix the build","cwd":"/x/\",\"prompt\":\"buy me socks"}
quiet {"session_id":"9f1c","prompt":"fix the build","session_title":"buy me socks"}
quiet {"session_id":"9f1c","cwd":"/Users/me/buy me socks"}
quiet {"session_id":"9f1c","prompt":""}
quiet {"session_id":"9f1c","prompt":"buy me socks"
quiet {"session_id":"9f1c","prompt":"buy me socks}
quiet {"session_id":"9f1c","prompt": buy me socks}
quiet ["buy me socks"]
quiet buy me socks
TABLE

run fire '{
  "session_id": "9f1c",
  "cwd": "/Users/me/i want to buy a thing",
  "prompt": "buy me socks"
}
' true
run quiet '' true

for gate in unset false TRUE 1 yes; do
	run quiet '{"session_id":"9f1c","prompt":"buy me socks"}
' "$gate"
done

printf '%s passed, %s failed\n' "$passed" "$failed"
[ "$failed" -eq 0 ]
