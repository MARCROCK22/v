interface Any {}

fn show(a ?Any) string {
	if a != none {
		if a is int {
			return 'int ${a}'
		}
		return match a {
			string { 'string ${a}' }
			bool { 'bool ${a}' }
			[]int { 'array ${a}' }
			else { 'other' }
		}
	}
	return 'none'
}

fn main() {
	println(show(Any(41)))
	println(show(Any('abc')))
	println(show(Any(true)))
	println(show(Any([1, 2])))
}
