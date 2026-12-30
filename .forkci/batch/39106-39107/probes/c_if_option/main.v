fn yes() bool {
	return true
}



const x = if yes() { ?int(5) } else { ?int(none) }

fn main() {
	println(x or { 0 })
}
