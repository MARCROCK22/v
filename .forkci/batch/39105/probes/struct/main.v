struct Pair {
	a int
	b u64
}

const n = u8(200)
const p = Pair{int(n + n), u64(~n)}
const q = [Pair{int(n + n), 1}]!

fn main() {
	println(p.a)
	println(p.b)
	println(q[0].a)
}
