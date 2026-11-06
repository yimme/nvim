return {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  -- Cargo.lock sits at the workspace root, so prefer it over a member crate's Cargo.toml
  root_markers = { 'Cargo.lock', 'rust-project.json', 'Cargo.toml', '.git' },
  settings = {
    ['rust-analyzer'] = {
      check = { command = 'clippy' },
      cargo = { allFeatures = true },
    },
  },
}
