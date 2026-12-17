return {
  tag = 'headset-misc',
  summary = 'Get the depth texture.',
  description = [[
    Returns a depth texture that will be submitted to the VR system, which will be used to improve
    reprojection.  The texture is not guaranteed to be the same every frame, and must be called
    every frame to get the current texture.

    Normally you won't need to do anything with this texture, because LÖVR attaches it to the main
    headset pass.  It is exposed for certain advanced use cases.
  ]],
  arguments = {},
  returns = {
    texture = {
      type = 'Texture?',
      description = 'The headset depth texture.'
    }
  },
  variants = {
    {
      arguments = {},
      returns = { 'texture' }
    }
  },
  notes = [[
    This function may return `nil` if the headset is not being rendered to this frame.

    The depth texture submission is enabled by default, but it can be disabled by setting
    `t.headset.submitdepth` to `false` in `lovr.conf`.  In this case, LÖVR will instead use a
    temporary depth texture when rendering to the headset, and this function will return `nil`.
  ]],
  related = {
    'lovr.headset.getTexture',
    'lovr.headset.getPass'
  }
}
