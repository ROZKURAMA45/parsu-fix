
import { useNavigate } from 'react-router-dom'
import Header from '../components/Header'
import Footer from '../components/Footer'
import './Welcome.css'

function Welcome() {
  const navigate = useNavigate()

  return (
    <div className="welcome-page">
      <Header />

      <main className="welcome-hero">
        <div className="welcome-content">
          <p className="welcome-university">
            PARTIDO STATE UNIVERSITY
          </p>

          <h2 className="welcome-title">
            Welcome to <span>ParSuFix</span>
          </h2>

          <p className="welcome-description">
            A campus facility issue reporting and maintenance
            tracking system designed to help maintain a safe,
            functional, and comfortable learning environment.
          </p>

          <button
            type="button"
            className="welcome-button"
            onClick={() => navigate('/facility-issues')}
          >
            Let's Get It Fix!
          </button>
        </div>
      </main>

      <Footer />
    </div>
  )
}

export default Welcome
