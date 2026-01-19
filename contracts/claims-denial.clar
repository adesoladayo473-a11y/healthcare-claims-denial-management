(define-map denial-records
  { denial-id: uint }
  { claim-id: uint, reason: (string-ascii 100), status: (string-ascii 20), filed-date: uint }
)

(define-map root-cause-analysis
  { analysis-id: uint }
  { denial-id: uint, cause-category: (string-ascii 50), description: (string-ascii 150) }
)

(define-map appeal-cases
  { appeal-id: uint }
  { denial-id: uint, status: (string-ascii 20), filed-date: uint, decision-date: uint }
)

(define-map prevention-strategies
  { strategy-id: uint }
  { denial-category: (string-ascii 50), strategy: (string-ascii 150), effectiveness: uint }
)

(define-map denial-metrics
  { provider-principal: principal }
  { total-denials: uint, appeal-success-rate: uint, revenue-recovered: uint }
)

(define-public (log-denial
  (denial-id uint) (claim-id uint) (reason (string-ascii 100))
)
  (begin (map-set denial-records { denial-id: denial-id } { claim-id: claim-id, reason: reason, status: "open", filed-date: u0 }) (ok true))
)

(define-public (analyze-root-cause
  (analysis-id uint) (denial-id uint) (cause (string-ascii 50)) (desc (string-ascii 150))
)
  (begin (map-set root-cause-analysis { analysis-id: analysis-id } { denial-id: denial-id, cause-category: cause, description: desc }) (ok true))
)

(define-public (file-appeal (appeal-id uint) (denial-id uint))
  (begin (map-set appeal-cases { appeal-id: appeal-id } { denial-id: denial-id, status: "pending", filed-date: u0, decision-date: u0 }) (ok true))
)

(define-public (add-prevention-strategy
  (strategy-id uint) (category (string-ascii 50)) (strategy (string-ascii 150)) (effectiveness uint)
)
  (begin (map-set prevention-strategies { strategy-id: strategy-id } { denial-category: category, strategy: strategy, effectiveness: effectiveness }) (ok true))
)

(define-public (update-metrics (provider principal) (denials uint) (appeal-rate uint) (recovered uint))
  (begin (map-set denial-metrics { provider-principal: provider } { total-denials: denials, appeal-success-rate: appeal-rate, revenue-recovered: recovered }) (ok true))
)

(define-read-only (get-denial (denial-id uint)) (map-get? denial-records { denial-id: denial-id }))
(define-read-only (get-analysis (analysis-id uint)) (map-get? root-cause-analysis { analysis-id: analysis-id }))
(define-read-only (get-appeal (appeal-id uint)) (map-get? appeal-cases { appeal-id: appeal-id }))
(define-read-only (get-metrics (provider principal)) (map-get? denial-metrics { provider-principal: provider }))
