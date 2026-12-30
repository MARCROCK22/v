import lib

struct Empty {
	n int
}

fn main() {
	println(lib.kind(Empty{ n: 3 }))
	println(lib.kind(lib.Empty{}))
}
