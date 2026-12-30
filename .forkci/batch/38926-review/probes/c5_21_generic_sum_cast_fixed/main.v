type Either[T] = T | string

fn main() {
	value := [1, 2, 3]!
	e := Either[[3]int](value)
	if e is [3]int {
		println(e)
	}
	s := Either[[3]int]('text')
	if s is string {
		println(s)
	}
}
