fn yes() bool {
	return true
}



const x = if yes() { [1, 2].map(it * 2) } else { []int{} }

fn main() {
	println(x[1])
}
