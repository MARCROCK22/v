import geo
import lib

fn main() {
	worker := lib.make[geo.Worker]()
	println(worker.double(4))
}
