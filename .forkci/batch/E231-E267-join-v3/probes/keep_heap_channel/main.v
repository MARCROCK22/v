@[heap]
struct Box {
mut:
	n    int = 3
	list []int
}

fn next(ch chan Box) &Box {
	if box := <-ch {
		return &box
	}
	return &Box{}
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
