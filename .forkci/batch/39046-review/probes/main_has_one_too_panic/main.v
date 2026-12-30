import calc

fn panic(n int) int {
	return n + 2
}

fn show(s string) {
	print(s + '\n')
}

fn main() {
	show(calc.get().str())
	show(panic(1).str())
}
