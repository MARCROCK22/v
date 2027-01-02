type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

@[assert_continues]
fn check(o ?Id) {
	if o != none {
		assert o == Id(3)
	}
	assert (o or { Id(0) }) == Id(4)
}

fn main() {
	check(Id(1))
	println('done')
}
