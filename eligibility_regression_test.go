package fixture

import "testing"

func TestEligibleAtBoundary(t *testing.T) {
	if !Eligible(10, 10) {
		t.Fatal("score equal to threshold must be eligible")
	}
}
