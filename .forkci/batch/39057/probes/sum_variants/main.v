import left
import right

type Any = left.Number | right.Number

fn show(a Any) string {
	return match a {
		left.Number {
			match a {
				int { 'int ${a}' }
				f64 { 'f64 ${a}' }
			}
		}
		right.Number {
			match a {
				string { 'string ${a}' }
				bool { 'bool ${a}' }
			}
		}
	}
}

fn main() {
	println(show(left.Number(4)))
	println(show(right.Number('x')))
	println(show(right.Number(true)))
}
