import other

type Item = int

fn (i Item) size() int {
	return int(i)
}

fn (i Item) own() int {
	return 100 + int(i)
}

fn main() {
	x := other.item()
	println('${x.size()} ${other.item().size()} ${x.own()} ${other.item().own()}')
	y := Item(4)
	println('${y.size()} ${y.own()}')
}
