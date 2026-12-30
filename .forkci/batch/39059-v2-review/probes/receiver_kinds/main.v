type List = []int
type Table = map[string]int
type Either = int | string

enum Color {
	red
	blue
}

struct Pair[A, B] {
	a A
	b B
}

struct Holder[T] {
mut:
	item T
}

fn (l List) with[U](list ...U) string {
	return 'list ${l.len} ${U.name} ${list.len}'
}

fn (t Table) with[U](list ...U) string {
	return 'table ${t.len} ${U.name} ${list.len}'
}

fn (e Either) with[U](list ...U) string {
	return 'either ${U.name} ${list.len}'
}

fn (c Color) with[U](list ...U) string {
	return '${c} ${U.name} ${list.len}'
}

fn (h Holder[T]) pairs[U](list ...Pair[T, U]) string {
	return '${T.name} ${U.name} ${list.len}'
}

fn (mut h Holder[T]) set[U](item T, list ...U) string {
	h.item = item
	return '${h.item} ${U.name} ${list.len}'
}

fn main() {
	println(List([1, 2]).with('a'))
	println(Table({
		'a': 1
	}).with(1.5, 2.5))
	println(Either('x').with(1))
	println(Color.blue.with(true, false))
	mut h := &Holder[int]{1}
	println(h.pairs(Pair[int, string]{1, 'a'}, Pair[int, string]{2, 'b'}))
	println(h.set(5, 'a', 'b'))
	println(h.item)
}
