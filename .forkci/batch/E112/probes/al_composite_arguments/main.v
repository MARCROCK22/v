struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](t T, u U) string {
	return '${h.value}|${t}|${u}'
}

fn (h Holder[T]) with[U](u U) Holder[U] {
	return Holder[U]{u}
}

fn (h &Holder[T]) by_ref[U](u U) string {
	return '${h.value}&${u}'
}

fn (mut h Holder[T]) set[U](value T, u U) string {
	h.value = value
	return '${h.value}=${u}'
}

struct Point {
	n int
}

type Id = int
type Lists = Holder[[]string]
type Maps = Holder[map[string]int]
type Points = Holder[Point]
type Ids = Holder[Id]
type Nested = Holder[Holder[int]]

fn main() {
	l := Lists{['a']}
	f := l.names[int]
	println(f(1))
	println(f(1) == l.names[int](1))
	s := Maps{{
		'a': 1
	}}
	g := s.names[[]int]
	println(g([1]) == s.names[[]int]([1]))
	q := Points{Point{1}}
	h := q.names[Point]
	println(h(Point{2}))
	i := Ids{Id(1)}
	k := i.names[Id]
	println(k(Id(2)) == i.names[Id](Id(2)))
	n := Nested{Holder[int]{1}}
	o := n.names[int]
	println(o(1) == n.names[int](1))
}
