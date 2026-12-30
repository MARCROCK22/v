const size = 2

struct Box[T] {
	value T
}

struct Pair[A, B] {
	first  A
	second B
}

fn main() {
	a := Box[[2]int]{
		value: [3, 4]!
	}
	println(a.value[1])
	p := Pair[int, Box[string]]{1, Box[string]{'x'}}
	println(p.second.value)
	list := [2]Pair[int, Box[string]]{init: Pair[int, Box[string]]{index, Box[string]{'y'}}}
	println(list[1].first)
	println(list[1].second.value)
	rows_of := [2]Box[[2]int]{init: Box[[2]int]{
		value: [index, 7]!
	}}
	println(rows_of[1].value[0])
	println(rows_of[1].value[1])
	mut dynamic := [][2]Box[int]{}
	dynamic << [Box[int]{5}, Box[int]{6}]!
	println(dynamic[0][1].value)
}
