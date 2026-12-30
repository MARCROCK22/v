type Num = int

$if Num is int {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
}
