<?php
require 'flight/Flight.php';
require 'app/config.php';

// Controllers
require 'app/controllers/HomeController.php';
require 'app/controllers/RecettesController.php';
require 'app/controllers/DepensesController.php';

// Routes
Flight::route('/', ['HomeController', 'index']);
Flight::route('/recettes', ['RecettesController', 'index']);
Flight::route('/depenses', ['DepensesController', 'index']);

Flight::start();
