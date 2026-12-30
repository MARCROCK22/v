type Num = int

$if Num is string {
	$compile_error('Num is a string')
}

fn main() {
	println('main')
}
