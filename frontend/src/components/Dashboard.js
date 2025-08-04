import React from 'react';

const Dashboard = ({ username, onLogout }) => {
  const handleLogout = () => {
    // 로컬 스토리지에서 토큰과 사용자 정보 제거
    localStorage.removeItem('token');
    localStorage.removeItem('username');
    
    // 로그아웃 콜백 호출
    onLogout();
  };

  return (
    <div className="container">
      <div className="dashboard">
        <h1 className="dashboard-title">환영합니다!</h1>
        
        <div className="user-info">
          <h3>사용자 정보</h3>
          <p><strong>아이디:</strong> {username}</p>
          <p><strong>로그인 시간:</strong> {new Date().toLocaleString('ko-KR')}</p>
          <p><strong>상태:</strong> 로그인됨</p>
        </div>
        
        <div className="user-info">
          <h3>시스템 정보</h3>
          <p><strong>JWT 토큰:</strong> 발급됨</p>
          <p><strong>세션:</strong> 활성</p>
          <p><strong>보안:</strong> BCrypt 암호화 적용</p>
        </div>
        
        <button 
          className="logout-btn" 
          onClick={handleLogout}
        >
          로그아웃
        </button>
      </div>
    </div>
  );
};

export default Dashboard; 