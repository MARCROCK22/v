fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn add(first int) int {
	return first + Box{}.n
}

fn change(mut first []int) {
	first << Box{}.n
	first[0] = first[1] * 2
}

fn main() {
	println(add(99))
	mut list := [1]
	change(mut list)
	println(list[0])
}
