
import {
  Users,
  ClipboardCheck,
  Clock3,
  BookOpen,
  ArrowUpRight,
  ArrowRight,
  MoreHorizontal,
  Activity,
  FileText,
  CheckCircle2,
  AlertCircle,
  Sparkles
} from 'lucide-react'
import './Dashboard.css'

const stats = [
  {
    title: 'Total Users',
    value: '2,480',
    change: '+12.8%',
    note: 'vs last month',
    icon: Users,
    tone: 'green'
  },
  {
    title: 'Assessments',
    value: '1,864',
    change: '+8.2%',
    note: 'vs last month',
    icon: ClipboardCheck,
    tone: 'gold'
  },
  {
    title: 'Pending Reviews',
    value: '24',
    change: 'Needs attention',
    note: 'Awaiting review',
    icon: Clock3,
    tone: 'orange'
  },
  {
    title: 'Published Content',
    value: '186',
    change: '+16 new',
    note: 'This month',
    icon: BookOpen,
    tone: 'sage'
  }
]

const activities = [
  {
    title: 'New Quran content submitted',
    detail: 'Surah Al-Imran · Ayat 133–134',
    time: '10 minutes ago',
    type: 'content'
  },
  {
    title: 'Hadith review completed',
    detail: 'Anger Management · Approved',
    time: '35 minutes ago',
    type: 'approved'
  },
  {
    title: 'New user registered',
    detail: 'A new account was created',
    time: '1 hour ago',
    type: 'user'
  },
  {
    title: 'Assessment updated',
    detail: 'Stress & Anxiety assessment',
    time: '3 hours ago',
    type: 'assessment'
  }
]

function Dashboard() {
  return (
    <div className="dashboard-page">

      <header className="dashboard-header">
        <div>
          <span className="dashboard-eyebrow">OVERVIEW</span>
          <h1>Dashboard</h1>
          <p>Welcome back! Here's what's happening with USWAH today.</p>
        </div>

        <div className="dashboard-header-actions">
          <span className="dashboard-date">
            <Activity size={16} />
            Admin Workspace
          </span>
          <div className="admin-avatar">A</div>
        </div>
      </header>

      <section className="dashboard-welcome">
        <div className="welcome-decoration">
          <Sparkles size={22} />
        </div>
        <div className="welcome-text">
          <span>YOUR ADMIN WORKSPACE</span>
          <h2>Building character, one step at a time.</h2>
          <p>Manage your content, review submissions and support meaningful growth.</p>
        </div>
        <div className="welcome-mark">USWAH</div>
      </section>

      <section className="stats-grid">
        {stats.map((stat) => {
          const Icon = stat.icon
          return (
            <article className="stat-card" key={stat.title}>
              <div className="stat-card-top">
                <div className={`stat-icon ${stat.tone}`}>
                  <Icon size={21} />
                </div>
                <button className="icon-button" aria-label="More options">
                  <MoreHorizontal size={21} />
                </button>
              </div>

              <p className="stat-title">{stat.title}</p>
              <h2>{stat.value}</h2>
              <div className="stat-footer">
                <span className={`stat-change ${stat.tone}`}>
                  {stat.change}
                </span>
                <span>{stat.note}</span>
              </div>
            </article>
          )
        })}
      </section>

      <section className="dashboard-content-grid">

        <article className="dashboard-panel activity-panel">
          <div className="panel-heading">
            <div>
              <span className="panel-eyebrow">WHAT'S HAPPENING</span>
              <h3>Recent Activity</h3>
            </div>
            <button className="text-action">
              View all <ArrowRight size={15} />
            </button>
          </div>

          <div className="activity-list">
            {activities.map((activity, index) => (
              <div className="activity-item" key={index}>
                <div className={`activity-icon ${activity.type}`}>
                  {activity.type === 'content' && <FileText size={18} />}
                  {activity.type === 'approved' && <CheckCircle2 size={18} />}
                  {activity.type === 'user' && <Users size={18} />}
                  {activity.type === 'assessment' && <ClipboardCheck size={18} />}
                </div>
                <div className="activity-details">
                  <h4>{activity.title}</h4>
                  <p>{activity.detail}</p>
                </div>
                <span className="activity-time">{activity.time}</span>
              </div>
            ))}
          </div>
        </article>

        <article className="dashboard-panel review-panel">
          <div className="panel-heading">
            <div>
              <span className="panel-eyebrow">CONTENT MANAGEMENT</span>
              <h3>Review Overview</h3>
            </div>
            <button className="icon-button" aria-label="More options">
              <MoreHorizontal size={21} />
            </button>
          </div>

          <div className="review-total">
            <div>
              <span>Pending submissions</span>
              <h2>24</h2>
            </div>
            <div className="review-total-icon">
              <Clock3 size={23} />
            </div>
          </div>

          <div className="review-progress">
            <div className="progress-label">
              <span>Quran & Ayat</span>
              <strong>8</strong>
            </div>
            <div className="progress-track">
              <div className="progress-fill quran-fill" />
            </div>

            <div className="progress-label">
              <span>Hadith</span>
              <strong>6</strong>
            </div>
            <div className="progress-track">
              <div className="progress-fill hadith-fill" />
            </div>

            <div className="progress-label">
              <span>Seerah & Saliheen</span>
              <strong>10</strong>
            </div>
            <div className="progress-track">
              <div className="progress-fill seerah-fill" />
            </div>
          </div>

          <button className="review-action">
            Review submissions <ArrowUpRight size={17} />
          </button>
        </article>

      </section>

      <section className="dashboard-note">
        <AlertCircle size={19} />
        <p>
          <strong>Demo dashboard:</strong> These figures and activities are sample data.
          Live information will be connected to the USWAH database later.
        </p>
      </section>

      <footer className="dashboard-footer">
        <span>© 2026 USWAH Admin Portal</span>
        <span>Knowledge · Character · Growth</span>
      </footer>

    </div>
  )
}

export default Dashboard
