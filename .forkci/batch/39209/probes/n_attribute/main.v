struct App {}

@['GET /users'; inline]
fn (a App) get_user(id int, name string) {}

@['POST /users']
fn (a App) post_user(id int) {}

fn (a App) other() {}

fn main() {
	$for method in App.methods {
		$for attr in method.attributes {
			$if attr.name[0..1] == 'G' {
				println('${method.name} get')
			}
			$if attr.name[0..1] in ['P'] {
				println('${method.name} post')
			}
		}
	}
}
