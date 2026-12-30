fn yes() bool {
	return true
}



const x = if yes() { ' a '.trim_space() } else { 'b'.to_upper() }

fn main() {
	println(x)
}
