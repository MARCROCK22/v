type Expr = Count(int) | Text(string)

const value = Expr.Count(7)

fn main() {
	match value {
		Expr.Count(n) {
			println(n + 1)
		}
		Expr.Text(s) {
			println(s)
		}
	}
}
