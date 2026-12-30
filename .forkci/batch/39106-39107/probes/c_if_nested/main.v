fn yes() bool {
	return true
}



const x = if yes() { if !yes() { 1 } else { 2 } } else { 3 }

fn main() {
	println(x)
}
