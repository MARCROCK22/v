fn yes() bool {
	return true
}



const x = if yes() { [2, 1, 3].sorted() } else { []int{} }

fn main() {
	println(x)
}
