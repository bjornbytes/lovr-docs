return {
  tag = 'callbacks',
  summary = 'Called to read configuration settings at startup.',
  description = [[
    The `lovr.conf` callback lets you configure default settings for LÖVR.  It is called once right
    before the game starts.

    :::note
    Make sure you put `lovr.conf` in a file called `conf.lua` alongside `main.lua`.  `conf.lua` is a
    special file that is loaded before the rest of the framework initializes.
    :::
  ]],
  arguments = {
    t = {
      type = 'table',
      description = 'The table to edit the configuration settings on.',
      table = {
        {
          name = 'version',
          type = 'string',
          description = 'The version of LÖVR this project targets (not used yet).'
        },
        {
          name = 'identity',
          type = 'string',
          description = 'A unique label for this project.'
        },
        {
          name = 'saveprecedence',
          type = 'boolean',
          description = [[
            Whether the files in the save directory should have precedence over files in the source
            archive.
          ]]
        },
        {
          name = 'modules',
          type = 'table',
          description = 'The set of enabled modules to use.',
          table = {
            {
              name = 'audio',
              type = 'boolean',
              description = 'Whether the audio module should be enabled.'
            },
            {
              name = 'data',
              type = 'boolean',
              description = 'Whether the data module should be enabled.'
            },
            {
              name = 'event',
              type = 'boolean',
              description = 'Whether the event module should be enabled.'
            },
            {
              name = 'graphics',
              type = 'boolean',
              description = 'Whether the graphics module should be enabled.'
            },
            {
              name = 'headset',
              type = 'boolean',
              description = 'Whether the headset module should be enabled.'
            },
            {
              name = 'math',
              type = 'boolean',
              description = 'Whether the math module should be enabled.'
            },
            {
              name = 'physics',
              type = 'boolean',
              description = 'Whether the physics module should be enabled.'
            },
            {
              name = 'system',
              type = 'boolean',
              description = 'Whether the system module should be enabled.'
            },
            {
              name = 'thread',
              type = 'boolean',
              description = 'Whether the thread module should be enabled.'
            },
            {
              name = 'timer',
              type = 'boolean',
              description = 'Whether the timer module should be enabled.'
            }
          }
        },
        {
          name = 'audio',
          type = 'table',
          description = 'Configuration for the audio module.',
          table = {
            {
              name = 'debug',
              type = 'boolean',
              description = 'Enables extra log messages from the audio engine.'
            },
            {
              name = 'samplerate',
              type = 'number',
              description = 'The sample rate to use for audio playback.'
            },
            {
              name = 'start',
              type = 'boolean',
              description = [[
                Whether the default playback device should start automatically when a source is
                first played.
              ]]
            },
            {
              name = 'reverb',
              type = 'table',
              description = 'Reverb settings.',
              table = {
                {
                  name = 'type',
                  type = 'ReverbType',
                  description = 'Which type of reverb to use.'
                },
                {
                  name = 'rays',
                  type = 'number',
                  description = [[
                    The number of rays used to simulate reverb.  More rays will make the reverb more
                    realistic, but increase CPU usage.
                  ]]
                },
                {
                  name = 'bounces',
                  type = 'number',
                  description = [[
                    The number of times each ray can bounce during reverb simulation.  More bounces
                    will make the reverb more realistic, but increase CPU usage.
                  ]]
                },
                {
                  name = 'duration',
                  type = 'number',
                  description = [[
                    The max reverb duration, in seconds.  Longer reverb times increase CPU cost, but
                    may be necessary for large, echoey spaces.
                  ]]
                },
                {
                  name = 'rate',
                  type = 'number',
                  description = [[
                    How often reverb is simulated, in seconds.  Shorter rates will make the reverb
                    more responsive, but increase CPU usage.
                  ]]
                }
              }
            }
          }
        },
        {
          name = 'graphics',
          type = 'table',
          description = 'Configuration for the graphics module.',
          table = {
            {
              name = 'debug',
              type = 'boolean',
              description = 'Whether debug messages from the GPU should get sent to lovr.log.'
            },
            {
              name = 'vsync',
              type = 'boolean',
              description = 'Whether vsync is enabled (forced off when VR is active).'
            },
            {
              name = 'stencil',
              type = 'boolean',
              description = 'Whether the desktop window should have a stencil buffer.'
            },
            {
              name = 'antialias',
              type = 'boolean',
              description = 'Whether the desktop window rendering should be antialiased.'
            },
            {
              name = 'lowpower',
              type = 'boolean',
              description = 'Try to use an integrated GPU for rendering, instead of a discrete GPU.'
            },
            {
              name = 'hdr',
              type = 'boolean',
              description = [[
                Whether the (**super experimental**) HDR mode should be enabled.  See
                `lovr.graphics.isHDR`.
              ]]
            },
            {
              name = 'shadercache',
              type = 'boolean',
              description = 'Whether the shader cache should be loaded and saved to disk.'
            }
          }
        },
        {
          name = 'headset',
          type = 'table',
          description = 'Configuration for the headset.',
          table = {
            {
              name = 'connect',
              type = 'boolean',
              description = 'Whether LÖVR should try to connect to VR hardware at startup.'
            },
            {
              name = 'start',
              type = 'boolean',
              description = 'Whether a VR session should begin at startup.'
            },
            {
              name = 'debug',
              type = 'boolean',
              description = 'Enable additional OpenXR debug logging.'
            },
            {
              name = 'stencil',
              type = 'boolean',
              description = 'Whether headset rendering should have a stencil buffer.'
            },
            {
              name = 'antialias',
              type = 'boolean',
              description = 'Whether headset rendering should be antialiased.'
            },
            {
              name = 'hdr',
              type = 'boolean',
              description = [[
                Whether the (**super experimental**) HDR mode should be enabled.  See
                `lovr.headset.isHDR`.
              ]]
            },
            {
              name = 'supersample',
              type = 'number',
              description = [[
                A scaling factor to apply to the headset texture.  Can be any positive floating
                point number, which gets multiplied by the default texture resolution.  A value
                greater than 1 improves visual quality but reduces performance.  Can also be a
                boolean, where "true" means "2.0".
              ]]
            },
            {
              name = 'dynamicresolution',
              type = 'boolean',
              description = [[
                Enables dynamic resolution when supported, which will scale the viewport of the
                headset pass dynamically based on GPU usage.
              ]]
            },
            {
              name = 'compressedfoveation',
              type = 'boolean',
              description = [[
                Enables compressed foveation.  When active, and foveation is enabled, compressed
                foveation stores the foveated areas of the headset texture in a compressed format.
                This improves performance and increases upscaling quality, but removes the ability
                to sample or read pixels from the headset texture.
              ]]
            },
            {
              name = 'submitdepth',
              type = 'boolean',
              description = [[
                Whether the depth buffer should be sent to the VR runtime (improves reprojection).
              ]]
            },
            {
              name = 'overlay',
              type = 'boolean',
              description = [[
                Whether the project should run as an overlay.  Can also be a number to control sort
                order against other overlays (default is zero, higher numbers go on top).  Requires
                the `overlay` headset feature to be supported, see `lovr.headset.getFeatures`.
              ]]
            },
            {
              name = 'window',
              type = 'table',
              description = 'Initial properties for the headset window.',
              table = {
                {
                  name = 'width',
                  type = 'number',
                  description = 'The width of the window, in meters.'
                },
                {
                  name = 'height',
                  type = 'number',
                  description = 'The height of the window, in meters.'
                },
                {
                  name = 'depth',
                  type = 'number',
                  description = 'The depth of the window, in meters.'
                },
                {
                  name = 'fullscreen',
                  type = 'boolean',
                  description = 'Whether the window should be fullscreen.'
                }
              }
            },
            {
              name = 'origin',
              type = 'HeadsetOrigin',
              description = [[
                The origin of the headset coordinate space.  Various different origins are
                available; pick the one that makes the most sense for your app.
              ]]
            },
            {
              name = 'controllerskeleton',
              type = 'ControllerSkeletonMode',
              description = [[
                Different ways `lovr.headset.getSkeleton` can return emulated hand tracking data
                when the user is holding a controller.
              ]]
            }
          }
        },
        {
          name = 'math',
          type = 'table',
          description = 'Configuration for the math module.',
          table = {
            {
              name = 'globals',
              type = 'boolean',
              description = 'Whether vector object functions should be added to the global scope.'
            }
          }
        },
        {
          name = 'thread',
          type = 'table',
          description = 'Configuration for the thread module.',
          table = {
            {
              name = 'workers',
              type = 'number',
              description = [[
                The number of worker threads to spawn.  Can be negative, which will be added to the
                number of cores in the system.
              ]]
            }
          }
        },
        {
          name = 'window',
          type = 'table',
          description = 'Configuration for the window.',
          table = {
            {
              name = 'width',
              type = 'number',
              description = 'The width of the window.'
            },
            {
              name = 'height',
              type = 'number',
              description = 'The height of the window.'
            },
            {
              name = 'centered',
              type = 'boolean',
              description = 'Whether the window is centered.'
            },
            {
              name = 'fullscreen',
              type = 'boolean',
              description = 'Whether the window is fullscreen.'
            },
            {
              name = 'resizable',
              type = 'boolean',
              description = 'Whether the window is resizable.'
            },
            {
              name = 'title',
              type = 'string',
              description = 'The window title.'
            },
            {
              name = 'icon',
              type = 'string',
              description = 'The path to the window icon file.'
            }
          }
        }
      }
    }
  },
  returns = {},
  variants = {
    {
      arguments = { 't' },
      returns = {}
    }
  },
  notes = [[
    Disabling unused modules can improve startup time.

    `t.window` can be set to nil to avoid creating the window.  The window can later be opened
    manually using `lovr.system.openWindow`.

    Enabling the `t.graphics.debug` flag will add additional error checks and will send messages
    from the GPU driver to the `lovr.log` callback.  This will decrease performance but can help
    provide information on performance problems or other bugs.  It will also cause
    `lovr.graphics.newShader` to embed debugging information in shaders which allows inspecting
    variables and stepping through shaders line-by-line in tools like RenderDoc.

    `t.graphics.debug` can also be enabled using the `--graphics-debug` command line option.
  ]],
  example = {
    description = 'A noop conf.lua that sets all configuration settings to their defaults:',
    code = [[
        function lovr.conf(t)

          -- Set the project version and identity
          t.version = '0.19.0'
          t.identity = 'default'

          -- Set save directory precedence
          t.saveprecedence = true

          -- Enable or disable different modules
          t.modules.audio = true
          t.modules.data = true
          t.modules.event = true
          t.modules.graphics = true
          t.modules.headset = true
          t.modules.math = true
          t.modules.physics = true
          t.modules.system = true
          t.modules.thread = true
          t.modules.timer = true

          -- Audio
          t.audio.debug = false
          t.audio.samplerate = 48000
          t.audio.start = true
          t.audio.reverb.type = 'convolution'
          t.audio.reverb.rays = 4096
          t.audio.reverb.bounces = 4
          t.audio.reverb.duration = 2
          t.audio.reverb.rate = .1

          -- Graphics
          t.graphics.debug = false
          t.graphics.vsync = true
          t.graphics.stencil = false
          t.graphics.antialias = true
          t.graphics.lowpower = false
          t.graphics.hdr = false
          t.graphics.shadercache = true

          -- Headset settings
          t.headset.connect = true
          t.headset.start = true
          t.headset.debug = false
          t.headset.stencil = false
          t.headset.antialias = true
          t.headset.hdr = false
          t.headset.supersample = false
          t.headset.dynamicresolution = false
          t.headset.compressedfoveation = false
          t.headset.submitdepth = true
          t.headset.overlay = false
          t.headset.window.width = 0
          t.headset.window.height = 0
          t.headset.window.depth = 0
          t.headset.window.fullscreen = true
          t.headset.origin = 'floor'
          t.headset.controllerskeleton = 'controller'

          -- Math settings
          t.math.globals = true

          -- Thread settings
          t.thread.workers = -1

          -- Configure the desktop window
          t.window.width = 1080
          t.window.height = 600
          t.window.centered = true
          t.window.fullscreen = false
          t.window.resizable = false
          t.window.title = 'LÖVR'
          t.window.icon = nil
        end
    ]]
  },
  related = {
    'lovr.load'
  }
}
