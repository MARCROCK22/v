struct Item {
	n int
}

fn (i Item) str() string {
	return 'item ${i.n}'
}

fn items() []Item {
	return [Item{1}]
}

fn item() Item {
	return Item{2}
}

struct Job {
	name string
	a    thread []Item
	b    thread Item
}

fn main() {
	j := Job{
		name: 'x'
		a:    spawn items()
		b:    spawn item()
	}
	println(j)
	println(j.a.wait())
	println(j.b.wait())
}
