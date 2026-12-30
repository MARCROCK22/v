interface Any {}

fn show(x Any) {
	if x is int {
		println(x)
		println('${x}')
		println(x.str())
	}
	match x {
		string { println(x) }
		else {}
	}
}

fn main() {
	show(1)
	show('a')
}
