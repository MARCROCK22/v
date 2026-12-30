fn work(n int) int {
	return n + 1
}



const x = spawn work(3)

fn main() {
	println(x.wait())
}
