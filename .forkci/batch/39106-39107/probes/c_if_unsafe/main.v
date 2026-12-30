fn yes() bool {
	return true
}



const x = unsafe {
	if yes() { 1 } else { 2 }
}

fn main() {
	println(x)
}
