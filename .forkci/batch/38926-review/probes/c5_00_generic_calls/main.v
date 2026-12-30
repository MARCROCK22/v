import lib

struct Item {
	x int
}

struct Box[T] {
	value T
	n     int
}

fn (b Box[T]) count() int {
	return b.n
}

struct Pair[A, B] {
	first  A
	second B
}

type Dict = map[string]int

const size = 3

struct Maker {}

fn (m Maker) name_of[T]() string {
	return T.name
}

fn (m Maker) keep[T](value T) T {
	return value
}

fn name_of[T]() string {
	return T.name
}

fn keep[T](value T) T {
	return value
}

fn two[A, B](a A, b B) string {
	return '${a} ${b}'
}

fn main() {
	println(name_of[map[string]int]())
	println(name_of[[3]int]())
	println(name_of[[]int]())
	println(name_of[?int]())
	println(keep[map[string]int]({'a': 1}))
	println(keep[[3]int]([1, 2, 3]!))
	println(two[map[string]int, int]({'a': 1}, 2))
	println(two[int, [2]int](1, [1, 2]!))
	println(lib.name_of[map[string]int]())
	println(lib.name_of[[3]int]())
	println(lib.make[map[string]int]())
	m := Maker{}
	println(m.name_of[map[string]int]())
	println(m.name_of[[3]int]())
	println(m.keep[map[string]int]({'b': 2}))
	println(m.keep[[2]int]([4, 5]!))
}
