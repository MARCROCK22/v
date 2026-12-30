const n = u8(200)

struct Pair {
	a int = int(n + n)
	b int = int(~n)
}

fn main() {
	p := Pair{}
	println(p.a)
	println(p.b)
}
