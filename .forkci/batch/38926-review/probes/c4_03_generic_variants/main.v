type Either[T] = T | string

fn main() {
	$for v in Either[map[string]int].variants {
		println(typeof(v.typ).name)
	}
	$for v in Either[[3]int].variants {
		println(typeof(v.typ).name)
	}
	$for v in Either[int].variants {
		println(typeof(v.typ).name)
	}
}
