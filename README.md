# m3u8_rs

Simple parsing and serializing library for M3U8 media playlists.

The parser implemented in this library is limited in scope to what is needed for Chilen to function,
and is therefore not fully compliant with the
[HTTPS Live Streaming standard](https://datatracker.ietf.org/doc/html/draft-pantos-hls-rfc8216bis-22).

Docs can be found [here](https://tpaau.github.io/m3u8_rs/m3u8_rs)

# Examples
```rust
# use std::{time::Duration, path::PathBuf};
use m3u8_rs::{MediaSegment, MediaPlaylist};
#[cfg(feature = "parser")]
use m3u8_rs::parser::parse_media_playlist;
let mut pl = MediaPlaylist::default();
assert_eq!(pl.clone().serialize(), String::from("#EXTM3U"));

pl.segments.push( MediaSegment {
    uri: PathBuf::from("/test/path1"),
    duration: Duration::from_secs(69),
    title: None,
});
pl.segments.push( MediaSegment {
    uri: PathBuf::from("/test/path2"),
    duration: Duration::from_secs(420),
    title: Some(String::from("Example Title")),
});
pl.segments.push( MediaSegment {
    uri: PathBuf::from("/test/path3"),
    duration: Duration::from_secs(67),
    title: Some(String::from("Hello!")),
});
let serialized = pl.clone().serialize();
#[cfg(feature = "parser")]
assert_eq!(parse_media_playlist(&serialized), Ok(("", pl)));
assert_eq!(serialized, String::from("#EXTM3U
#EXTINF:69
/test/path1
#EXTINF:420,Example Title
/test/path2
#EXTINF:67,Hello!
/test/path3"));
```
