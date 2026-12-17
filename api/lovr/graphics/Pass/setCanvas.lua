return {
  tag = 'canvas',
  summary = 'Set the Pass\'s canvas.',
  description = [[
    Sets the Pass's canvas.  The canvas is a set of textures that the Pass will draw to when it's
    submitted, along with configuration for the depth buffer and antialiasing.
  ]],
  arguments = {
    ['...textures'] = {
      type = 'Texture',
      description = 'One or more color textures the pass will render to.'
    },
    canvas = {
      type = 'table',
      description = [[
        The canvas.  Each numeric key is a color texture to render to (up to 4), along with the
        following keys:
      ]],
      table = {
        {
          name = 'depth',
          type = 'TextureFormat | Texture | boolean | table',
          default = [['d32f']],
          description = [[
            Configuration for the depth/stencil texture.  Use `false` to disable the depth buffer,
            or a `TextureFormat` to use a temporary internal depth buffer (more efficient, if you
            don't need to use the depth info for anything else).
          ]],
          table = {
            {
              name = 'texture',
              type = 'Texture',
              description = 'The depth texture (required if using a table).'
            },
            {
              name = 'resolve',
              type = 'Texture',
              description = 'An optional resolve texture for depth.'
            },
            {
              name = 'readonly',
              type = 'boolean',
              description = [[
                Whether the depth texture should be readonly.  This allows an existing depth texture
                to be used for the depth test, while also allowing it to be read in shaders during
                the pass (which normally isn't allowed for canvas textures).

                When active, `Pass:setDepthWrite` and `Pass:setStencilWrite` can't be enabled.
              ]]
            }
          }
        },
        {
          name = 'resolve',
          type = 'Texture | {Texture}',
          description = [[
            When the main color texture(s) are multisampled, a single-sampled resolve texture can
            optionally be provided here for any of the color textures.  At the end of the pass, the
            multisampled pixels will be resolved into single sampled pixels and stored in the
            resolve texture.
          ]]
        },
        {
          name = 'foveation',
          type = 'Texture',
          description = [[
            A foveation texture to use for the pass, which can be used to run the fragment shader at
            a reduced rate on the edges of the screen.  This should currently always be the texture
            returned by `lovr.headset.getFoveationTexture` when set.
          ]]
        },
        {
          name = 'samples',
          type = 'number',
          default = '4',
          description = [[
            The number of samples used for multisample antialiasing.  If the textures have multiple
            samples, their sample count will be used and this will be ignored.  If the textures are
            single sampled and this is greater than 1, then LÖVR will render to temporary
            multisample textures and resolve the result to the canvas textures.  Must be a power of
            2.  1 and 4 are always supported.
          ]]
        }
      }
    }
  },
  returns = {},
  variants = {
    {
      arguments = { '...textures' },
      returns = {}
    },
    {
      arguments = { 'canvas' },
      returns = {}
    },
    {
      description = [[
        Disable the canvas.  Any draws in the Pass will be skipped when it is submitted (compute
        shaders will still run though).
      ]],
      arguments = {},
      returns = {}
    }
  },
  notes = [[
    Changing the canvas will reset the pass, as though `Pass:reset` was called.

    All textures must have the same dimensions, layer counts, and multisample counts (except for
    resolve textures, which should have a sample count of 1).  They also must have been created with
    the `render` usage flag.

    The number of layers in the textures determines how many views (cameras) the pass has.  Each
    draw will be rendered to all texture layers, as seen from the corresponding camera.  For
    example, VR rendering will use a canvas texture with 2 layers, one for each eye.

    To render to a specific mipmap level or layer of a texture, use a texture view
    (`lovr.graphics.newTextureView`).

    Mipmaps will be regenerated for all of canvas textures at the end of a render pass.

    If the Pass has multiple color textures, a fragment shader should be used to write a different
    color to each texture.  Here's an example that writes red to the first texture and blue to the
    second texture:

        // Declare an output variable for the second texture
        layout(location = 1) out vec4 secondColor;

        vec4 lovrmain() {
          secondColor = vec4(0, 0, 1, 1);
          return vec4(1, 0, 0, 1);
        }
  ]],
  example = [[
    -- don't render to anything
    pass:setCanvas()

    -- render to a single texture, with a depth buffer and MSAA enabled
    pass:setCanvas(texture)

    -- render to a depth buffer, without any color textures
    pass:setCanvas({ depth = texture })

    -- render to a texture, but don't use a depth buffer or MSAA
    pass:setCanvas({ texture, depth = false, samples = 1 })

    -- add a stencil buffer
    pass:setCanvas({ texture, depth = 'd24s8' })

    -- render to multiple color textures (gbuffer)
    pass:setCanvas(texture1, texture2)

    -- add a resolve texture
    pass:setCanvas({ texture, resolve = resolve })

    -- enable readonly depth
    pass:setCanvas({ texture, depth = { texture = depthtexture, readonly = true } })
  ]],
  related = {
    'Pass:getClear',
    'Pass:setClear',
    'Pass:getWidth',
    'Pass:getHeight',
    'Pass:getDimensions'
  }
}
