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

local playerDeck = {}
local dealerDeck = {}

local function distributeCards(deckType)
    for i = 1, 2 do
        local curcard = math.random(1, #Deck)
        table.insert(deckType, Deck[curcard])
        table.remove(Deck, curcard)
    end
    
end

distributeCards(playerDeck)
distributeCards(dealerDeck)

local function takeCard(deckType)
    local curcard = math.random(1, #Deck)
    table.insert(deckType, Deck[curcard])
    table.remove(Deck, curcard)
end

local function discardCard(deckType, card)
    for i = 1, #deckType do
        if deckType[i] == card then
            table.remove(deckType, i)
            table.insert(Deck, card)
            break
        end
    end
end

local flop = {}

local function dealFlop()
    for i = 1, 5 do
        local curcard = math.random(1, #Deck)
        table.insert(flop, Deck[curcard])
        table.remove(Deck, curcard)
    end
end

dealFlop()

for i = 1, #playerDeck do
    print(playerDeck[i])
end

print("-----------")

for i = 1, #flop do
    print(flop[i])
end

local function determineWinner(deckType1, deckType2, flopC)
    local function pair(deckType, flopC)
        local pairs = 0
        if deckType[1] == deckType[2]
            pairs += 1 
        end
        for i = 1, #deckType do
            for k = 1, #flopC do
                if deckType[i] == flopC[k] then
                    pairs = pairs + 1
                end
            end
        end 
        return pairs
    end

    local function threeOfAKind(deckType, flopC)
        local streak = 0
        local used = {}
        for i = 1, #deckType do 
            for k = 1, #flopC do
                if deckType[i] == flopC[k] and flopC[k+1] or flopC[k+2] or flopC[k+3] or flopC[k+4] then
                    streak += 1
                end
            end
        end
        return streak
    end

end