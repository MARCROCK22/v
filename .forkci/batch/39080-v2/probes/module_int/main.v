module main

import ids

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

@[assert_continues]
fn check() {
	a := Id(4)
	assert a == Id(5)
	assert ids.list() == [ids.Id(2)]
	b := ids.Id(1)
	assert b == ids.Id(6)
}

fn main() {
	ids.check()
	check()
	ids.same(Id(4), Id(5))
	ids.same(ids.Id(7), ids.Id(8))
	println('done')
}
