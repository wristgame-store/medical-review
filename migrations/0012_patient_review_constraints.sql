-- Prevent duplicate reviews even if simultaneous requests bypass the API pre-check.
-- Existing reviews are retained; these indexes only enforce future uniqueness.
CREATE UNIQUE INDEX IF NOT EXISTS uq_reviews_user_doctor
ON reviews(user_id, doctor_id)
WHERE user_id IS NOT NULL AND doctor_id IS NOT NULL;

CREATE UNIQUE INDEX IF NOT EXISTS uq_reviews_user_hospital
ON reviews(user_id, hospital_id)
WHERE user_id IS NOT NULL AND hospital_id IS NOT NULL;
