import lib

fn main() {
	b, n := lib.pair()
	println(b.value + n + lib.used())
}
