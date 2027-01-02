type Num = int

fn (n Num) str() string {
	return 'num ${int(n)}'
}

fn (a Num) + (b Num) Num {
	return Num(int(a) + int(b))
}

@[assert_continues]
fn check() {
	a := Num(1)
	assert a == Num(2)
	assert a > Num(3)
	assert a + Num(1) == Num(5)
}

fn main() {
	check()
	println('done')
}
