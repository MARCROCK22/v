struct Foo {
	a [5]i64
}

fn main() {
	mut bytes := [u8(1)]
	for mut b in bytes {
		println(sizeof(b))
	}
	mut names := ['a']
	for mut s in names {
		println(sizeof(s) == sizeof(string))
	}
	mut m := {
		'k': Foo{}
	}
	for _, mut v in m {
		println(sizeof(v))
	}
	mut grid := [[u16(1), 2, 3]!]
	for mut row in grid {
		println(sizeof(row))
	}
	mut fixed := [Foo{}]!
	for mut o in fixed {
		println(sizeof(o))
	}
}
