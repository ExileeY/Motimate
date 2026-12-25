import Foundation

let pinMessages: [Mood: [MessageSet]] = [
    .energetic: [
        MessageSet(
            headline: "Crown's perked up!",
            subtitle: "Every leaf is tingling — I'm ripe for a wander.",
            meta: "fresh and zingy",
            footer: "Let's take this sunny mood for a spin."
        ),
        MessageSet(
            headline: "Pineapple pep!",
            subtitle: "Golden, juicy and buzzing with sunshine.",
            meta: "extra ripe",
            footer: "A walk sounds sweet — lead the way!"
        ),
        MessageSet(
            headline: "Spiky and spirited!",
            subtitle: "Rough rind, soft heart, and a whole lot of get-up-and-go.",
            meta: "ripe to go",
            footer: "Come on, let's roll out and soak up the day."
        ),
        MessageSet(
            headline: "Sun's out, fruit's out!",
            subtitle: "I've got a crown to show off and leaves to stretch.",
            meta: "bright as gold",
            footer: "One little stroll and we'll both be glowing."
        ),
        MessageSet(
            headline: "Tangy and raring!",
            subtitle: "That sweet-tart kick has me ready for anything.",
            meta: "zest level high",
            footer: "Let's wander while the day is still golden."
        ),
        MessageSet(
            headline: "Leaf me a path!",
            subtitle: "All my leaves are pointing straight out the door.",
            meta: "crown on point",
            footer: "Pick a direction — I'll bring the tropical shine."
        ),
        MessageSet(
            headline: "Brimming with juice!",
            subtitle: "Sweet, tangy and absolutely full of beans.",
            meta: "simply bursting",
            footer: "A stroll would hit the spot right now."
        ),
        MessageSet(
            headline: "Hello, golden day!",
            subtitle: "Warm, bright and ready to roll into the morning.",
            meta: "peak ripeness",
            footer: "Shall we go stretch our legs together?"
        ),
        MessageSet(
            headline: "Ripe for adventure!",
            subtitle: "Golden flesh, green crown, zero plans to sit still.",
            meta: "ready to roam",
            footer: "The day's wide open — let's step into it."
        ),
        MessageSet(
            headline: "Prickly but peppy!",
            subtitle: "A little attitude, a lot of sunshine, all set to move.",
            meta: "spiky & sunny",
            footer: "Say the word and this pineapple's out the door."
        ),
    ],
    .calm: [
        MessageSet(
            headline: "Golden and easy.",
            subtitle: "Settling into the sun like a well-ripened pineapple.",
            meta: "sun-kissed",
            footer: "Whenever you fancy a wander, I'll be here."
        ),
        MessageSet(
            headline: "Ripening slowly.",
            subtitle: "Warm rind, soft heart, nowhere to be.",
            meta: "easy pace",
            footer: "A gentle stroll later would be lovely."
        ),
        MessageSet(
            headline: "Tropical hush.",
            subtitle: "Just the sun on my leaves and a soft sway.",
            meta: "peaceful",
            footer: "Come find me when you'd like to wander."
        ),
        MessageSet(
            headline: "Juicy and content.",
            subtitle: "Full of sweetness and perfectly at ease.",
            meta: "all is well",
            footer: "A little amble whenever suits you."
        ),
        MessageSet(
            headline: "Basking nicely.",
            subtitle: "Soaking up golden light from crown to rind.",
            meta: "sun-drunk",
            footer: "We'll wander when the breeze says so."
        ),
        MessageSet(
            headline: "Sweet center.",
            subtitle: "Calm on the outside, soft and sunny inside.",
            meta: "sugar-settled",
            footer: "No hurry at all — I'm happy just to be here."
        ),
        MessageSet(
            headline: "Rind-side chill.",
            subtitle: "Leaning back with a little tang and a lot of peace.",
            meta: "laid-back",
            footer: "A slow wander sounds sweet whenever you're ready."
        ),
        MessageSet(
            headline: "Holding the sunshine.",
            subtitle: "Keeping the day's warmth right in my core.",
            meta: "warm glow",
            footer: "Let's take a quiet stroll at our own pace."
        ),
        MessageSet(
            headline: "Ripe and restful.",
            subtitle: "Nothing to prove, nothing to rush — just golden calm.",
            meta: "dreamy",
            footer: "I'll keep this sunny spot warm till we walk."
        ),
        MessageSet(
            headline: "Lazy golden hour.",
            subtitle: "A slow sway, a soft breeze, a perfectly sweet afternoon.",
            meta: "unhurried",
            footer: "When you're ready for a wander, so am I."
        ),
    ],
    .tired: [
        MessageSet(
            headline: "Wilted crown.",
            subtitle: "All that sunshine wore me out — my leaves need a lie-down.",
            meta: "sunset ready",
            footer: "Goodnight — even pineapples need their rest."
        ),
        MessageSet(
            headline: "Squeezed dry.",
            subtitle: "Not a drop left, but what a lovely day it was.",
            meta: "drained",
            footer: "Rest well — I'll be golden again by morning."
        ),
        MessageSet(
            headline: "Heavy rind.",
            subtitle: "My spikes are drooping and my eyelids are too.",
            meta: "worn out",
            footer: "Let's call it a night and start fresh tomorrow."
        ),
        MessageSet(
            headline: "Leaf me be.",
            subtitle: "Every leaf feels like it weighs a pound tonight.",
            meta: "dead tired",
            footer: "Sleep sweet — tomorrow's another sunny one."
        ),
        MessageSet(
            headline: "Tucked-in fruit.",
            subtitle: "Curling up somewhere warm and quiet for the night.",
            meta: "drifting off",
            footer: "You earned your rest too — see you at sunrise."
        ),
        MessageSet(
            headline: "Sun-soaked and sleepy.",
            subtitle: "The whole day's warmth has turned into lovely heaviness.",
            meta: "sleepy",
            footer: "Goodnight — we gave today every drop of juice."
        ),
        MessageSet(
            headline: "Tang gone quiet.",
            subtitle: "Even my zing needs a recharge tonight.",
            meta: "spent",
            footer: "Rest up — we'll be ripe and ready come morning."
        ),
        MessageSet(
            headline: "Snoozing in the shade.",
            subtitle: "The day was golden and now it's time for a nap.",
            meta: "wilted",
            footer: "Dream of sunny mornings — I'll be there."
        ),
        MessageSet(
            headline: "Crown down.",
            subtitle: "My leaves have flopped and my feet have had enough.",
            meta: "done for",
            footer: "Goodnight — save a little sunshine for tomorrow."
        ),
        MessageSet(
            headline: "Pineapple pause.",
            subtitle: "Too many steps turned this sweet fruit into jelly.",
            meta: "wobbly",
            footer: "Off to bed — brighter and juicier at dawn."
        ),
    ],
    .sad: [
        MessageSet(
            headline: "Crown drooping…",
            subtitle: "No walk yet and my leaves are hanging low.",
            meta: "needs a stroll",
            footer: "One little walk and I'll perk right back up."
        ),
        MessageSet(
            headline: "A little sour today.",
            subtitle: "The day feels grey and my juice has gone flat.",
            meta: "lonely fruit",
            footer: "Take a short stroll with me? It would sweeten everything."
        ),
        MessageSet(
            headline: "Missing our wander.",
            subtitle: "Sunny on the outside, a bit wilted on the inside.",
            meta: "no adventures",
            footer: "Even a tiny walk would bring my shine back."
        ),
    ],
]
