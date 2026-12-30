struct Pair {
	a [2]u16
	b u64
}

const n = u8(200)
const sum = n + n
const t = [n + n, ~n]!
const u = [[u64(n + n), 1]!, [u64(sum), 2]!]!
const v = Pair{[u16(n + n), u16(~n)]!, u64(sum)}

fn main() {
	println(t)
	println(u)
	println(v.a)
	println(v.b)
}
