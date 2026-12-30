import boxes
import other as zz

fn main() {
	b := boxes.Box[string]{
		v: 'x'
	}
	println('${b.v} ${b.n} ${b.w} ${zz.size}')
}
