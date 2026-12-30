import other

type Item = other.Item

fn (i Item) str() string {
	return 'main item ${i.n}'
}

fn (i Item) size() int {
	return i.n * 2
}

fn (i &Item) half() int {
	return i.n / 2
}

fn keep[T](x T) T {
	return x
}

struct Box {
	item Item
}

fn main() {
	x := Item(other.item())
	list := [x]
	m := {
		'k': x
	}
	b := Box{x}
	println('${x} ${x.str()} ${x.size()} ${x.half()}')
	println('${list} ${list.str()} ${list[0].size()} ${list[0].str()}')
	println('${m} ${m.str()} ${m['k'].size()}')
	println('${b.item} ${b.item.size()} ${b.item.half()}')
	println('${keep(x).size()}')
	println(list.map(it.size()))
	println(list.map(it.str()))
	println(list.map(|i| i.size()))
	for i in list {
		println('${i} ${i.size()}')
	}
	mut y := x
	f := fn [y] () int {
		return y.size() + y.half()
	}
	println(f())
	r := &y
	println(r.size())
}
