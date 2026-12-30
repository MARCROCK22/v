const last = if middle > 3 { first + 1 } else { 0 }
const middle = match first {
	2 { 4 }
	else { 0 }
}
const first = if yes() { 2 } else { 1 }
const all = [first, middle, last]
const has = last in all

fn yes() bool {
	return true
}

fn main() {
	println(all)
	println(has)
}
