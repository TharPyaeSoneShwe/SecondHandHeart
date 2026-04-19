<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\AuctionContactController;
use App\Http\Controllers\AuctionController;
use App\Http\Controllers\BidController;
use App\Http\Controllers\EmailVerificationController;
use App\Http\Controllers\ListingContactController;
use App\Http\Controllers\ListingController;
use App\Http\Controllers\ListingSoldController;
use App\Http\Controllers\MyActivityController;
use App\Http\Controllers\MyAuctionsController;
use App\Http\Controllers\PasswordResetController;
use App\Http\Controllers\ProfileController;
use Illuminate\Support\Facades\Route;

Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

Route::post('/email/verification/request', [EmailVerificationController::class, 'request']);
Route::post('/email/verification/verify', [EmailVerificationController::class, 'verify']);

Route::post('/password/forgot/request', [PasswordResetController::class, 'request']);
Route::post('/password/forgot/reset', [PasswordResetController::class, 'reset']);

Route::middleware('auth.token')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/me', [AuthController::class, 'me']);
    Route::get('/profile', [ProfileController::class, 'show']);
    Route::put('/profile', [ProfileController::class, 'update']);

    Route::post('/listings', [ListingController::class, 'store']);
    Route::get('/my/listings', [ListingController::class, 'mine']);
    Route::get('/my/listings/{id}', [ListingController::class, 'showMine']);
    Route::put('/listings/{id}', [ListingController::class, 'update']);
    Route::delete('/listings/{id}', [ListingController::class, 'destroy']);
    Route::get('/listings/{id}/contact', [ListingContactController::class, 'show']);
    Route::post('/listings/{id}/confirm-sold', [ListingSoldController::class, 'store']);
    Route::post('/listings/{id}/mark-buy-now-sold', [ListingSoldController::class, 'buyNowSold']);

    Route::post('/auctions', [AuctionController::class, 'store']);
    Route::get('/my/auctions', [MyAuctionsController::class, 'index']);
    Route::get('/my/bids', [MyActivityController::class, 'bids']);
    Route::get('/my/wins', [MyActivityController::class, 'wins']);

    Route::post('/auctions/{id}/bids', [BidController::class, 'store']);
    Route::get('/auctions/{id}/contact', [AuctionContactController::class, 'show']);
});

Route::get('/listings', [ListingController::class, 'index']);
Route::get('/listings/{id}', [ListingController::class, 'show']);

Route::get('/auctions', [AuctionController::class, 'index']);
Route::get('/auctions/{id}', [AuctionController::class, 'show']);
Route::get('/auctions/{id}/bids', [BidController::class, 'index']);
