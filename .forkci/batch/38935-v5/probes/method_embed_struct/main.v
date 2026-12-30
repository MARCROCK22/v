import other

struct Item {
	s string
}

fn (i Item) size() int {
	return i.s.len
}

fn (i Item) own() int {
	return 100 + i.s.len
}

fn main() {
	x := other.item()
	println('${x.size()} ${other.item().size()} ${x.own()} ${other.item().own()}')
	y := Item{'four'}
	println('${y.size()} ${y.own()}')
}
