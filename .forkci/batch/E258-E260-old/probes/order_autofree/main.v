const a = if yes() { 'a'.repeat(3) } else { 'b' }
const b = match a.len {
	3 { a + 'x' }
	else { a.to_upper() }
}
const c = if b in ['q', b] { [a, b] } else { []string{} }

fn yes() bool {
	return true
}

fn main() {
	println(a)
	println(b)
	println(c)
}
