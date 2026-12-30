fn yes() bool {
	return true
}



const x = if yes() { u8(200) } else { u8(1) }

fn main() {
	println(x + 100)
}
