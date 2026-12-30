fn ref(p &int, q &int, second bool) &int {
	return if second { q } else { p }
}

fn pick(p &int, q &int, first bool, second bool) int {
	value := if first {
		chosen := if second {
			true
		} else {
			false
		}
		*ref(p, q, chosen)
	} else {
		0
	}
	return value
}

fn main() {
	a := 5
	b := 7
	println(pick(&a, &b, true, false))
	println(pick(&a, &b, true, true))
	println(pick(&a, &b, false, true))
}
