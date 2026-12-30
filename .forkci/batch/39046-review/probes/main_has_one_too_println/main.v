import calc

fn println(n int) int {
	return n + 2
}

fn show(s string) {
	print(s + '\n')
}

fn main() {
	show(calc.get().str())
	show(println(1).str())
}
