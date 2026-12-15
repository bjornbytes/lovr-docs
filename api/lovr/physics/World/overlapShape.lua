return {
  summary = 'Find colliders that overlap a shape.',
  description = [[
    Places a shape in the World, returning any shapes it intersects.

    A tag filter can be given to filter out shapes by their collider's tag:

    - Use nil to skip filtering.
    - Pass a tag name to only check shapes whose collider has that tag.
    - Pass a tag name with a ~ in front of it to exclude colliders with that tag.
    - Pass multiple tags separated by spaces to include multiple tags (works with ~ too).

    Provide an optional callback to call for each shape detected.  The callback can be left off, in
    which case the "most overlapping" shape will be returned.
  ]],
  arguments = {
    shape = {
      type = 'Shape',
      description = 'The Shape to test.'
    },
    x = {
      type = 'number',
      description = 'The x position to place the shape at, in meters.'
    },
    y = {
      type = 'number',
      description = 'The y position to place the shape at, in meters.'
    },
    z = {
      type = 'number',
      description = 'The z position to place the shape at, in meters.'
    },
    position = {
      type = 'vector',
      description = 'The position to place the shape at, in meters.'
    },
    angle = {
      type = 'number',
      description = 'The angle the shape is rotated around its rotation axis, in radians.'
    },
    ax = {
      type = 'number',
      description = 'The x component of the axis of rotation.'
    },
    ay = {
      type = 'number',
      description = 'The y component of the axis of rotation.'
    },
    az = {
      type = 'number',
      description = 'The z component of the axis of rotation.'
    },
    orientation = {
      type = 'quaternion',
      description = 'The orientation of the shape.'
    },
    maxDistance = {
      type = 'number?',
      default = '0',
      description = [[
        The maximum distance at which a shape can be detected, in meters.  Zero will detect shapes
        touching the input shape, 1.0 will detect shapes within 1 meter of the input shape, etc.
      ]]
    },
    filter = {
      type = 'string?',
      description = 'Tags to filter by, or nil for no filter.'
    },
    callback = {
      type = 'function',
      arguments = {
        {
          name = 'collider',
          type = 'Collider'
        },
        {
          name = 'shape',
          type = 'Shape'
        },
        {
          name = 'x',
          type = 'number'
        },
        {
          name = 'y',
          type = 'number'
        },
        {
          name = 'z',
          type = 'number'
        },
        {
          name = 'nx',
          type = 'number'
        },
        {
          name = 'ny',
          type = 'number'
        },
        {
          name = 'nz',
          type = 'number'
        },
        {
          name = 'triangle',
          type = 'number?'
        },
        {
          name = 'depth',
          type = 'number'
        }
      },
      returns = {
        {
          name = 'limit',
          default = '-math.huge',
          type = 'number'
        }
      },
      description = 'The callback to call for each overlap detected (see notes).'
    }
  },
  returns = {
    collider = {
      type = 'Collider?',
      description = 'The collider that was hit, or `nil` if nothing was hit.'
    },
    shape = {
      type = 'Shape',
      description = 'The shape that was hit.'
    },
    x = {
      type = 'number',
      description = 'The x position of a world space contact point on the surface of the shape.'
    },
    y = {
      type = 'number',
      description = 'The y position of a world space contact point on the surface of the shape.'
    },
    z = {
      type = 'number',
      description = 'The z position of a world space contact point on the surface of the shape.'
    },
    nx = {
      type = 'number',
      description = 'The x component of the normal vector.'
    },
    ny = {
      type = 'number',
      description = 'The y component of the normal vector.'
    },
    nz = {
      type = 'number',
      description = 'The z component of the normal vector.'
    },
    triangle = {
      type = 'number?',
      description = [[
        The index of the triangle that was overlapping (only present for `MeshShape` hits).
      ]]
    },
    depth = {
      type = 'number',
      description = 'How much the shapes are overlapping.'
    }
  },
  variants = {
    {
      arguments = { 'shape', 'x', 'y', 'z', 'angle', 'ax', 'ay', 'az', 'maxDistance', 'filter', 'callback' },
      returns = {}
    },
    {
      arguments = { 'shape', 'position', 'orientation', 'maxDistance', 'filter', 'callback' },
      returns = {}
    },
    {
      arguments = { 'shape', 'x', 'y', 'z', 'angle', 'ax', 'ay', 'az', 'maxDistance', 'filter' },
      returns = { 'collider', 'shape', 'x', 'y', 'z', 'nx', 'ny', 'nz', 'triangle', 'depth' }
    },
    {
      arguments = { 'shape', 'position', 'orientation', 'maxDistance', 'filter' },
      returns = { 'collider', 'shape', 'x', 'y', 'z', 'nx', 'ny', 'nz', 'triangle', 'depth' }
    }
  },
  notes = [[
    The normal vector is the direction the hit shape would need to move out of the collision, along
    the shortest path.  The `depth` is the distance it would need to move along the normal.

    The callback function is given a collider, a shape, a hit point, a normal vector, a triangle
    index, and a depth value:

        function(collider, shape, x, y, z, nx, ny, nz, tri, depth)
          return depth
        end

    The callback can return a depth value to limit the range of further hits.  For example:

    - Returning a huge number like `math.huge` will stop looking for overlaps and return
      immediately, since nothing can overlap more than that.  This is useful if you're filtering for
      specific criteria, and only care about whether anything matches.
    - Returning `-math.huge` will call the callback for all hits, since everything overlaps more
      than that.
    - Returning `depth` will ignore any potential hits that overlap less than `depth`, efficiently
      returning the closest shape with the most overlap.  This is the default behavior if no
      callback is provided.

    This function will detect sensors and sleeping colliders, but will not hit disabled colliders.
  ]],
  related = {
    'World:shapecast',
    'World:raycast',
    'World:queryBox',
    'World:querySphere'
  }
}
