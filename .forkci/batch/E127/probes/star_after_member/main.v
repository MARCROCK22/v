struct S {
	n int = 3
}

fn get(p &int, flag bool) {
	s := S{}
	value := if flag {
		n := s.n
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
