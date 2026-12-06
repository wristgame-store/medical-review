// Pure ranking and search helpers over the official directory and moderated review counts.
const validCount = record => {
  const count = Number(record.countEn);
  return Number.isInteger(count) && count >= 0 ? count : null;
};
const validRating = record => {
  const rating = Number(record.rating);
  return Number.isFinite(rating) && rating >= 1 && rating <= 5 ? rating : null;
};
export const rankMostReviewed = records => records
  .filter(record => validCount(record) !== null && validCount(record) > 0)
  .slice().sort((a, b) => validCount(b) - validCount(a));
export const rankHighestRated = records => records
  .filter(record => validCount(record) !== null && validCount(record) >= 5 && validRating(record) !== null)
  .slice().sort((a, b) => validRating(b) - validRating(a) || validCount(b) - validCount(a));
export const matchesText = (values, text) => {
  const term = text.trim().toLocaleLowerCase();
  return !term || values.some(value => typeof value === 'string' && value.toLocaleLowerCase().includes(term));
};
