fn yes() bool {
	return true
}



const x = if !yes() { 'a' } else if yes() { 'b' } else { 'c' }

fn main() {
	println(x)
}
