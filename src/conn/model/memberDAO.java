package conn.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;



public class memberDAO {
	
	Connection conn = null;
	PreparedStatement psmt = null;
	ResultSet rs = null;
	int cnt = 0;

	//DB 연결
	public void conn(){
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			
			String db_url = "jdbc:oracle:thin:@localhost:1521:xe";
			String db_id = "hr";
			String db_pw = "hr";
			conn = DriverManager.getConnection(db_url, db_id, db_pw);
			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}
	
	//DB 닫음
	public void close() {
		try {
			if(rs != null) {
				rs.close();
			}
			if(psmt!= null) {
				psmt.close();
			}
			if(conn != null) {
				conn.close();
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	//회원 가입 
	public int join(memberDTO dto) {
		conn();
	
		try {
			String sql = "insert into kakaomember values(?,?,?,?,?)";
			psmt = conn.prepareStatement(sql);
			
			psmt.setString(1, dto.getId());
			psmt.setString(2, dto.getPw());
			psmt.setString(3, dto.getName());
			psmt.setString(4, dto.getPhone());
			psmt.setString(5, dto.getEmail());
			
			cnt = psmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}finally {
			close();
		}
		
		return cnt;
	}
		
		//로그인 
	public memberDTO login(memberDTO dto) {
		conn();
		memberDTO data =null;
		try {
			String sql = "select name, phone, email from kakaomember where id=? and pw=?";
			psmt = conn.prepareStatement(sql);
			psmt.setString(1, dto.getId());
			psmt.setString(2, dto.getPw());
			rs =  psmt.executeQuery();
			
			if(rs.next()) {
				// 리턴값 배열로 말고 dto 에 값을 넣어줌
				String name = rs.getString(1); // name
				String phone = rs.getString(2); // phone
				String email = rs.getString(3); // email
				data = new memberDTO(dto.getId(), dto.getPw(), name, phone, email);
			} 
		}catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}finally {
				close();
			}
		return data;
		}
		
			public memberDTO select() {
				conn();
				memberDTO data =null;
				try {
					String sql = "select * from kakaomember";
					psmt = conn.prepareStatement(sql);
					rs =  psmt.executeQuery();
					
					if(rs.next()) {
						// 리턴값 배열로 말고 dto 에 값을 넣어줌
						String id = rs.getString(1); // email
						String pw = rs.getString(2); // email
						String name = rs.getString(3); // name
						String phone = rs.getString(4); // phone
						String email = rs.getString(5); // email
						data = new memberDTO(id, pw, name, phone, email);
					}

			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}finally {
			close();
		}
		return data;
	}
		
		//고객정보수정
		public int Update(memberDTO dto) {
			conn();
			String id = dto.getId();
			
			try {
				String sql = "update table set pw=?,phone=?,address=? where id='"+id+"'";
				psmt = conn.prepareStatement(sql);
				
				psmt.setString(1, dto.getPw());
				psmt.setString(2, dto.getPhone());
				psmt.setString(3, dto.getEmail());
				System.out.println(sql);
				cnt = psmt.executeUpdate();
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			} finally {
				close();
			}
			return cnt;
		}
		
}
