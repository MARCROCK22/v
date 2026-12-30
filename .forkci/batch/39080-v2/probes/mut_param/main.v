type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

@[assert_continues]
fn check(mut l []Id) {
	l << Id(3)
	assert l == [Id(1)]
}

fn main() {
	mut l := [Id(2)]
	check(mut l)
	println('done')
}
