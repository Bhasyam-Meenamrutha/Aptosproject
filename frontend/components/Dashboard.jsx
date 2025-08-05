import React from 'react';
import { Activity, Users, Droplet, UserCheck } from 'lucide-react';

function Dashboard({ donors, recipients, matches }) {
  return (
    <div className="dashboard">
      <div className="stat-card">
        <Activity size={24} />
        <h3>Active Donors</h3>
        <p className="stat-number">{donors.length}</p>
      </div>

      <div className="stat-card">
        <Users size={24} />
        <h3>Blood Requests</h3>
        <p className="stat-number">{recipients.length}</p>
      </div>

      <div className="stat-card">
        <Droplet size={24} />
        <h3>Successful Matches</h3>
        <p className="stat-number">{matches.length}</p>
      </div>

      <div className="stat-card">
        <UserCheck size={24} />
        <h3>Available Blood Groups</h3>
        <div className="blood-groups">
          {Object.entries(
            donors.reduce((acc, donor) => {
              acc[donor.bloodGroup] = (acc[donor.bloodGroup] || 0) + 1;
              return acc;
            }, {})
          ).map(([group, count]) => (
            <p key={group} className="blood-group-stat">
              {group}: {count} donor{count !== 1 ? 's' : ''}
            </p>
          ))}
        </div>
      </div>
    </div>
  );
}

export default Dashboard;