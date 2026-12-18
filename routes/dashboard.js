const express = require('express');
const db = require('../data/db');
const { requireLogin } = require('../middleware/auth');
const { displayStatus, isOverdue } = require('../services/borrowing');
const { canView } = require('../services/announcements');

const router = express.Router();

router.get('/dashboard', requireLogin, (req, res) => {
  const u = req.user;
  const now = new Date();
  const localDateKey = (date) => [
    date.getFullYear(),
    String(date.getMonth() + 1).padStart(2, '0'),
    String(date.getDate()).padStart(2, '0'),
  ].join('-');
  const scope = (record) => u.role === 'admin' || record.orgId == null || record.orgId === u.orgId;
  const announcements = db
    .filter('announcements', (announcement) => canView(announcement, u, now))
    .sort((a, b) => Number(b.pinned === true) - Number(a.pinned === true)
      || b.createdAt.localeCompare(a.createdAt))
    .slice(0, 3);

  const stats = {};
  if (u.role === 'member') {
    const borrowings = db.filter('borrowings', (b) => b.userId === u.id);
    stats.activeBorrow = borrowings.filter((b) => displayStatus(b) === 'active').length;
    stats.pendingBorrow = borrowings.filter((b) => b.status === 'pending').length;
    stats.overdue = borrowings.filter(isOverdue).length;
    stats.actionBorrow = borrowings.filter((b) => (
      ['awaiting-handover', 'awaiting-receipt', 'return-pending'].includes(displayStatus(b))
    )).length;
  } else {
    stats.pendingApprovals = db.filter('approvals', (a) => a.status === 'pending' && scope(a)).length;
    if (u.role === 'admin') {
      stats.members = db.filter('users', (x) => x.role === 'member' && x.active !== false).length;
      stats.pendingBorrow = db.filter('borrowings', (b) => b.status === 'pending').length;
      stats.overdue = db.filter('borrowings', isOverdue).length;
      stats.returnPending = db.filter('borrowings', (b) => displayStatus(b) === 'return-pending').length;
      const todayKey = localDateKey(now);
      stats.approvedBorrowToday = db.filter('borrowings', (b) => (
        b.status === 'approved'
        && (b.approvedAt || b.updatedAt)
        && localDateKey(new Date(b.approvedAt || b.updatedAt)) === todayKey
      )).length;
    } else if (u.role === 'officer') {
      stats.members = db.filter(
        'users',
        (x) => x.role === 'member' && x.active !== false && x.orgId === u.orgId
      ).length;
    }
  }
  res.render('dashboard', { title: 'Dashboard', announcements, stats, active: 'Dashboard' });
});

module.exports = router;
