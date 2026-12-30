fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Thing2 = int | Item

struct Outer2 {
	thing Thing2
}

fn main() {
	o := Outer2{}
	println(o.thing is int)
}
