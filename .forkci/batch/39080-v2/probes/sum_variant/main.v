type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Val = Id | string

@[assert_continues]
fn check() {
	v := Val(Id(1))
	assert v == Val(Id(2))
	assert v == Val('s')
	if v is Id {
		assert v == Id(3)
	}
}

fn main() {
	check()
	println('done')
}
