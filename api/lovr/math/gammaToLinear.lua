return {
  tag = 'mathOther',
  summary = 'Convert a color from gamma space to linear space.',
  description = 'Converts a color from gamma space to linear space.',
  arguments = {
    gr = {
      type = 'number',
      description = 'The red component of the gamma-space color.'
    },
    gg = {
      type = 'number',
      description = 'The green component of the gamma-space color.'
    },
    gb = {
      type = 'number',
      description = 'The blue component of the gamma-space color.'
    },
    a = {
      type = 'number?',
      description = 'An optional alpha component (returned unchanged).'
    },
    color = {
      type = 'table',
      description = 'A table containing the components of a gamma-space color.'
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
    lr = {
      type = 'number',
      description = 'The red component of the resulting linear-space color.'
    },
    lg = {
      type = 'number',
      description = 'The green component of the resulting linear-space color.'
    },
    lb = {
      type = 'number',
      description = 'The blue component of the resulting linear-space color.'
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
      arguments = { 'gr', 'gg', 'gb', 'a' },
      returns = { 'lr', 'lg', 'lb', 'a' }
    },
    {
      description = 'Colors can be given as a table with numeric keys or x/y/z/w keys.',
      arguments = { 'color' },
      returns = { 'lr', 'lg', 'lb', 'a' }
    },
    {
      arguments = { 'vector' },
      returns = { 'lr', 'lg', 'lb' }
    },
    {
      description = 'Convert a single color channel.',
      arguments = { 'x' },
      returns = { 'y' }
    }
  },
  related = {
    'lovr.math.linearToGamma'
  }
}
