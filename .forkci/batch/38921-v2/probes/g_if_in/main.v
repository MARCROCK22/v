fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

struct Rec {
	s   string
	opt ?string
}

fn (r Rec) name() string {
	return r.s
}

fn (r &Rec) pname() string {
	return r.s
}

fn (r Rec) me() &Rec {
	return &Rec{
		s: r.s + '!'
	}
}

struct Outer {
	Rec
}

interface Named {
	name() string
}

type Sum = int | string
type My = string
type Cnt = int

enum Color {
	red
	green
}

fn (c Color) label() string {
	return 'L' + c.str()
}

struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn (b Box[T]) conv[U](u U) U {
	return u
}

fn maybe[T](x T) ?T {
	return x
}

fn list[T](x T) []T {
	return [x]
}

fn show[T](x T) string {
	a := ['a', 'b']
	println(if 'a' in same(a) { 'in' } else { 'out' })
	println(need(if 'a' in same(a) { 'in' } else { 'out' }))
	s := if 'a' in same(a) { 'in' } else { 'out' }
	println(s)
	return if 'a' in same(a) { 'in' } else { 'out' }
}

fn main() {
	println(same('w'))
	println(maybe('w') or { '' })
	println(list('w')[0])
	println(show(1.5))
}
