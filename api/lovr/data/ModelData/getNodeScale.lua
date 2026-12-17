return {
  summary = 'Get the scale of a node.',
  description = 'Returns the scale of a node.',
  arguments = {
    node = {
      type = 'string | number',
      description = 'The name or index of a node.'
    },
    origin = {
      type = 'OriginType',
      default = [['root']],
      description = [[
        Whether the scale should be returned relative to the root node or the node's parent.
      ]]
    }
  },
  returns = {
    sx = {
      type = 'number',
      description = 'The x scale.'
    },
    sy = {
      type = 'number',
      description = 'The y scale.'
    },
    sz = {
      type = 'number',
      description = 'The z scale.'
    }
  },
  variants = {
    {
      arguments = { 'node', 'origin' },
      returns = { 'sx', 'sy', 'sz' }
    }
  },
  related = {
    'ModelData:getNodePosition',
    'ModelData:getNodeOrientation',
    'ModelData:getNodePose',
    'ModelData:getNodeTransform'
  }
}
