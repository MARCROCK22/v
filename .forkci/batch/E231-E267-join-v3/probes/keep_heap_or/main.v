@[heap]
struct Box {
mut:
	n    int = 3
	list []int
}

fn next(ch chan Box) &Box {
	box := <-ch or { Box{} }
	return &box
}

fn main() {
	ch := chan Box{cap: 1}
	ch <- Box{
		n: 5
	}
	box := next(ch)
	ch.close()
	other := next(ch)
	println('${box.n} ${other.n}')
}
