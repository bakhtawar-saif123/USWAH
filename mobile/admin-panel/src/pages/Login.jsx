
import { useState } from 'react'
import {
  Sprout,
  Mail,
  LockKeyhole,
  Eye,
  EyeOff,
  ArrowRight,
  ShieldCheck
} from 'lucide-react'
import './Login.css'

function Login() {
  const [showPassword, setShowPassword] = useState(false)
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [remember, setRemember] = useState(false)
  const [message, setMessage] = useState('')

  const handleSubmit = (e) => {
    e.preventDefault()
    setMessage('Demo login UI only. Backend authentication will be connected later.')
  }

  return (
    <main className="login-page">

      <section className="login-brand-panel">
        <div className="brand-logo">
          <div className="brand-icon">
            <Sprout size={27} />
          </div>
          <span>USWAH</span>
        </div>

        <div className="brand-content">
          <span className="brand-tag">ADMINISTRATION PORTAL</span>
          <h1>Guiding hearts.<br />Building character.</h1>
          <p>
            Manage Islamic learning content, assessments and
            character development journeys through one central workspace.
          </p>

          <div className="brand-quote">
            <ShieldCheck size={21} />
            <span>A space built on knowledge, trust and purpose.</span>
          </div>
        </div>

        <div className="brand-footer">
          © 2026 USWAH. All rights reserved.
        </div>
      </section>

      <section className="login-form-panel">
        <div className="login-form-container">

          <div className="mobile-brand">
            <Sprout size={27} />
            <span>USWAH</span>
          </div>

          <div className="login-heading">
            <span className="welcome-label">WELCOME BACK</span>
            <h2>Admin Sign In</h2>
            <p>Enter your credentials to access the admin workspace.</p>
          </div>

          <form onSubmit={handleSubmit}>

            <label htmlFor="email">Email Address</label>
            <div className="login-input-wrapper">
              <Mail size={19} />
              <input
                id="email"
                type="email"
                placeholder="admin@uswah.com"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                required
              />
            </div>

            <label htmlFor="password">Password</label>
            <div className="login-input-wrapper">
              <LockKeyhole size={19} />
              <input
                id="password"
                type={showPassword ? 'text' : 'password'}
                placeholder="Enter your password"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                required
              />
              <button
                type="button"
                className="password-toggle"
                onClick={() => setShowPassword(!showPassword)}
                aria-label={showPassword ? 'Hide password' : 'Show password'}
              >
                {showPassword ? <EyeOff size={19} /> : <Eye size={19} />}
              </button>
            </div>

            <div className="login-options">
              <label className="remember-option">
                <input
                  type="checkbox"
                  checked={remember}
                  onChange={(e) => setRemember(e.target.checked)}
                />
                Remember me
              </label>

              <a href="#forgot-password">Forgot password?</a>
            </div>

            <button type="submit" className="login-submit">
              Sign In
              <ArrowRight size={19} />
            </button>

            {message && <p className="login-message">{message}</p>}

          </form>

          <div className="login-security">
            <ShieldCheck size={17} />
            <span>Authorized administrators only</span>
          </div>

          <p className="login-bottom">
            USWAH · Character Development Platform
          </p>

        </div>
      </section>

    </main>
  )
}

export default Login
