import m

const limit = 10

fn apply(f fn (int) int) int {
	return f(1)
}

fn main() {
	println(m.get())
	println([1, 2].map(it + limit))
	println(apply(|x| x + limit))
}
