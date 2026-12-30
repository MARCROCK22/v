struct Item {
	n int
}

fn strings() []string {
	return ['a', 'b']
}

fn items() []Item {
	return [Item{1}, Item{2}]
}

fn start_strings() thread []string {
	return spawn strings()
}

fn start_items() thread []Item {
	return spawn items()
}

fn wait_for[T](t thread []T) []T {
	return t.wait()
}

fn first[T](t thread []T) T {
	list := t.wait()
	return list[0]
}

fn main() {
	println(wait_for(start_strings()))
	println(wait_for(start_items()).len)
	println(first(start_items()).n)
	t := start_strings()
	println(first(t))
}
