module InactivityTimeout
  DEFAULT_TIMEOUT_TIME = 5.minutes

  private def auto_session_timeout(time = DEFAULT_TIMEOUT_TIME)
    return unless session[:user_id]

    if last_activity_present && time_delta_greater_than(time)
      session.delete(:user_id)
      session.delete(:last_activity_at)
      @user = nil
      redirect_to login_path, alert: "You have been logged out due to inactivity."
    else
      session[:last_activity_at] = Time.current.to_f
    end
  end

  private def last_activity_present
    session[:last_activity_at].present?
  end

  private def time_delta_greater_than(time)
    Time.current.to_f - session[:last_activity_at] > time.to_f
  end
end
