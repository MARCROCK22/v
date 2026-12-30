type Either[T] = T | string

fn main() {
	value := [1, 2]
	e := Either[[]int](value)
	if e is []int {
		println(e)
	}
	s := Either[[]int]('text')
	if s is string {
		println(s)
	}
}
