fn show[T](_ T) {
	list := [1]
	println($zero([]int) == list)
	println(list != $zero([]int))
	empty := []int{}
	println($zero([]int) == empty)
}

fn main() {
	show('a')
}
