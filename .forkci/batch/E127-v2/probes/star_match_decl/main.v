fn get(p &int, flag bool) {
	mut calls := 0
	value := if flag {
		calls = match flag {
			true { 3 }
			else { 4 }
		}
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
