type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

@[assert_continues]
fn check(o ?Tag) {
	if o != none {
		assert o == Tag('b')
	}
	if v := o {
		assert v == Tag('c')
	}
}

fn main() {
	check(Tag('a'))
	println('done')
}
