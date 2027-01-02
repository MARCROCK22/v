const saved = pair(3)
const next = add(saved)
const text = '${saved}'
const size = saved.len

fn pair(n int) [2]int {
	return [n, n + 1]!
}

fn add(p [2]int) [2]int {
	return [p[0] + 1, p[1] + 1]!
}

fn main() {
	println(saved)
	println(next)
	println(text)
	println(size)
}
