;; CreativeForge: Decentralized Writing Challenge Platform
;; Contract: creative-forge
;;
;; Empowers writers through blockchain-powered creative challenges,
;; enabling transparent competition, fair rewards, and immutable attribution.

;; Error Code Registry
(define-constant ERR-UNAUTHORIZED (err u100))
(define-constant ERR-CHALLENGE-MISSING (err u101))
(define-constant ERR-CHALLENGE-EXPIRED (err u102))
(define-constant ERR-CHALLENGE-ACTIVE (err u103))
(define-constant ERR-SUBMISSION-MISSING (err u104))
(define-constant ERR-VOTING-INACTIVE (err u105))
(define-constant ERR-DUPLICATE-VOTE (err u106))
(define-constant ERR-INSUFFICIENT-FUNDS (err u107))
(define-constant ERR-INVALID-INPUT (err u108))
(define-constant ERR-SELF-INTERACTION (err u109))
(define-constant ERR-SUBMISSIONS-CLOSED (err u110))
(define-constant ERR-USER-MISSING (err u111))
(define-constant ERR-REWARDS-CLAIMED (err u112))
(define-constant ERR-NOT-WINNER (err u113))
(define-constant ERR-ALREADY-CONNECTED (err u114))

;; Platform Configuration Constants
(define-constant PLATFORM-INIT-FEE u1000000) ;; 1 STX
(define-constant MIN-CHALLENGE-DURATION u43200) ;; 12 hours
(define-constant MAX-CHALLENGE-DURATION u1051200) ;; 6 months
(define-constant PLATFORM-CUT-PERCENT u5) ;; 5% platform fee
(define-constant DEFAULT-ENTRY-FEE u100000) ;; 0.1 STX

;; Global State Management
(define-data-var platform-conductor principal tx-sender)
(define-data-var challenge-sequence uint u0)
(define-data-var submission-sequence uint u0)

;; Challenge Data Structure
(define-map forge-challenges
  uint ;; challenge-id
  {
    curator: principal,
    title: (string-ascii 100),
    description: (string-utf8 500),
    domain: (string-ascii 50),
    start-block: uint,
    end-block: uint,
    voting-end-block: uint,
    entry-fee: uint,
    total-stake: uint,
    total-rewards: uint,
    rewards-distributed: bool,
    submission-count: uint,
    vote-count: uint,
    status: (string-ascii 20)
  }
)

;; Private Utility Functions

;; Validate platform authorization
(define-private (is-platform-conductor)
  (is-eq tx-sender (var-get platform-conductor))
)

;; Calculate percentage-based fee
(define-private (calculate-percentage-fee (total-amount uint) (percentage uint))
  (/ (* total-amount percentage) u100)
)

;; Read-only Function: Retrieve Challenge Details
(define-read-only (get-challenge-details (challenge-id uint))
  (match (map-get? forge-challenges challenge-id)
    challenge (ok challenge)
    (err ERR-CHALLENGE-MISSING)
  )
)

;; Placeholder for full implementation
;; Core functions like create-challenge, submit-work, vote-submission 
;; will be added in subsequent iterations
)