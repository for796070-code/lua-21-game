os.execute("chcp 65001 > nul")

math.randomseed(os.time())
local chips=100
while chips>0 do
    print("ваши фишки"..chips)
    print("сколько ставишь")
    local bet=tonumber(io.read())
    if not bet or bet <=0 or bet>chips then
        print("не верная ставка")
    else
        local player=math.random(2,11)
        local bot=math.random(2,11) + math.random(2,11)
        while player <21 do
            print(("Твои очки: " .. player .. " | Взять карту (1) или хватит (2)?"))
            local choice=io.read()
            if choice=="1" then
                local card=math.random(2,11)
                player=player+card
                print("выпала карта "..card.."теперь у тебя:"..player)
                else
                    break
                end
                end
if player> 21 then
    print("перебор!"..bet.."фишек")
   chips=chips-bet
   else
     print("\nХод бота (у него " .. bot .. ")...")
     while bot <17 do
        bot=bot+math.random(2,11)
     end
     print("итог бота"..bot)
     if bot >21 or player>bot then
        print("ты выиграл"..bet.."фишек")
        chips=chips+bet
     elseif player< bot then 
              print("ПРОИГРЫШ! Бот оказался ближе к 21.")
              chips=chips-bet
              else
                print("НИЧЬЯ! Фишки остаются при тебе.")
              end
              end
              end
              end
print("\nФишки закончились! Игра окончена.")
