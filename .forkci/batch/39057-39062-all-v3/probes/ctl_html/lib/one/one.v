module one

import encoding.html

pub fn escape(s string) string {
	return html.escape(s)
}
