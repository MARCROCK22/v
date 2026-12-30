fn yes() bool {
	return true
}



const x = if yes() { []int{} } else { [3] }

fn main() {
	println(x.len)
}
