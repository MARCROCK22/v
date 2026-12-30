struct Foo {
	a [5]i64
}

struct Box {
mut:
	foo Foo
	ids [3]u16
}

fn main() {
	mut boxes := [Box{}]
	for mut b in boxes {
		println(sizeof(b.foo))
		println(sizeof(b.ids))
		println(sizeof(b.ids[0]))
	}
}
