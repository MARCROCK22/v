type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

@[assert_continues]
fn check() {
	m := {
		'a': Id(1)
	}
	n := {
		'a': Id(2)
	}
	assert m == n
	f := [Id(1), Id(2)]!
	g := [Id(1), Id(3)]!
	assert f == g
	o := ?Id(Id(4))
	p := ?Id(none)
	assert o == p
	l := [[Id(1)], [Id(2)]]
	assert l == [[Id(3)]]
	k := {
		Id(1): 'x'
	}
	j := {
		Id(2): 'y'
	}
	assert k == j
	e := []Id{}
	assert e == [Id(5)]
	mut s := [Id(6)]
	s << Id(7)
	assert s == e
	assert s[0] == s[1]
	assert s[1..] == s[..1]
}

fn main() {
	check()
	println('done')
}
