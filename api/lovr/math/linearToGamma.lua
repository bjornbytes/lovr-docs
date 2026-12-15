return {
  tag = 'mathOther',
  summary = 'Convert a color from linear space to gamma space.',
  description = 'Converts a color from linear space to gamma space.',
  arguments = {
    lr = {
      type = 'number',
      description = 'The red component of the linear-space color.'
    },
    lg = {
      type = 'number',
      description = 'The green component of the linear-space color.'
    },
    lb = {
      type = 'number',
      description = 'The blue component of the linear-space color.'
    },
    a = {
      type = 'number?',
      description = 'An optional alpha component (returned unchanged).'
    },
    color = {
      type = 'table',
      description = 'A table containing the components of a linear-space color.'
    },
    vector = {
      type = 'vector',
      description = 'A vector containing a color.'
    },
    x = {
      type = 'number',
      description = 'The color channel to convert.'
    }
  },
  returns = {
    gr = {
      type = 'number',
      description = 'The red component of the resulting gamma-space color.'
    },
    gg = {
      type = 'number',
      description = 'The green component of the resulting gamma-space color.'
    },
    gb = {
      type = 'number',
      description = 'The blue component of the resulting gamma-space color.'
    },
    a = {
      type = 'number?',
      description = 'An optional alpha component (returned unchanged).'
    },
    y = {
      type = 'number',
      description = 'The converted color channel.'
    }
  },
  variants = {
    {
      arguments = { 'lr', 'lg', 'lb', 'a' },
      returns = { 'gr', 'gg', 'gb', 'a' }
    },
    {
      description = 'Colors can be given as a table with numeric keys or x/y/z/w keys.',
      arguments = { 'color' },
      returns = { 'gr', 'gg', 'gb', 'a' }
    },
    {
      arguments = { 'vector' },
      returns = { 'gr', 'gg', 'gb', 'a' }
    },
    {
      description = 'Convert a single color channel.',
      arguments = { 'x' },
      returns = { 'y' }
    }
  },
  related = {
    'lovr.math.gammaToLinear'
  }
}
