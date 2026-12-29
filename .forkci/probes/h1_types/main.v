module main

import lib

struct Vec[T] {
mut:
	x T
	y T
}

fn (a Vec[T]) + (b Vec[T]) Vec[T] {
	return Vec[T]{a.x + b.x, a.y + b.y}
}

fn (a Vec[T]) == (b Vec[T]) bool {
	return a.x == b.x && a.y == b.y
}

fn (a Vec[T]) < (b Vec[T]) bool {
	return a.x < b.x
}

fn (a Vec[T]) [] (i int) T {
	return if i == 0 { a.x } else { a.y }
}

fn (mut a Vec[T]) []= (i int, v T) {
	if i == 0 {
		a.x = v
	} else {
		a.y = v
	}
}

fn (a &Vec[T]) unused_ref() &T {
	return &a.x
}

fn (a Vec[T]) no_t_in_signature() int {
	return 1
}

fn (a Vec[T]) unused_no_t_in_signature() int {
	return 2
}

fn Vec.zero[T]() Vec[T] {
	return Vec[T]{}
}

fn Vec.unused_zero[T]() int {
	return sizeof(T)
}

type IntVec = Vec[int]

fn (v IntVec) total() int {
	return v.x + v.y
}

interface Stack[T] {
	len() int
mut:
	push(x T)
}

struct List[T] {
mut:
	items []T
}

fn (l List[T]) len() int {
	return l.items.len
}

fn (mut l List[T]) push(x T) {
	l.items << x
}

fn (l List[T]) unused_map[U](f fn (T) U) []U {
	return l.items.map(f(it))
}

fn (l List[T]) mapped[U](f fn (T) U) []U {
	mut r := []U{}
	for i in l.items {
		r << f(i)
	}
	return r
}

fn fields[T](x T) []string {
	mut r := []string{}
	$for f in T.fields {
		v := x.$(f.name)
		r << '${f.name}=${v}'
	}
	return r
}

fn unused[T, U](x T, y U) (T, U) {
	return x, y
}

fn unused_no_arg[T]() string {
	return T.name
}

fn pushes(mut s Stack[int]) int {
	s.push(3)
	return s.len()
}

struct T1 {
	a int
	b string
}

fn main() {
	mut v := Vec[int]{1, 2} + Vec[int]{3, 4}
	println('${v.x} ${v.y} ${v == Vec[int]{4, 6}} ${v < Vec[int]{9, 0}} ${v[1]}')
	v[0] = 10
	println(v[0])
	println(v.no_t_in_signature())
	println(Vec.zero[f64]().x)
	println(IntVec(v).total())
	mut l := List[int]{}
	println(pushes(mut l))
	println(l.mapped(fn (i int) string {
		return 'n${i}'
	}))
	println(fields(T1{1, 'z'}))
	mut c := lib.new_cache[string, int]()
	c.set('k', 5)
	println(c.get('k') or { 0 })
	println(c.generic())
	println(lib.Pair.of(1, 'b').swap().a)
}
