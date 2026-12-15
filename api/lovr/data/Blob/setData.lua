return {
  summary = 'Copy data from another Blob to this one.',
  description = 'Copies data from another Blob to this one.',
  arguments = {
    source = {
      type = 'Blob',
      description = 'The Blob to copy from.'
    },
    offset = {
      type = 'number',
      default = '0',
      description = 'An offset in the destination Blob to copy the data to, in bytes.'
    },
    sourceOffset = {
      type = 'number',
      default = '0',
      description = 'An offset in the source Blob to copy the data from, in bytes.'
    },
    size = {
      type = 'number?',
      description = [[
        The number of bytes to copy.  By default, this function will copy as much data as possible,
        based on the sizes of the Blobs and the offset arguments.
      ]]
    }
  },
  returns = {},
  variants = {
    {
      arguments = { 'source', 'offset', 'sourceOffset', 'size' },
      returns = {}
    }
  },
  related = {
    'Blob:clear',
    'Blob:getSize',
    'Blob:getPointer'
  }
}
