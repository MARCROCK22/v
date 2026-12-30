fn inc(n int) int {
	return n + 1
}


const size = 3

const x = inc(match size {
	3 { 1 }
	else { 2 }
})

fn main() {
	println(x)
}
