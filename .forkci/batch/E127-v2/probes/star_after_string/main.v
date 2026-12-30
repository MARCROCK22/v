fn get(p &int, flag bool) {
	mut name := '-'
	value := if flag {
		name = 'x'
		*p
	} else {
		100
	}
	println(name)
	println(value)
}

fn main() {
	a := 7
	get(&a, true)
	get(&a, false)
}
