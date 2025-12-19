module Lab3 where

-- Завдання 1. Незмінне оновлення елементів списку
-- Повертає новий список із заміненим елементом.
updateAt :: Int -> a -> [a] -> [a]
updateAt idx val list
    | idx < 0 || idx >= length list = list -- Якщо індекс за межами, повертаємо оригінал
    | otherwise = take idx list ++ [val] ++ drop (idx + 1) list

-- Завдання 4. Створення оновленої копії запису
-- Тип даних Person
data Person = Person { name :: String, age :: Int } deriving (Show, Eq)

-- Функція, що повертає нову "особу" зі збільшеним віком
incrementAge :: Person -> Person
incrementAge p = p { age = age p + 1 }

-- Завдання 6. Видалення елемента з незмінного списку
-- Повертає новий список без елемента за індексом.
removeAt :: Int -> [a] -> [a]
removeAt idx list
    | idx < 0 || idx >= length list = list
    | otherwise = take idx list ++ drop (idx + 1) list

-- Main для перевірки (runhaskell Lab3.hs)
main :: IO ()
main = do
    putStrLn "--- Task 1: updateAt ---"
    print $ updateAt 1 99 [10, 20, 30]
    print $ updateAt 5 7 [1, 2, 3]

    putStrLn "\n--- Task 4: incrementAge ---"
    let p = Person "Anna" 25
    print $ incrementAge p
    print p -- Перевірка, що оригінал не змінився

    putStrLn "\n--- Task 6: removeAt ---"
    print $ removeAt 1 [10, 20, 30]
    print $ removeAt 0 [1, 2, 3]