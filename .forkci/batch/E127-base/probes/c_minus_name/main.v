fn get(p &int, flag bool) {
	mut calls := 0
	offset := 2
	value := if flag {
		calls = 5
		-offset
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
