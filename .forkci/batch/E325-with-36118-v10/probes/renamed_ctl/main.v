import lib

struct Void {}

fn main() {
	println(lib.kind(Void{}))
	println(lib.kind(lib.Empty{}))
}
