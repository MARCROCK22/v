import os



fn main() {
	x := os.args[5] or { 'none' }
	println(x)
}
