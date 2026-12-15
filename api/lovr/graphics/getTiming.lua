return {
  tag = 'work-submission',
  summary = 'Get timing information for submitted work.',
  description = [[
    Returns timing information for the passes that were most recently submitted.

    Timing must be enabled with `lovr.graphics.setTimingEnabled`, otherwise this will return `nil`.
  ]],
  arguments = {},
  returns = {
    timings = {
      type = 'table?',
      description = [[
        A table where the keys are `Pass` objects and the values are tables of timing information,
        or `nil` if timing data is not available.
      ]],
      table = {
        {
          name = '[].duration',
          type = 'number',
          description = 'The amount of time the pass took on the GPU, in seconds.'
        },
        {
          name = '[].submit',
          type = 'number',
          description = [[
            The amount of time the pass took on the CPU during `lovr.graphics.submit`, in seconds.
          ]]
        },
        {
          name = '[].start',
          type = 'number',
          description = [[
            When the GPU started processing the pass, in seconds.  The timestamp is correlated with
            `lovr.timer.getTime` timestamps.  Can be `nil` if the GPU does not support this.
          ]]
        },
        {
          name = '[].finish',
          type = 'number',
          description = [[
            When the GPU finished processing the pass, in seconds.  The timestamp is correlated with
            `lovr.timer.getTime` timestamps.  Can be `nil` if the GPU does not support this.
          ]]
        }
      }
    }
  },
  variants = {
    {
      arguments = {},
      returns = { 'timings' }
    }
  },
  notes = [[
    This function has to wait for the GPU work to finish before it returns, which will stall the CPU
    until the data is available.  The stall can be avoided by calling this function in a task, which
    will put the task to sleep until the timing data is ready.  See `lovr.task` for more details.
  ]],
  example = [[
    lovr.graphics.setTimingEnabled(true)

    function lovr.draw(pass)
      pass:cube(0, 1.7, -1, .5)

      lovr.graphics.submit(pass)
      lovr.task.start(function()
        for pass, timing in pairs(lovr.graphics.getTiming() or {}) do
          print(('Pass %q took %.1fms'):format(pass:getLabel(), timing.duration * 1e3))
        end
      end)

      -- tell lovr not to submit the pass, since we already submitted it
      return true
    end
  ]],
  related = {
    'lovr.graphics.isTimingEnabled',
    'lovr.graphics.setTimingEnabled',
    'Pass:getStats',
    'lovr.graphics.submit',
    'lovr.graphics.wait'
  }
}
