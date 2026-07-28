package fixture

import "testing"

func TestEligibleOutsideBoundary(t *testing.T) {
	if !Eligible(11, 10) {
		t.Fatal("score above threshold must be eligible")
	}
	if Eligible(9, 10) {
		t.Fatal("score below threshold must not be eligible")
	}
}
