fn yes() bool {
	return true
}

fn name(n int) string {
	return 'n${n}'
}



const x = if yes() { name(1) } else { name(2) }

fn main() {
	println(x)
}
