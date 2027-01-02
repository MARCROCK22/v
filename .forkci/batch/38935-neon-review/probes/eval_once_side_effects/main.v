type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

struct Counter {
mut:
	n int
}

fn (mut c Counter) next_ids() []Id {
	c.n++
	return [Id(c.n)]
}

fn (mut c Counter) next_map() map[string]Id {
	c.n++
	return {
		'k': Id(c.n)
	}
}

fn (mut c Counter) next_tags() []Tag {
	c.n++
	return [Tag('${c.n}')]
}

fn (mut c Counter) next_pair() [2]Id {
	c.n++
	return [Id(c.n), Id(c.n)]!
}

fn main() {
	mut c := Counter{}
	println(c.next_ids())
	println('${c.next_ids()}')
	println(c.next_ids().str())
	println(c.next_map())
	println('${c.next_map()}')
	println(c.next_map().str())
	println(c.next_tags())
	println('${c.next_tags()}')
	println(c.next_tags().str())
	println(c.next_pair())
	println('${c.next_pair()}')
	println(c.next_pair().str())
	println('calls=${c.n}')
}
