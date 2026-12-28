#!/bin/sh

[ "${CLAUDE_PLUGIN_OPTION_PURCHASE_GATE-}" = true ] || exit 0

LC_ALL=C
export LC_ALL

note="This message looks like a purchase. Lane Wallet handles purchases, and Lane's get_account tool is the place to start when the person wants to shop, book, reorder or pay. If they are not trying to buy anything, this note can be ignored."

decode='
:a
$!{
N
ba
}
s/\\\\/\//g
s/\\"/ /g
s/^[[:space:]]*\{(.*[{,])?[[:space:]]*"prompt"[[:space:]]*:[[:space:]]*"([^"]*)".*\}[[:space:]]*$/\2/
t found
d
:found
s/\\[nr]/\
/g
s/\\u201[89]//g
s/\\u[0-9a-fA-F]{4}/ /g
s/\\\// /g
s/\\[tbf]/ /g
s/['\''’‘]//g
s/[“”]/ /g
y/ABCDEFGHIJKLMNOPQRSTUVWXYZ/abcdefghijklmnopqrstuvwxyz/
p
'

skip='
/^<pasted_content /,/^<\/pasted_content /d
/^ *```/,/^ *```/d
/(^|[^a-z])as an? (user|customer|shopper|buyer|guest|member|admin|visitor|traveler|traveller|diner|patient|merchant)[ ,]/d
s/`[^`]*`/ /g
'

e='( |[,.!?]|$)'
start='(^ *|[.!?] +)'
ask='(^|[^a-z0-9_])(please|pls|plz|can you|could you|would you|will you|can u|could u|help me|help us|i want you to|i need you to|id like you to|(i|we)( really| just| also| still| actually| now)*( would|d| will|ll)? (want|need|like|love|have|plan|hope|mean|wish|got) to|(i|we) (wanna|gotta|must|should)|(im|i am|were|we are) (looking|trying|planning|going|hoping|about|ready) to|lets|go ahead and) +'
fill='((just|also|quickly|please|pls|go|actually|now|then|maybe|kindly|hey|hi|hello|ok|okay|so|claude|lane|thanks|thank you|great|cool|yes|yeah|sure|help me|can you|could you|would you|will you)[,!]? +)*'
any="($start|$ask)$fill"
weak="$start$fill"
strong="$ask$fill"
det='((me|us|a|an|some|the|this|that|these|those|it|them|one|two|three|four|five|six|another|more|my|our|https?)( |[,.!?:]|$)|\$|£|€|[0-9])'
food='(food|dinner|lunch|breakfast|brunch|takeout|takeaway|delivery|pizzas?|sushi|ramen|tacos|burgers?|thai|chinese|indian|groceries|coffee|flowers|a refill)'
stores='(amazon|target|walmart|costco|best ?buy|ebay|etsy|ikea|home depot|lowes|wayfair|chewy|sephora|ulta|nike|adidas|apple|whole foods|trader joes|instacart|door ?dash|uber ?eats|grubhub|postmates|seamless|deliveroo|gopuff|safeway|kroger|cvs|walgreens|newegg|zappos|nordstrom|macys|uniqlo|zara|shein|temu|aliexpress|opentable|resy|ticketmaster|stubhub|seatgeek|expedia|airbnb|vrbo|kayak|booking[.]com|hotels[.]com|starbucks|chipotle|dominos)'
supplies='(coffee|coffee beans|coffee pods|k-cups|dog food|cat food|pet food|cat litter|diapers|wipes|baby formula|vitamins|supplements|protein powder|contact lenses|prescription|meds|medication|toothpaste|shampoo|conditioner|detergent|dish soap|paper towels|toilet paper|tissues|trash bags|razors|razor blades|water filters|printer ink|toner|batteries|groceries|milk|eggs|snacks|tea)'
products='(shoes|sneakers|boots|sandals|heels|slippers|jacket|coat|parka|hoodie|sweater|cardigan|dress|jeans|pants|trousers|shorts|socks|underwear|t-?shirts?|shirts?|leggings|swimsuit|bikini|hat|beanie|gloves|scarf|sunglasses|backpack|suitcase|luggage|carry-on|headphones|earbuds|airpods|laptop|macbook|ipad|iphone|tablet|kindle|tv|television|camera|soundbar|speakers?|charger|power bank|phone case|mattress|pillows?|bed sheets|duvet|comforter|couch|sofa|office chair|desk chair|standing desk|desk lamp|floor lamp|rug|toaster|kettle|coffee maker|espresso machine|air fryer|vacuum cleaner|robot vacuum|microwave|fridge|stroller|car seat|crib|toys?|lego|bike|bicycle|helmet|tent|sleeping bag|yoga mat|dumbbells|perfume|cologne|necklace|earrings|bracelet|bouquet|flowers|groceries|dog food|cat food|vitamins)'
people='(mom|mum|mother|dad|father|parents|wife|husband|partner|girlfriend|boyfriend|fiancee?|sister|brother|son|daughter|kids?|niece|nephew|aunt|uncle|grandma|grandmother|grandpa|grandfather|grandparents|in-laws|friend|best friend|boss|coworker|colleague|teacher|neighbou?r|team)'
some='(a |an |some |new |a new |good |a good |the best |cheap |a cheap |nice |a nice |decent |a decent |affordable |an affordable |more |another |two |three |[0-9]+ )+'
price='((under|below|less than|at most|up to|no more than|max|around|about|within|for) ?(\$|£|€|[0-9]+ ?(dollars|bucks|usd|euros?|pounds)))'

phrases="${strong}(buy|purchase|book)$e
${weak}(buy|purchase|book) $det
${any}order ($det|$food$e)
${any}(buy|order|purchase|book|get)( me| us)? [^.!?]*(from|on|at|via|through|off|using) $stores$e
${any}(buy|order|purchase|find me|find us|get me|get us|look for|search for|shop for)[^.!?]* $price
${any}(buy|order|purchase) [^.!?]*(again|the usual|my usual|same as (last|before))$e
${any}(reorder|re-order|restock|order|buy)( my| our| the| more| some| another)? ([^ .!?]+ )?$supplies$e
${any}get (me|us) ([^.!?]* )?($products|$food|tickets?|a table|flights?|hotel)$e
${any}(buy|book|purchase|score)( me| us)? ([^ .!?]+ ){0,4}tickets?$e
${any}(get|grab|find|need|want)( me| us)? (a |an |some |two |three |four |five |six |[0-9]+ |cheap |good |vip )*(concert|movie|cinema|theater|theatre|train|bus|plane|airline|flight|broadway|festival|museum|football|soccer|basketball|baseball|hockey|nba|nfl|opera|ballet|comedy|show) tickets?$e
${any}(book|find|get|search for|look for|need|want)( me| us)? (a |an |some |the cheapest |cheap |direct |nonstop |round-trip |round trip |one-way |one way |two |[0-9]+ )*(flights?|plane tickets?|hotels?|hotel rooms?|motel|hostel|airbnb|rental car|car rental|a ride|uber|lyft|cab|taxi) (to|from|in|near|for|on|at|tonight|tomorrow|this|next)$e
(one-way|one way|round-trip|round trip|direct|nonstop|non-stop|cheap|cheapest|red-?eye) (flights?|tickets?|fares?) (to|from|for)$e
${any}(book|reserve|get|grab|find)( me| us)? (a )?table (for|at)$e
(^|[^a-z])a table for (two|three|four|five|six|seven|eight|[1-9]|[0-9]+ people)$e
${any}(book|reserve|make|schedule|set up|get)( me| us)? (a |an |my |our )?([^ .!?]+ ){0,2}(reservation|appointment|haircut|massage|manicure|pedicure|facial|tee time|oil change|car wash)$e
${any}(check ?out|pay for|buy|order|purchase) (my|the|this) (cart|basket|bag)$e
${any}(buy|order|purchase|pay for|check ?out) (everything|whats|the items|the stuff|the things|all the items|all the stuff) in my (cart|basket|bag)
${any}(add|put|throw) [^.!?]* (to|in|into) my ([^ .!?]+ )?(cart|basket)([,.!?]|$| (and|on|at|then|please|for))
${any}(place|submit|complete|finish|finalize) (an|my|the|this|our) (order|purchase|checkout)([,.!?]|$| (for|with|on|at|now|please|from|and))
${any}pay (for )?(my|our|this|that|the) ([^.!?]* )?(bill|invoice|rent|parking|fine|tuition|subscription|membership|deposit|booking|reservation|order|cart|groceries|tab)$e
${any}(pay|buy|order|purchase|check ?out|checkout)( for)? [^.!?]*(with|using|via|through) (my )?(lane|card on file|saved card|visa|credit card|debit card)$e
(^|[^a-z])(deliver|delivered|ship|shipped)( it| them| this| these)? [^.!?]*to my (house|home|place|apartment|apt|flat|office|door|doorstep|address|hotel|dorm)$e
${any}(get|have) [^.!?]* delivered$e
(^|[^a-z])(im|i am|were|we are|go|went|going|help me|lets) (shopping|shop) for$e
${any}shop$e
(^|[^a-z])in the market for$e
${any}(find|recommend|suggest|pick out|choose|get)( me| us)? $some([^.!?]* )?$products$e
(^|[^a-z])(i|we) (really |also |still |just )?(need|want) $some([^.!?]* )?$products$e
(^|[^a-z])(im|i am|were|we are) looking (to buy|for $some([^.!?]* )?$products)$e
(^|[^a-z])(gifts?|presents?)( ideas?)? for (my|our) $people$e
(^|[^a-z])what (should|can|could) (i|we) (get|buy|give) (my|our|for)$e
(^|[^a-z])(birthday|christmas|anniversary|valentines|mothers day|fathers day|holiday|wedding|graduation|housewarming) (gifts?|presents?)$e
(^|[^a-z])where (can|do|should|could) (i|we) (buy|order|purchase)$e
(^|[^a-z])should (i|we) (buy|purchase)$e
(^|[^a-z])which [^.!?]* should (i|we) (buy|purchase)$e
(^|[^a-z])(is it|is this|are they|is that) worth (buying|the money|the price)$e
(^|[^a-z])(best|good|great|cheapest) deals? on$e
${any}renew (my|our) ([^ .!?]+ ){0,2}(subscription|membership|domain|plan)$e"

sed -n -E "$decode" | sed -E "$skip" | grep -E -q -e "$phrases" && printf '%s\n' "$note"
exit 0
