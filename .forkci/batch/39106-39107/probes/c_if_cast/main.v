fn yes() bool {
	return true
}



const x = u8(if yes() { 200 } else { 2 })

fn main() {
	println(x)
}
