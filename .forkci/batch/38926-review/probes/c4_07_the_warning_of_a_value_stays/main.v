fn main() {
	x := []int
	y := [3]int
	$for word in 'a b'.split(' ') {
		z := []int
		println('${word} ${z}')
	}
	println('${x} ${y}')
}
