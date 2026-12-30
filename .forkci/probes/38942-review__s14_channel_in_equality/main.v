struct V {
	n int
}

fn (a V) == (b V) bool {
	ch := chan int{cap: 1}
	ch <- a.n
	return <-ch == b.n
}

fn main() {
	println(V{1} in [V{1}])
	println(V{1} in [V{2}])
}
