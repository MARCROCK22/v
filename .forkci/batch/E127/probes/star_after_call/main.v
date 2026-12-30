fn three() int {
	return 3
}

fn get(p &int, flag bool) {
	
	value := if flag {
		n := three()
		*p
	} else {
		100
	}
	
	println(value)
}

fn main() {
	a := 7
	get(&a, true)
	get(&a, false)
}
