import React from 'react';
import './KanbanBoard.css';
import TaskCard from './TaskCard';

const COLUMNS = [
  { id: 'todo', title: 'К выполнению', color: '#3498db' },
  { id: 'in-progress', title: 'В работе', color: '#f39c12' },
  { id: 'done', title: 'Выполнено', color: '#27ae60' },
];

function KanbanBoard({ tasks, onUpdateStatus, onEdit, onDelete }) {
  const handleDragOver = (e) => {
    e.preventDefault();
  };

  const handleDrop = (e, newStatus) => {
    e.preventDefault();
    const taskId = parseInt(e.dataTransfer.getData('taskId'));
    if (taskId) {
      onUpdateStatus(taskId, newStatus);
    }
  };

  const getTasksByStatus = (status) => {
    return tasks.filter(task => task.status === status);
  };

  return (
    <div className="kanban-board">
      {COLUMNS.map(column => (
        <div
          key={column.id}
          className="kanban-column"
          onDragOver={handleDragOver}
          onDrop={(e) => handleDrop(e, column.id)}
        >
          <div className="kanban-column-header" style={{ borderTopColor: column.color }}>
            <h2>{column.title}</h2>
            <span className="task-count">{getTasksByStatus(column.id).length}</span>
          </div>
          <div className="kanban-column-content">
            {getTasksByStatus(column.id).map(task => (
              <TaskCard
                key={task.id}
                task={task}
                onEdit={onEdit}
                onDelete={onDelete}
              />
            ))}
            {getTasksByStatus(column.id).length === 0 && (
              <div className="empty-column">
                <p>Нет задач</p>
              </div>
            )}
          </div>
        </div>
      ))}
    </div>
  );
}

export default KanbanBoard;

