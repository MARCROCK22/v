fn yes() bool {
	return true
}



const x = if yes() { dump(1) } else { dump(2) }

fn main() {
	println(x)
}
