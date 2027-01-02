// A parenthesis on a new line begins a statement or the value of a block, and calls nothing.
enum Kind {
	one
	two
}

fn chain(x int) !(int, string) {
	return x, 'a'
}

fn main() {
	v3 := true
	c := if v3 {
		mut k := Kind.one
		k = .two
		(!v3)
	} else {
		true
	}
	println(c)
	d := if v3 {
		a, b := chain(3) or { 1, err.msg() }
		(a + b.len)
	} else {
		1
	}
	println(d)
	mut l := [3, 1, 2]
	e := if v3 {
		l.sort(a < b)
		(l[0] + 1)
	} else {
		2
	}
	println(e)
	f := if v3 {
		l.insert(l.len / 2, 9)
		(l[1] + 1)
	} else {
		2
	}
	println(f)
}
