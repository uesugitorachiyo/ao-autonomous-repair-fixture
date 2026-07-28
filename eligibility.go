package fixture

// Eligible reports whether a score satisfies the configured threshold.
func Eligible(score, threshold int) bool {
	return score >= threshold
}
