type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Box {
	ids ?[]Id
	id  ?Id
}

@[assert_continues]
fn check(o ?[]Id, b Box) {
	if o != none {
		assert o == [Id(9)]
	}
	if b.id != none {
		assert b.id == Id(8)
	}
	if b.ids != none {
		assert b.ids == [Id(7)]
	}
}

fn main() {
	check([Id(1)], Box{[Id(2)], Id(3)})
	println('done')
}
