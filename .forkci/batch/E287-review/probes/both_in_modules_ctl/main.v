import tags
import other

fn main() {
	println('${other.new(3).name()} ${other.found(2)} ${other.found(4)}')
	n := other.Named(tags.Label{})
	println('${other.kind(n)} ${other.kind(other.new(1))} ${n is tags.Label}')
	s := n as tags.Label
	println(s.n)
}
