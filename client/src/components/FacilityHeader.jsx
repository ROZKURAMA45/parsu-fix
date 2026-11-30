
import { Link } from 'react-router-dom'
import './FacilityHeader.css'

function FacilityHeader() {
  return (
    <header className="facility-header">
      <Link to="/" className="facility-header-brand">
        <span className="facility-brand-logo">PF</span>

        <span className="facility-brand-text">
          <span className="facility-brand-name">ParSuFix</span>
          <span className="facility-brand-subtitle">
            Partido State University
          </span>
        </span>
      </Link>

      <Link to="/" className="facility-header-home">
        ← Back to Home
      </Link>
    </header>
  )
}

export default FacilityHeader
