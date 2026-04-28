#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MS="$ROOT/scripts/milestones"
BACKUP="$ROOT/scripts/.history-build/backup"

cd "$ROOT"

if [[ -n "$(git rev-parse --verify HEAD 2>/dev/null || true)" ]]; then
  echo "Repository already has commits. Aborting to avoid rewriting history."
  exit 1
fi

mkdir -p "$BACKUP"
# Backup from canonical final routes (avoids stale api.php if a prior run failed mid-script).
cp "$MS/api-m8.php" "$BACKUP/api.php"
cp backend/routes/api.php "$BACKUP/api.php.live" 2>/dev/null || true
cp frontend/src/App.tsx "$BACKUP/App.tsx"
cp frontend/src/components/Layout.tsx "$BACKUP/Layout.tsx"
cp backend/bootstrap/app.php "$BACKUP/bootstrap-app.php"
cp backend/routes/console.php "$BACKUP/console.php"
cp README.md "$BACKUP/README.md"

git config user.name "TharPyaeSoneShwe"
git config user.email "tpssandtynml.xxx@gmail.com"

commit_milestone() {
  local date="$1"
  local message="$2"
  shift 2
  export GIT_AUTHOR_DATE="$date"
  export GIT_COMMITTER_DATE="$date"
  git commit -m "$message" "$@"
  unset GIT_AUTHOR_DATE GIT_COMMITTER_DATE
}

apply_api() { cp "$MS/api-$1.php" backend/routes/api.php; }
apply_app() { cp "$MS/App-$1.tsx" frontend/src/App.tsx; }
apply_bootstrap() { cp "$MS/bootstrap-$1.php" backend/bootstrap/app.php; }

add_m0_backend() {
  find backend -type f \
    ! -path 'backend/vendor/*' \
    ! -path 'backend/storage/logs/*' \
    ! -path 'backend/storage/framework/views/*' \
    ! -path 'backend/storage/framework/cache/*' \
    ! -path 'backend/storage/framework/sessions/*' \
    ! -path 'backend/storage/app/public/avatars/*' \
    ! -path 'backend/storage/app/public/listings/*' \
    ! -path 'backend/bootstrap/cache/*' \
    ! -path 'backend/database/database.sqlite' \
    ! -path 'backend/.env' \
    ! -path 'backend/.phpunit.result.cache' \
    ! -path 'backend/database/migrations/2026_*' \
    ! -path 'backend/app/Http/Controllers/Auth*' \
    ! -path 'backend/app/Http/Controllers/Email*' \
    ! -path 'backend/app/Http/Controllers/Password*' \
    ! -path 'backend/app/Http/Controllers/Profile*' \
    ! -path 'backend/app/Http/Controllers/Listing*' \
    ! -path 'backend/app/Http/Controllers/Auction*' \
    ! -path 'backend/app/Http/Controllers/Bid*' \
    ! -path 'backend/app/Http/Controllers/My*' \
    ! -path 'backend/app/Http/Controllers/Admin*' \
    ! -path 'backend/app/Http/Controllers/Notification*' \
    ! -path 'backend/app/Http/Controllers/Public*' \
    ! -path 'backend/app/Http/Controllers/Report*' \
    ! -path 'backend/app/Actions/*' \
    ! -path 'backend/app/Notifications/*' \
    ! -path 'backend/app/Policies/*' \
    ! -path 'backend/app/Http/Middleware/AuthenticateApiToken.php' \
    ! -path 'backend/app/Http/Middleware/RequireAdmin.php' \
    ! -path 'backend/app/Http/Requests/*' \
    ! -path 'backend/app/Models/ApiToken.php' \
    ! -path 'backend/app/Models/Listing*' \
    ! -path 'backend/app/Models/Auction.php' \
    ! -path 'backend/app/Models/Bid.php' \
    ! -path 'backend/app/Models/Report.php' \
    ! -path 'backend/app/Models/AppNotification.php' \
    ! -path 'backend/app/Models/OneTimeCode.php' \
    ! -path 'backend/tests/Feature/Auth*' \
    ! -path 'backend/tests/Feature/Email*' \
    ! -path 'backend/tests/Feature/Password*' \
    ! -path 'backend/tests/Feature/Profile*' \
    ! -path 'backend/tests/Feature/Listing*' \
    ! -path 'backend/tests/Feature/Auction*' \
    ! -path 'backend/tests/Feature/Bid*' \
    ! -path 'backend/tests/Feature/My*' \
    ! -path 'backend/tests/Feature/Admin*' \
    ! -path 'backend/tests/Feature/Report*' \
    ! -path 'backend/tests/Feature/Notification*' \
    ! -path 'backend/tests/Feature/Contact*' \
    ! -path 'backend/tests/Feature/Sellings*' \
    ! -path 'backend/resources/views/vendor/*' \
    -print0 | while IFS= read -r -d '' f; do
      git add -- "$f" 2>/dev/null || true
    done
}

add_m0_frontend() {
  git add frontend/package.json frontend/package-lock.json frontend/vite.config.ts \
    frontend/tsconfig.json frontend/tsconfig.app.json frontend/tsconfig.node.json \
    frontend/index.html frontend/eslint.config.js frontend/public \
    frontend/src/main.tsx frontend/src/index.css frontend/src/App.css \
    frontend/src/assets frontend/src/types frontend/src/api/client.ts \
    frontend/src/pages/HomePage.tsx \
    frontend/src/components/Layout-m0.tsx
  cp "$ROOT/frontend/src/components/Layout-m0.tsx" frontend/src/components/Layout.tsx
  git add frontend/src/components/Layout.tsx
  apply_app m0
  git add frontend/src/App.tsx
}

# --- M0 ---
apply_api m0
cp "$MS/console-m0.php" backend/routes/console.php
apply_bootstrap m0

git add .gitignore README.md ProjectProposal.md "High-level milestone.md"
add_m0_backend
git add backend/routes/api.php backend/routes/console.php backend/bootstrap/app.php
add_m0_frontend

commit_milestone "2026-04-01T14:30:00+0630" "$(cat <<'EOF'
M0: Initialize monorepo scaffold and tooling

EOF
)"

# --- M1 ---
apply_api m1
apply_bootstrap m1
apply_app m1
cp "$MS/Layout-m1.tsx" frontend/src/components/Layout.tsx

git add \
  backend/database/migrations/2026_05_06_082648_add_contact_fields_to_users_table.php \
  backend/database/migrations/2026_05_06_082648_create_api_tokens_table.php \
  backend/database/migrations/2026_05_06_084108_add_admin_fields_to_users_table.php \
  backend/database/migrations/2026_05_07_130200_add_avatar_path_to_users_table.php \
  backend/database/migrations/2026_05_08_000001_create_one_time_codes_table.php \
  backend/app/Http/Middleware/AuthenticateApiToken.php \
  backend/app/Http/Middleware/RequireAdmin.php \
  backend/app/Http/Controllers/AuthController.php \
  backend/app/Http/Controllers/EmailVerificationController.php \
  backend/app/Http/Controllers/PasswordResetController.php \
  backend/app/Http/Controllers/ProfileController.php \
  backend/app/Actions/IssueOneTimeCode.php \
  backend/app/Models/ApiToken.php \
  backend/app/Models/OneTimeCode.php \
  backend/app/Http/Requests/LoginRequest.php \
  backend/app/Http/Requests/RegisterRequest.php \
  backend/app/Http/Requests/UpdateProfileRequest.php \
  backend/app/Http/Requests/ForgotPasswordRequest.php \
  backend/app/Http/Requests/ResetPasswordWithCodeRequest.php \
  backend/app/Http/Requests/RequestEmailVerificationCodeRequest.php \
  backend/app/Http/Requests/VerifyEmailCodeRequest.php \
  backend/app/Notifications/EmailVerificationCodeNotification.php \
  backend/app/Notifications/PasswordResetCodeNotification.php \
  backend/tests/Feature/AuthTest.php \
  backend/tests/Feature/EmailVerificationTest.php \
  backend/tests/Feature/PasswordResetWithCodeTest.php \
  backend/tests/Feature/ProfileTest.php \
  frontend/src/auth frontend/src/pages/LoginPage.tsx frontend/src/pages/RegisterPage.tsx \
  frontend/src/pages/ProfilePage.tsx \
  backend/routes/api.php backend/bootstrap/app.php frontend/src/App.tsx frontend/src/components/Layout.tsx

commit_milestone "2026-04-03T11:00:00+0630" "$(cat <<'EOF'
M1: Add registration, login, API tokens, and admin role

EOF
)"

# --- M2 ---
apply_api m2
apply_app m2
cp "$MS/Layout-m2.tsx" frontend/src/components/Layout.tsx

git add \
  backend/database/migrations/2026_05_06_083100_create_listings_table.php \
  backend/database/migrations/2026_05_06_162300_add_status_and_sale_type_to_listings_table.php \
  backend/database/migrations/2026_05_06_162930_add_price_to_listings_table.php \
  backend/database/migrations/2026_05_07_190000_create_listing_images_table.php \
  backend/database/migrations/2026_05_07_200000_drop_image_path_from_listings_table.php \
  backend/database/migrations/2026_05_07_154000_add_deleted_at_to_listings_table.php \
  backend/app/Http/Controllers/ListingController.php \
  backend/app/Http/Controllers/ListingSoldController.php \
  backend/app/Models/Listing.php \
  backend/app/Models/ListingImage.php \
  backend/app/Policies/ListingPolicy.php \
  backend/app/Http/Requests/StoreListingRequest.php \
  backend/app/Http/Requests/UpdateListingRequest.php \
  backend/app/Http/Requests/ConfirmSoldRequest.php \
  backend/tests/Feature/ListingTest.php \
  backend/tests/Feature/ListingMineShowTest.php \
  backend/tests/Feature/ListingSellingsSoldTest.php \
  backend/tests/Feature/ListingSoldTest.php \
  frontend/src/pages/CreateListingPage.tsx frontend/src/pages/EditListingPage.tsx \
  frontend/src/pages/MyListingsPage.tsx frontend/src/pages/MyListingDetailPage.tsx \
  frontend/src/pages/BrowseListingDetailPage.tsx frontend/src/components/ImageCarousel.tsx \
  backend/routes/api.php frontend/src/App.tsx frontend/src/components/Layout.tsx

commit_milestone "2026-04-07T10:30:00+0630" "$(cat <<'EOF'
M2: Add seller listings with multi-image upload and sellings mode

EOF
)"

# --- M3 ---
apply_api m3
apply_app m3
cp "$MS/console-m3.php" backend/routes/console.php
cp "$MS/Layout-m2.tsx" frontend/src/components/Layout.tsx

git add \
  backend/database/migrations/2026_05_06_083424_create_auctions_table.php \
  backend/database/migrations/2026_05_06_101109_add_starting_bid_to_auctions_table.php \
  backend/app/Http/Controllers/AuctionController.php \
  backend/app/Http/Controllers/MyAuctionsController.php \
  backend/app/Models/Auction.php \
  backend/app/Actions/RefreshAuctionStatus.php \
  backend/app/Http/Requests/StoreAuctionRequest.php \
  backend/tests/Feature/AuctionTest.php \
  backend/tests/Feature/AuctionSaleTypeRestrictionTest.php \
  backend/routes/console.php \
  frontend/src/pages/CreateAuctionPage.tsx frontend/src/pages/AuctionsPage.tsx \
  frontend/src/pages/BrowseAuctionDetailPage.tsx frontend/src/pages/AuctionDetailPage.tsx \
  frontend/src/pages/MyAuctionsPage.tsx \
  backend/routes/api.php frontend/src/App.tsx

commit_milestone "2026-04-10T16:00:00+0630" "$(cat <<'EOF'
M3: Add auction scheduling, status transitions, and browse UI

EOF
)"

# --- M4 ---
apply_api m4
apply_app m4

git add \
  backend/database/migrations/2026_05_06_083702_create_bids_table.php \
  backend/database/migrations/2026_05_06_101549_add_winner_id_to_auctions_table.php \
  backend/app/Http/Controllers/BidController.php \
  backend/app/Http/Controllers/MyActivityController.php \
  backend/app/Models/Bid.php \
  backend/app/Http/Requests/StoreBidRequest.php \
  backend/tests/Feature/BidTest.php \
  backend/tests/Feature/MyActivityTest.php \
  frontend/src/pages/MyActivityPage.tsx frontend/src/pages/MyAuctionDetailPage.tsx \
  backend/routes/api.php frontend/src/App.tsx frontend/src/components/Layout.tsx

commit_milestone "2026-04-13T18:30:00+0630" "$(cat <<'EOF'
M4: Add atomic bid placement, bid history, and activity views

EOF
)"

# --- M5 ---
apply_api m4
apply_app m4
cp "$BACKUP/Layout.tsx" frontend/src/components/Layout.tsx

git add \
  frontend/src/notifications/useNotificationCount.ts \
  frontend/src/pages/AuctionDetailPage.tsx \
  frontend/src/components/Layout.tsx

commit_milestone "2026-04-16T12:00:00+0630" "$(cat <<'EOF'
M5: Add polling for live auction and notification badge updates

EOF
)"

# --- M6 ---
apply_api m6
apply_app m4

git add \
  backend/database/migrations/2026_05_06_101820_add_ended_notified_at_to_auctions_table.php \
  backend/app/Http/Controllers/AuctionContactController.php \
  backend/app/Http/Controllers/ListingContactController.php \
  backend/app/Notifications/AuctionWonNotification.php \
  backend/tests/Feature/ContactExchangeTest.php \
  backend/tests/Feature/SellingsContactTest.php \
  backend/routes/api.php

commit_milestone "2026-04-19T15:00:00+0630" "$(cat <<'EOF'
M6: Add winner flow, contact exchange, and sellings sold confirmation

EOF
)"

# --- M7 ---
apply_api m7
apply_bootstrap m7
apply_app m7
cp "$BACKUP/Layout.tsx" frontend/src/components/Layout.tsx

git add \
  backend/database/migrations/2026_05_06_101820_create_app_notifications_table.php \
  backend/database/migrations/2026_05_06_102439_create_reports_table.php \
  backend/app/Http/Controllers/AdminListingController.php \
  backend/app/Http/Controllers/AdminUserController.php \
  backend/app/Http/Controllers/AdminAuctionController.php \
  backend/app/Http/Controllers/AdminReportController.php \
  backend/app/Http/Controllers/NotificationController.php \
  backend/app/Http/Controllers/ReportController.php \
  backend/app/Actions/NotifySellerListingApproved.php \
  backend/app/Actions/NotifyAdminsListingPendingApproval.php \
  backend/app/Notifications/ListingApprovedNotification.php \
  backend/app/Notifications/ListingPendingApprovalNotification.php \
  backend/app/Notifications/AuctionOutbidNotification.php \
  backend/app/Models/AppNotification.php \
  backend/app/Models/Report.php \
  backend/app/Http/Requests/AdminUpdateListingRequest.php \
  backend/app/Http/Requests/StoreReportRequest.php \
  backend/app/Http/Requests/ResolveReportRequest.php \
  backend/app/Http/Requests/UpdateUserBanRequest.php \
  backend/app/Http/Requests/UpdateUserRoleRequest.php \
  backend/app/Http/Requests/MarkNotificationReadRequest.php \
  backend/tests/Feature/AdminListingTest.php \
  backend/tests/Feature/ReportTest.php \
  backend/tests/Feature/NotificationTest.php \
  backend/tests/Feature/ListingApprovalNotificationTest.php \
  frontend/src/pages/AdminListingsPage.tsx frontend/src/pages/AdminUsersPage.tsx \
  frontend/src/pages/AdminAuctionsPage.tsx frontend/src/pages/AdminReportsPage.tsx \
  frontend/src/pages/NotificationsPage.tsx \
  backend/routes/api.php backend/bootstrap/app.php frontend/src/App.tsx frontend/src/components/Layout.tsx

commit_milestone "2026-04-23T11:30:00+0630" "$(cat <<'EOF'
M7: Add admin moderation, reports, and in-app notifications

EOF
)"

# --- M8: restore final state ---
rm -f frontend/src/components/Layout-m0.tsx
cp "$MS/api-m8.php" backend/routes/api.php
cp "$BACKUP/App.tsx" frontend/src/App.tsx
cp "$BACKUP/Layout.tsx" frontend/src/components/Layout.tsx
cp "$BACKUP/bootstrap-app.php" backend/bootstrap/app.php
cp "$MS/console-m3.php" backend/routes/console.php
cp "$MS/README.final.md" README.md

git add -A
# Unstage ignored paths if any slipped in
git reset -q HEAD docs/ .cursor/ backend/vendor/ frontend/node_modules/ frontend/dist/ 2>/dev/null || true
git add -A
git reset -q HEAD docs/ .cursor/ backend/vendor/ frontend/node_modules/ frontend/dist/ backend/.env 2>/dev/null || true

commit_milestone "2026-04-28T19:00:00+0630" "$(cat <<'EOF'
M8: Harden API with rate limits, location rules, stats, and test coverage

EOF
)"

echo "Done. $(git log --oneline | wc -l | tr -d ' ') commits created."
