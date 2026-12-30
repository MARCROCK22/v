fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn apply(f fn (int) int) int {
	return f(4)
}

fn main() {
	first := 99
	add := fn [first] () int {
		return first + Box{}.n
	}
	println(add())
	mut second := 1
	other := fn [mut second] (first int) int {
		second++
		return first * Box{}.n * second / 2
	}
	println(other(3))
	println(apply(|first| first * Box{}.n))
}
