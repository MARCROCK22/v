import lib

struct Empty {}

fn main() {
	println(lib.kind(Empty{}))
	println(lib.both(Empty{}))
}
