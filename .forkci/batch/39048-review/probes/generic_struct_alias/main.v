import boxes
import other as s

fn main() {
	b := boxes.Box[string]{
		v: 'x'
	}
	println('${b.v} ${b.n} ${b.w} ${s.size}')
}
