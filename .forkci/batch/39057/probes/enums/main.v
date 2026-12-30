import left
import right

type Kinds = left.Kind | right.Kind

fn show(k Kinds) string {
	return match k {
		left.Kind { 'left ${k} ${int(k)}' }
		right.Kind { 'right ${k} ${int(k)}' }
	}
}

fn main() {
	println(show(left.Kind.high))
	println(show(right.Kind.high))
}
