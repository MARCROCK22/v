import other

type Item = other.Item

fn (i Item) str() string {
	return 'main item'
}

fn (i Item) tag() string {
	return 'tag'
}

fn main() {
	x := Item(other.item())
	list := [x]
	println('${x} ${x.str()} ${x.tag()} ${list} ${list[0].tag()}')
	println(x)
	for y in list {
		println('${y} ${y.tag()}')
	}
}
