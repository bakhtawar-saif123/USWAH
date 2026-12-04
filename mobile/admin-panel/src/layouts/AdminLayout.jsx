
import { useState } from 'react'
import {
  Sprout, LayoutDashboard, BookOpen, ScrollText, History,
  Heart, Lightbulb, Tags, ClipboardList, ShieldCheck,
  Users, UserCircle, Settings, LogOut, Menu, X, ChevronRight
} from 'lucide-react'
import { NavLink, Outlet } from 'react-router-dom'
import './AdminLayout.css'

const navigation = [
  {
    title: 'MAIN MENU',
    items: [
      { label: 'Dashboard', path: '/dashboard', icon: LayoutDashboard },
    ]
  },
  {
    title: 'CONTENT MANAGEMENT',
    items: [
      { label: 'Quran & Ayat', path: '/quran', icon: BookOpen },
      { label: 'Hadith', path: '/hadith', icon: ScrollText },
      { label: 'Seerah', path: '/seerah', icon: History },
      { label: 'Saliheen', path: '/saliheen', icon: Heart },
      { label: 'Islamic Solutions', path: '/solutions', icon: Lightbulb },
    ]
  },
  {
    title: 'ASSESSMENT',
    items: [
      { label: 'Traits', path: '/traits', icon: Tags },
      { label: 'Triggers & Sub-issues', path: '/triggers', icon: ClipboardList },
      { label: 'Assessments', path: '/assessments', icon: ClipboardList },
      { label: 'Content Reviews', path: '/reviews', icon: ShieldCheck },
    ]
  },
  {
    title: 'ADMINISTRATION',
    items: [
      { label: 'Users', path: '/users', icon: Users },
      { label: 'My Profile', path: '/profile', icon: UserCircle },
      { label: 'Settings', path: '/settings', icon: Settings },
    ]
  }
]

function AdminLayout() {
  const [sidebarOpen, setSidebarOpen] = useState(false)

  return (
    <div className="admin-layout">

      {sidebarOpen && (
        <button
          className="sidebar-overlay"
          onClick={() => setSidebarOpen(false)}
          aria-label="Close sidebar"
        />
      )}

      <aside className={`admin-sidebar ${sidebarOpen ? 'sidebar-open' : ''}`}>
        <div className="sidebar-brand">
          <div className="sidebar-brand-icon"><Sprout size={25} /></div>
          <div>
            <h2>USWAH</h2>
            <span>ADMIN PORTAL</span>
          </div>
          <button
            className="sidebar-close"
            onClick={() => setSidebarOpen(false)}
            aria-label="Close navigation"
          >
            <X size={20} />
          </button>
        </div>

        <div className="sidebar-profile">
          <div className="sidebar-avatar">A</div>
          <div>
            <strong>Administrator</strong>
            <span>Content Manager</span>
          </div>
          <ChevronRight size={17} />
        </div>

        <nav className="sidebar-navigation">
          {navigation.map((group) => (
            <div className="nav-group" key={group.title}>
              <p className="nav-group-title">{group.title}</p>
              {group.items.map((item) => {
                const Icon = item.icon
                return (
                  <NavLink
                    key={item.path}
                    to={item.path}
                    className={({ isActive }) => `sidebar-link ${isActive ? 'active' : ''}`}
                    onClick={() => setSidebarOpen(false)}
                  >
                    <Icon size={18} />
                    <span>{item.label}</span>
                  </NavLink>
                )
              })}
            </div>
          ))}
        </nav>

        <div className="sidebar-bottom">
          <div className="sidebar-purpose">
            <Sprout size={20} />
            <p>Knowledge.<br />Character. Growth.</p>
          </div>
          <button className="sidebar-logout" onClick={() => window.location.href = '/'}>
            <LogOut size={17} />
            <span>Sign Out</span>
          </button>
        </div>
      </aside>

      <div className="admin-main">
        <header className="admin-topbar">
          <button
            className="menu-toggle"
            onClick={() => setSidebarOpen(true)}
            aria-label="Open navigation"
          >
            <Menu size={23} />
          </button>
          <div className="topbar-breadcrumb">
            <span>USWAH</span>
            <ChevronRight size={15} />
            <strong>Admin Workspace</strong>
          </div>
          <div className="topbar-user">
            <span>Administrator</span>
            <div className="topbar-avatar">A</div>
          </div>
        </header>

        <main className="admin-page-content">
          <Outlet />
        </main>
      </div>
    </div>
  )
}

export default AdminLayout
