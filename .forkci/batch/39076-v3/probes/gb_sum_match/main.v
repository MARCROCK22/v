fn show[T](x T) {
	println('${T.name}: ${x}')
}

type Value = int | string

fn run[T](v T) {
	match v {
		int {
			show(v)
		}
		string {
			show(v)
		}
	}
}

fn plain(v Value) {
	match v {
		int {
			show(v)
		}
		string {
			show(v)
		}
	}
}

fn main() {
	run(Value(3))
	plain(Value(3))
}
