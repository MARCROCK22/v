import strings

// An enum value chosen by `if` or `match` after `==`, a mutable variable that refers to a
// struct returned as the struct, and `[]u8()` of a named array of bytes.
enum Kind {
	a
	b
	c
}

struct Node {
	kind Kind
	n    int
}

struct Point {
mut:
	n int
	s []string
}

fn Point.new(n int) &Point {
	return &Point{
		n: n
	}
}

fn plain(n int) Point {
	mut p := Point.new(n)
	p.s << 'x'
	return p
}

fn failing(n int) !Point {
	mut p := Point.new(n)
	p.n++
	if n > 5 {
		return error('big')
	}
	return p
}

fn pair(n int) (Point, int) {
	mut p := Point.new(n)
	p.n += 2
	return p, n
}

type Bytes = []u8

fn main() {
	nodes := [Node{.a, 1}, Node{.b, 2}, Node{.c, 3}]
	for i, line in ['a', 'b', 'z'] {
		println(nodes[i].kind == if line == 'a' {
			.a
		} else if line == 'b' {
			.b
		} else {
			.c
		})
		println(nodes[i].kind != if i == 0 { .b } else { .c })
		println(nodes[i].n == if i == 0 { 1 } else { 3 })
		println(nodes[i].kind == match i {
			0 { .a }
			else { .c }
		})
	}
	println(plain(4))
	println(failing(4)!)
	println(failing(6) or { Point{} })
	p, n := pair(1)
	println('${p.n} ${n}')
	mut b := strings.new_builder(4)
	b.write_string('abc')
	println([]u8(b))
	println([]u8(Bytes([u8(1), 2])))
}
