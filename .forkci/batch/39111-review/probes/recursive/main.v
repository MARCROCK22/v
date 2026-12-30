import mid
import value


fn main() {
	a := &value.Node[int]{ v: 2 }
	b := &value.Node[int]{ v: 3, next: a }
	l := mid.L[int]{ head: b }
	println(l.sum())
}
