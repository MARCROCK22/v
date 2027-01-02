import arrays

// Attributes of struct fields, maps of rows of numbers, and a module with generic functions whose
// signatures have no representation yet and that the program does not call.
struct Inner {
	a int = 3
}

struct Entry {
	kind int
	name string  @[skip]
	in   Inner   @[json: 'inner'; raw]
	part ?string @[sql: 'text'; unique]
	b    int     @[json: b; required]
}

const classes = {
	'digit': [[u8(`0`), `9`]]
	'hex':   [[u8(`0`), `9`], [u8(`a`), `f`]]
}

const rows = {
	'a': [[1, 2], [3]]
}

fn within(class string, c u8) bool {
	for range in classes[class] {
		if c >= range[0] && c <= range[1] {
			return true
		}
	}
	return false
}

fn main() {
	e := Entry{
		kind: 1
		name: 'n'
		b:    4
	}
	println(e.name + e.b.str() + e.in.a.str())
	println(e.part == none)
	println([within('digit', `5`), within('digit', `b`), within('hex', `b`), within('none', `b`)])
	println(rows['a'])
	println(rows)
	m := {
		'x': [[u8(1)], []u8{}]
	}
	println(m['x'].len)
	println(arrays.sum([1, 2, 3]) or { 0 })
	println(arrays.max([1, 7, 3]) or { 0 })
}
