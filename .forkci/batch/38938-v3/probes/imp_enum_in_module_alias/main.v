import n
import o as z

enum Mine {
	a = z.size
}

fn main() {
	println(int(n.Level.a))
	println(int(Mine.a))
	$for v in n.Level.values {
		println(int(v.value))
	}
}
