import mid
import value


fn main() {
	$for f in mid.G[int].fields {
		println('${f.name} ${typeof(f.typ).name.len > 0}')
	}
	println(mid.G[int]{ b: value.Box[int]{} }.b.k)
}
