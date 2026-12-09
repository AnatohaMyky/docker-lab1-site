CREATE TABLE IF NOT EXISTS fedora_editions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    desktop_env VARCHAR(100) NOT NULL,
    target_use VARCHAR(200) NOT NULL
);

INSERT INTO fedora_editions (name, desktop_env, target_use) VALUES
('Fedora Workstation', 'GNOME', 'Робоча станція для розробників та повсякденної роботи'),
('Fedora KDE Plasma Desktop', 'KDE Plasma', 'Класичний десктоп із гнучким налаштуванням інтерфейсу'),
('Fedora Server', 'Без GUI (CLI / Cockpit)', 'Серверна інфраструктура та контейнеризовані сервіси'),
('Fedora CoreOS', 'Атомарна ОС (CLI)', 'Автоматизоване розгортання контейнерів у кластерах'); 