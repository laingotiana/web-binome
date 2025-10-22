<?php
Flight::register('db', 'PDO', array(
    'mysql:host=localhost;dbname=budget2025;charset=utf8',
    'root',  // utilisateur MySQL
    ''       // mot de passe
));
