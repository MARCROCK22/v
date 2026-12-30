struct Box[T] {
	item T
}

fn run[T](x T) {
	f := fn [T](x T) Box[T] {
		return Box[T]{x}
	}
	t := spawn f(x)
	r := t.wait()
	println(r.item)
	g := fn [T](x T) []Box[T] {
		return [Box[T]{x}]
	}
	u := spawn g(x)
	println(u.wait()[0].item)
}

fn main() {
	run(1)
	run('s')
}
