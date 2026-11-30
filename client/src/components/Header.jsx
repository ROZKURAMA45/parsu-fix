
import './Header.css'

function Header() {
  return (
    <header className="site-header">
      <div className="site-brand">
        <div className="brand-logo" aria-label="ParSuFix PF logo">
          PF
        </div>

        <div className="brand-name">
          <h1>ParSuFix</h1>
          <p>Partido State University</p>
        </div>
      </div>

      <div className="header-description">
        CAMPUS FACILITY MANAGEMENT SYSTEM
      </div>
    </header>
  )
}

export default Header
