fn get(p &int, n int) {
	mut calls := 0
	value := match n {
		1 {
			calls = 3
			*p
		}
		else {
			100
		}
	}
	println(calls)
	println(value)
}

fn main() {
	a := 7
	get(&a, 1)
	get(&a, 2)
}
