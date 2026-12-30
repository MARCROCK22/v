type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn ids() []Id {
	return [Id(1), Id(2)]
}

fn main() {
	ch := chan []Id{cap: 2}
	ch <- ids()
	ch <- ids()
	println(<-ch)
	x := <-ch
	println(x)
	t := spawn ids()
	println(t.wait())
}
