<?php

use App\Http\Controllers\PostController;
use Illuminate\Support\Facades\Route;
use Inertia\Inertia;

Route::get('/', [PostController::class, 'index'])->name('home');

Route::resource('posts', PostController::class)->except('index');

// Route::get('/', function () {
//     sleep(1);
//     return Inertia::render('Home', ['name' => 'Mike']);
// });

// Route::get('/about', function () {
//     return inertia('About/About');
// });

// Route::inertia('/', 'Home');
// Route::inertia('/about', 'About/About');

