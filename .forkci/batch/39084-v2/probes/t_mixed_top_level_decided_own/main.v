module main

type Num = int

const size = 5

$if Num is int && size == 6 {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
}
