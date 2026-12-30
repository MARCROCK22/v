fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	mut first := [1, 2]
	first << Box{}.n
	println(first)
	println(first[0])
	println(first.map(it * 2))
	println(first.len)
	println(first[1..])
}
