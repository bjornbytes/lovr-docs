return {
  summary = 'Set the scale of the ConvexShape.',
  description = 'Sets the scale of the ConvexShape.',
  arguments = {
    sx = {
      type = 'number',
      default = '1',
      description = 'The new x scale.'
    },
    sy = {
      type = 'number',
      default = 'sx',
      description = 'The new y scale.'
    },
    sz = {
      type = 'number',
      default = 'sx',
      description = 'The new z scale.'
    },
    scale = {
      type = 'vector',
      description = 'The new scale.'
    }
  },
  returns = {},
  variants = {
    {
      arguments = { 'sx', 'sy', 'sz' },
      returns = {}
    },
    {
      arguments = { 'scale' },
      returns = {}
    }
  },
  notes = [[
    This changes the mass of the shape.  If the shape is attached to a collider with automatic mass
    enabled, the mass properties of the collider will update as well.

    Changing shapes can make the physics engine explode since it can cause objects to overlap in
    unnatural ways.
  ]],
  related = {
    'lovr.physics.newConvexShape'
  }
}
