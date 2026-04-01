import { Link, NavLink, Outlet } from 'react-router-dom'

export function Layout() {
  return (
    <div className="min-vh-100 d-flex flex-column">
      <nav className="navbar navbar-expand-lg navbar-dark bg-dark">
        <div className="container">
          <Link className="navbar-brand" to="/">
            <span className="fw-semibold">Secondhand</span> Heart
          </Link>
          <div className="navbar-nav">
            <NavLink className="nav-link" to="/">
              Home
            </NavLink>
          </div>
        </div>
      </nav>
      <main className="container flex-grow-1 py-4">
        <Outlet />
      </main>
    </div>
  )
}
