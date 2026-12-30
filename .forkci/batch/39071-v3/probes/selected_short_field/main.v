import lib

enum Level {
	high
	low
}

fn main() {
	b := lib.Box[int]{}
	println(b.l)
}
