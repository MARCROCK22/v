import net.http
import use

fn main() {
	r := http.new_response(body: "text")
	println("${r.body} ${use.body()} ${http.Status.ok.int()}")
}
