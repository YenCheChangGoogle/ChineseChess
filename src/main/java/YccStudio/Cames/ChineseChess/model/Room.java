package YccStudio.Cames.ChineseChess.model;

import jakarta.persistence.*;
import java.util.*;

@Entity
@Table(name = "rooms")
public class Room {
    @Id
    // 不指定 length：既有 DB 的 room_id 是 varchar(255)，寫 length=8 會讓 Hibernate
    // 每次啟動嘗試縮欄位，被 moves 外鍵擋下而報 incompatible。房號 8 碼由程式產生端保證。
    private String roomId;

    private String owner;
    private String status; // WAITING, PLAYING, FINISHED

    @ElementCollection
    @CollectionTable(name = "room_players", joinColumns = @JoinColumn(name = "room_id"))
    @Column(name = "username")
    private List<String> players = new ArrayList<>();

    // AI 對戰相關欄位
    private boolean isAI = false;
    private String aiDifficulty = "normal"; // easy, normal, hard

    public Room() {}

    public Room(String roomId, String owner, String status, List<String> players) {
        this.roomId = roomId;
        this.owner = owner;
        this.status = status;
        this.players = players;
    }

    public String getRoomId() { return roomId; }
    public void setRoomId(String roomId) { this.roomId = roomId; }

    public String getOwner() { return owner; }
    public void setOwner(String owner) { this.owner = owner; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public List<String> getPlayers() { return players; }
    public void setPlayers(List<String> players) { this.players = players; }

    // AI 欄位 Getter / Setter
    public boolean isAI() { return isAI; }
    public void setAI(boolean AI) { isAI = AI; }
    public String getAiDifficulty() { return aiDifficulty; }
    public void setAiDifficulty(String aiDifficulty) { this.aiDifficulty = aiDifficulty; }
}
