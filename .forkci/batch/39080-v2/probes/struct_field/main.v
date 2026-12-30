type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Box {
	id Id
}

@[assert_continues]
fn check() {
	a := Box{Id(1)}
	assert a.id == Id(3)
	assert a == Box{Id(2)}
	println('done')
}

fn main() {
	check()
	println('done')
}
