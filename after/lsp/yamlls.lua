-- Overrides on top of nvim-lspconfig's yamlls
return {
  settings = {
    yaml = {
      schemas = {
        ['https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json'] = {
          'docker-compose.yml',
          'docker-compose.yaml',
          'docker-compose.*.yml',
          'docker-compose.*.yaml',
          'compose.yml',
          'compose.yaml',
        },
      },
    },
  },
}
