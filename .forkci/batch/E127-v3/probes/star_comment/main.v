fn get(p &int, flag bool) {
	mut calls := 0
	value := if flag {
		calls = 3 // the count
		// the value
		*p
	} else {
		100
	}
	println(calls)
	println(value)
}

fn main() {
	a := 7
	get(&a, true)
	get(&a, false)
}
