struct S {
	n int
}

fn get(s &S, p &int, flag bool) &int {
	mut calls := 0
	value := if flag {
		calls = 3
		&s.n
	} else {
		p
	}
	println(calls)
	return value
}

fn main() {
	a := 7
	s := S{
		n: 8
	}
	println(*get(&s, &a, true))
	println(*get(&s, &a, false))
}
