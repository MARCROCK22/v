fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Maybe[T] = Item | T

struct Outer {
	m Maybe[int]
}

fn main() {
	println(same('used'))
	o := Outer{}
	if o.m is Item {
		println(o.m.text)
	} else {
		println('other')
	}
}
