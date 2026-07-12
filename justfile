doc:
	cargo doc --no-deps -p m3u8_rs --all-features

open-doc:
	cargo doc --no-deps -p m3u8_rs --all-features --open

test:
	cargo test
	cargo test --no-default-features

check:
	cargo fmt --check --all
	just test
	just doc
	cargo deny check

loc:
	cloc src/
