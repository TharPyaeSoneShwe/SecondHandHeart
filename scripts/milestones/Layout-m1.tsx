import { Link, NavLink, Outlet, useNavigate } from 'react-router-dom'
import { setAuthToken } from '../api/client'
import { useMe } from '../auth/useMe'
import { useAuthToken } from '../auth/useAuthToken'

export function Layout() {
  const navigate = useNavigate()
  const { authed } = useAuthToken()
  const { me } = useMe()

  return (
    <div className="min-vh-100 d-flex flex-column">
      <nav className="navbar navbar-expand-lg navbar-dark bg-dark">
        <div className="container">
          <Link className="navbar-brand" to="/">
            <span className="fw-semibold">Secondhand</span> Heart
          </Link>
          <div className="ms-auto d-flex gap-2">
            {authed ? (
              <>
                <NavLink className="btn btn-outline-light btn-sm" to="/profile">
                  Profile
                </NavLink>
                <button
                  type="button"
                  className="btn btn-outline-light btn-sm"
                  onClick={() => {
                    setAuthToken(null)
                    navigate('/login')
                  }}
                >
                  Logout
                </button>
              </>
            ) : (
              <>
                <NavLink className="btn btn-outline-light btn-sm" to="/login">
                  Login
                </NavLink>
                <NavLink className="btn btn-primary btn-sm" to="/register">
                  Register
                </NavLink>
              </>
            )}
          </div>
        </div>
      </nav>
      <main className="container flex-grow-1 py-4">
        <Outlet />
      </main>
      <footer className="border-top py-3">
        <div className="container text-muted small">
          {me ? `Signed in as ${me.email}` : 'Not signed in'}
        </div>
      </footer>
    </div>
  )
}
