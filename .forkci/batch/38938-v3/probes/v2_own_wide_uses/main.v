const max = u64(0xffffffffffffffff)


enum Level as u64 {
	a = 1
	b = max
}

fn main() {
	x := Level.b
	println(x)
	println(match x {
		.a { 1 }
		.b { 2 }
	})
	println(x == .b)
	$for v in Level.values {
		println("${v.name} ${u64(v.value)}")
	}
}
