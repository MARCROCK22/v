const d = unsafe { [3, 1, 2].filter(it > 1).map(it + 1) }

fn main() {
	println(d[0] * 10 + d[1])
}
