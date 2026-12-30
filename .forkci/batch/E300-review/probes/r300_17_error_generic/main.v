struct Failure {
	Error
	detail string
}

fn fail() ! {
	return Failure{
		detail: 'x'
	}
}

fn f[T](_ T) {
	fail() or {
		if err is Failure {
			$for field in err.fields {
				println(field.name)
			}
		}
	}
	println('end')
}

fn main() {
	f(1)
}
