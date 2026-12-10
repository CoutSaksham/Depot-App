module ResponseTime
  private def measure_response_time
    start_time = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    yield
    duration = (Process.clock_gettime(Process::CLOCK_MONOTONIC) - start_time) * 1000
    response.headers["X-Responded-In"] = "#{duration.round(2)}ms"
  end
end
