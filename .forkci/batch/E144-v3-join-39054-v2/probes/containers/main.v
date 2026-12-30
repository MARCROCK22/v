interface Any {}

fn show(a ?Any) string {
	if a != none {
		if a is []int {
			mut sum := 0
			for x in a {
				sum += x
			}
			return 'array ${sum} ${a.len}'
		}
		if a is map[string]int {
			mut text := ''
			for k, v in a {
				text += '${k}=${v};'
			}
			return 'map ${text}'
		}
		return match a {
			int { 'int ${a + 1}' }
			string { 'string ${a.len}' }
			bool { if a { 'bool yes' } else { 'bool no' } }
			else { 'other' }
		}
	}
	return 'none'
}

fn main() {
	println(show(Any([1, 2, 3])))
	println(show(Any({
		'a': 1
	})))
	println(show(Any(41)))
	println(show(Any('abc')))
	println(show(Any(true)))
	println(show(Any(1.5)))
	println(show(none))
}
