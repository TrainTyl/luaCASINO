local Deck = {}

local function fillSuite(card, suite)
    for i = 1, 13 do
        table.insert(card, i .. " of " .. suite)
    end
end

local function fillDeck(card)
    for c = 1, 4 do
        if c== 1 then
            fillSuite(card, "Clubs")
        elseif c == 2 then
            fillSuite(card, "Hearts")
        elseif c == 3 then
            fillSuite(card, "Spades")
        elseif c == 4 then
            fillSuite(card, "Diamonds")
        end
    end
end

fillDeck(Deck)

for b = 1, 52 do
    print(Deck[b])
end