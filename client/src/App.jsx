
import {
  BrowserRouter,
  Routes,
  Route,
  Navigate,
} from 'react-router-dom'

import Welcome from './pages/Welcome'
import FacilityIssues from './pages/FacilityIssues'
import IssueDetails from './pages/IssueDetails'
import AddIssue from './pages/AddIssue'
import EditIssue from './pages/EditIssue'

import './App.css'

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<Welcome />} />

        <Route
          path="/facility-issues"
          element={<FacilityIssues />}
        />

        <Route
          path="/facility-issues/new"
          element={<AddIssue />}
        />
        <Route
             path="/facility-issues/:id/edit"
             element={<EditIssue />}
        />

        <Route
          path="/facility-issues/:id"
          element={<IssueDetails />}
        />

        <Route
          path="*"
          element={<Navigate to="/" replace />}
        />
      </Routes>
    </BrowserRouter>
  )
}

export default App
