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
          <ul className="navbar-nav me-auto">
            <li className="nav-item">
              <NavLink className="nav-link" to="/">
                Home
              </NavLink>
            </li>
            {authed ? (
              <>
                <li className="nav-item">
                  <NavLink className="nav-link" to="/my/listings">
                    My listings
                  </NavLink>
                </li>
                <li className="nav-item">
                  <NavLink className="nav-link" to="/listings/new">
                    New listing
                  </NavLink>
                </li>
              </>
            ) : null}
          </ul>
          <div className="d-flex gap-2">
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
    </div>
  )
}
