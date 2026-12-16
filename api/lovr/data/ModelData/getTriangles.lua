return {
  summary = 'Get the triangles in the model.',
  description = [[
    Returns the triangles in the model, or one of the meshes in the model.

    Triangles are returned as a list of vertices and a list of indices.  Vertices are returned as a
    flat table of numbers, with 3 numbers for each vertex's x/y/z coordinates.  Indices are returned
    as a flat table of 1-based triangle indices, with every 3 indices forming a triangle.

    When no mesh is given, triangles from all meshes attached to nodes are returned, with the node
    transforms applied to the vertex positions.  If a mesh is given, only triangles from that mesh
    are returned, and an optional transform can be applied to the vertices.

    The main reason this function exists is to conveniently send triangles to mesh-accepting
    functions, such as `lovr.audio.newAudioMesh` and `lovr.physics.newMeshShape`.
  ]],
  arguments = {
    mesh = {
      type = 'number?',
      description = 'The mesh to get triangles of, or nil to get all of the triangles in the model.'
    },
    x = {
      type = 'number',
      description = 'The x component of the translation.'
    },
    y = {
      type = 'number',
      description = 'The y component of the translation.'
    },
    z = {
      type = 'number',
      description = 'The z component of the translation.'
    },
    sx = {
      type = 'number',
      description = 'The x component of the scale.'
    },
    sy = {
      type = 'number',
      description = 'The y component of the scale.'
    },
    sz = {
      type = 'number',
      description = 'The z component of the scale.'
    },
    angle = {
      type = 'number',
      description = 'The amount to rotate the vertices by, in radians.'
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
    position = {
      type = 'vector',
      description = 'The translation to apply.'
    },
    scale = {
      type = 'vector',
      description = 'The scale to apply.'
    },
    orientation = {
      type = 'quaternion',
      description = 'The orientation to apply.'
    },
    transform = {
      type = 'Mat4',
      description = 'The transform to apply to the vertices.'
    }
  },
  returns = {
    vertices = {
      type = '{number}',
      description = 'A table of vertex positions, with 3 numbers for each vertex.'
    },
    indices = {
      type = '{number}',
      description = [[
        A table of triangle indices.  Each value is a 1-based index into the `vertices` table, and
        every 3 indices form a triangle.
      ]]
    }
  },
  variants = {
    {
      description = 'Get the triangles for the whole model.',
      arguments = {},
      returns = { 'vertices', 'indices' }
    },
    {
      description = 'Get the triangles for a single mesh.',
      arguments = { 'mesh' },
      returns = { 'vertices', 'indices' }
    },
    {
      description = 'Get the triangles for a single mesh, using numbers for the transform.',
      arguments = { 'mesh', 'x', 'y', 'z', 'sx', 'sy', 'sz', 'angle', 'ax', 'ay', 'az' },
      returns = { 'vertices', 'indices' }
    },
    {
      description = 'Get the triangles for a single mesh, using vectors for the transform.',
      arguments = { 'mesh', 'position', 'scale', 'orientation' },
      returns = { 'vertices', 'indices' }
    },
    {
      description = 'Get the triangles for a single mesh, using a matrix for the transform.',
      arguments = { 'mesh', 'transform' },
      returns = { 'vertices', 'indices' }
    }
  },
  notes = [[
    If a mesh has any parts that use a draw mode other than `triangles`, those parts will be
    ignored.
  ]],
  related = {
    'ModelData:getMeshVertex',
    'ModelData:getMeshIndex',
    'ModelData:getMeshDrawMode'
  }
}
