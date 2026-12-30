type Plain = int

struct Named {
	x int
}

fn (n Named) str() string {
	return 'named ${n.x}'
}

enum Color {
	red
	blue
}

@[assert_continues]
fn check() {
	a := Plain(1)
	assert a == Plain(2)
	b := [Plain(1)]
	assert b == [Plain(2)]
	c := Named{3}
	assert c == Named{4}
	d := [Named{5}]
	assert d == [Named{6}]
	s := 'x'
	assert s == 'y'
	assert [s] == ['z']
	r := `r`
	assert r == `q`
	t := true
	assert t == false
	e := Color.red
	assert e == .blue
}

fn main() {
	check()
	println('done')
}
