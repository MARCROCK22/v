fn get(p &int, flag bool) int {
	n := if flag { 1 } else { 2 }
	println(n)
	r := if n != 0 {
		m := if flag { 3 } else { 4 }
		*p
	} else {
		0
	}
	return r
}

fn main() {
	a := 7
	println(get(&a, true))
	println(get(&a, false))
}
