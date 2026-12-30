type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

@[assert_continues]
fn check() {
	a := Id(1)
	b := Id(2)
	p := &a
	q := &b
	assert *p == *q
	assert *p == Id(3)
}

fn main() {
	check()
	println('done')
}
