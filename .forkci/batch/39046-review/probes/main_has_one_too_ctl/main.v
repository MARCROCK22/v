import calc

fn act(n int) int {
	return n + 2
}

fn show(s string) {
	print(s + '\n')
}

fn main() {
	show(calc.get().str())
	show(act(1).str())
}
