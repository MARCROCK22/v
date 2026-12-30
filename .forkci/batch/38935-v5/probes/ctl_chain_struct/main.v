import other

type Mid = other.Item

type Item = Mid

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
