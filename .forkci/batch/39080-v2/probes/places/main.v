type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

const total = Id(70)

struct Box {
	id  Id
	ids []Id
	opt ?Id
}

fn next(n int) Id {
	return Id(n + 1)
}

@[assert_continues]
fn check() {
	b := Box{
		id:  Id(1)
		ids: [Id(2)]
		opt: Id(3)
	}
	assert b.id == Id(9)
	assert b.ids == [Id(9)]
	r := &b
	assert r.id == Id(9)
	assert next(1) == next(2)
	assert (b.id) == Id(8)
	assert total == Id(7)
	for i, v in b.ids {
		assert v == Id(i)
	}
	if w := b.opt {
		assert w == Id(6)
	}
	n := Id(4)
	assert -n == Id(5)
}

fn main() {
	check()
	println('done')
}
