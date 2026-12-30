fn same(value string) string {
	return value
}

struct Box[T] {
	value T
	text  string = same('box')
}

type Thing = Box[int] | int

struct Outer {
	thing Thing
}

fn main() {
	o := Outer{}
	if o.thing is Box[int] {
		println('${o.thing.text} ${o.thing.value}')
	}
}
