# Лабораторна робота №3: Python частина

# Завдання 2. Незмінне оновлення словника
def update_dict(original: dict, key, value) -> dict:
    """Створює копію словника і оновлює в ній значення."""
    new_dict = original.copy()  # Створюємо поверхневу копію (shallow copy)
    new_dict[key] = value
    return new_dict

# Завдання 3. Незмінне додавання до кортежу
def append_tuple(tpl: tuple, item) -> tuple:
    """Повертає новий кортеж з доданим елементом."""
    return tpl + (item,)  # Кортежі незмінні, оператор + створює новий

# Завдання 5. Імітація push для списку з незмінністю
def push(stack: list, item) -> list:
    """Додає елемент на початок списку, не змінюючи оригінал."""
    return [item] + stack  # Створюємо новий список

# Перевірка роботи (аналог main)
if __name__ == "__main__":
    print("--- Task 2: update_dict ---")
    d1 = {'a': 1, 'b': 2}
    d2 = update_dict(d1, 'b', 99)
    print(f"Original: {d1}")
    print(f"New:      {d2}")

    print("\n--- Task 3: append_tuple ---")
    t1 = (1, 2, 3)
    t2 = append_tuple(t1, 4)
    print(f"Original: {t1}")
    print(f"New:      {t2}")

    print("\n--- Task 5: push (immutable stack) ---")
    s1 = [3, 2, 1]
    s2 = push(s1, 4)
    print(f"Original: {s1}")
    print(f"New:      {s2}")