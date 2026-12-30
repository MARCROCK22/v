module main

import ids

type Id = string

fn (i Id) str() string {
	return 'main ${string(i)}'
}

@[assert_continues]
fn check() {
	a := Id('a')
	assert a == Id('b')
	assert ids.list() == [ids.Id(2)]
	b := ids.Id(1)
	assert b == ids.Id(6)
}

fn main() {
	ids.check()
	check()
	ids.same(Id('a'), Id('b'))
	ids.same(ids.Id(7), ids.Id(8))
	println('done')
}
