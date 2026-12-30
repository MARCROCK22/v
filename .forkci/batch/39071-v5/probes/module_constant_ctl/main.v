import lib

enum Mode {
	y
	on
}

struct S {
	a lib.Mode = lib.Mode.on
	b Mode     = Mode.on
	c lib.Mode = lib.first
}

fn main() {
	mut m := lib.Mode.off
	m = lib.first
	s := S{}
	println('${m} ${int(m)} ${int(s.a)} ${int(s.b)} ${int(s.c)}')
}
