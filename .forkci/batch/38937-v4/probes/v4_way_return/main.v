import m

fn make(size string) m.Box {
	assert size == 'p'
	return m.Box{}
}

fn main() {
	size := 'mine'
	println(make('p').s())
	println(size)
}
