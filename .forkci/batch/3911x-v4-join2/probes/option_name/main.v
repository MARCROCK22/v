struct Own {
	name ?int = 5
}

fn main() {
	println((Own{}.name or { 0 }) + 1)
}
