fn get(p &int, flag bool) int {
	return if flag {
		n := 3
		*p
	} else {
		100
	}
}

fn main() {
	a := 7
	println(get(&a, true))
	println(get(&a, false))
}
