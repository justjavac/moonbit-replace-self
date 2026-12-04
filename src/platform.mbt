///|
/// Supported host platforms for self-replacement operations.
#derive(Eq, Debug)
pub enum Platform {
  Windows
  MacOS
  Linux
  Unsupported
}

///|
pub extend Platform with Eq::{equal, not_equal}

///|
pub extend Platform with @debug.Debug::{to_repr}

///|
pub extend Platform with Show::{to_string, output}

///|
pub impl Show for Platform with fn to_string(self) {
  match self {
    Windows => "Windows"
    MacOS => "MacOS"
    Linux => "Linux"
    Unsupported => "Unsupported"
  }
}

///|
/// Maps a native platform code to the public `Platform` enum.
fn platform_from_code(code : Int32) -> Platform {
  match code {
    1 => Windows
    2 => MacOS
    3 => Linux
    _ => Unsupported
  }
}

///|
/// Returns the current host platform.
fn current_platform() -> Platform {
  platform_from_code(platform_code_ffi())
}
