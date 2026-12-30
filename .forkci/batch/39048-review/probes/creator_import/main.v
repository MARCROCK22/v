import boxes
import maker

fn main() {
	b := maker.make[boxes.Box]()
	println('${b.n} ${b.s} ${b.t}')
}
