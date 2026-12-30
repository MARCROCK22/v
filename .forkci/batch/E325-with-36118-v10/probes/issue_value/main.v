import lib

struct Empty {
	n int
}

fn main() {
	println(lib.text(Empty{ n: 3 }))
}
