type Either[T] = T | string

fn main() {
	value := {'a': 1}
	e := Either[map[string]int](value)
	if e is map[string]int {
		println(e)
	}
	s := Either[map[string]int]('text')
	if s is string {
		println(s)
	}
}
