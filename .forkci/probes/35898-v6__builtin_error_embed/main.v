import other

struct Mine {
Error
n int = 2
}

fn main() {
	other.touch()
	e := Mine{}
f := Mine{ n: 3 }
g := Mine{ Error: Error{} }
println('${e.n}${f.n}${g.n}')
}
