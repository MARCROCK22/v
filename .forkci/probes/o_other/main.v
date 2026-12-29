type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Box {
	list []Id
mut:
	cb fn () []Id = unsafe { nil }
}

fn (b Box) items() []Id {
	return b.list
}

fn Box.make() []Id {
	return [Id(3)]
}

fn box() Box {
	return Box{list: [Id(1)]}
}

interface Lister {
	items() []Id
}

fn two() ([]Id, int) {
	return [Id(4)], 1
}

fn take(f fn () []Id) {
	println(f())
	x := f()
	println(x)
}

fn list() []Id {
	return [Id(5)]
}

fn vari(x ...Id) []Id {
	println(x)
	return x
}

fn main() {
	mut b := box()
	println(b.items())
	println(box().list)
	println(box().items())
	println(Box.make())
	l := Lister(b)
	println(l.items())
	a, _ := two()
	println(a)
	println(two())
	take(list)
	b.cb = list
	println(b.cb())
	f := fn () []Id {
		return [Id(6)]
	}
	println(f())
	println(vari(1, 2))
	t := spawn list()
	println(t.wait())
	m := {'k': [Id(7)]}
	println(m.values())
	println({Id(8): 1}.keys())
	c := chan []Id{cap: 1}
	c <- [Id(9)]
	println(<-c)
	eprintln(list())
	println('${list()} ${list():20}|')
}
