@[heap]
struct Box {
mut:
	n    int = 3
	list []int
}

fn first(boxes []Box) &Box {
	box := boxes[0] or { Box{
		n: 7
	} }
	return &box
}

fn main() {
	boxes := [Box{
		n: 5
		list: [1, 2]
	}]
	box := first(boxes)
	other := first([]Box{})
	println('${box.n} ${box.list} ${other.n}')
}
