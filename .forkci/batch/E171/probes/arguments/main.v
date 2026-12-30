const size = 2

struct Box[T] {
	value T
}

fn sum(a [size]Box[int]) int {
	return a[0].value + a[1].value
}

fn set(mut a [size]Box[int]) {
	a[1] = Box[int]{9}
}

fn main() {
	mut a := [Box[int]{1}, Box[int]{2}]!
	println(sum(a))
	set(mut a)
	println(sum(a))
	println(sum([size]Box[int]{init: Box[int]{4}}))
}
