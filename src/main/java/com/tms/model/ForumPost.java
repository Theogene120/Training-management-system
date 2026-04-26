package com.tms.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "forum_posts")
public class ForumPost {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "post_id")
    private int postId;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne
    @JoinColumn(name = "parent_post_id")
    private ForumPost parentPost;

    @Column(name = "title", length = 200)
    private String title;

    @Column(name = "content", nullable = false, columnDefinition = "TEXT")
    private String content;

    @Column(name = "is_moderated")
    private boolean isModerated = false;

    @Column(name = "posted_at")
    private LocalDateTime postedAt;

    // Constructors
    public ForumPost() {}

    public ForumPost(Course course, User user, String title, String content) {
        this.course = course;
        this.user = user;
        this.title = title;
        this.content = content;
        this.postedAt = LocalDateTime.now();
    }

    // Constructor for replies
    public ForumPost(Course course, User user, String content, ForumPost parentPost) {
        this.course = course;
        this.user = user;
        this.content = content;
        this.parentPost = parentPost;
        this.postedAt = LocalDateTime.now();
    }

    // Getters and Setters
    public int getPostId() { return postId; }
    public void setPostId(int postId) { this.postId = postId; }

    public Course getCourse() { return course; }
    public void setCourse(Course course) { this.course = course; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public ForumPost getParentPost() { return parentPost; }
    public void setParentPost(ForumPost parentPost) { this.parentPost = parentPost; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public boolean isModerated() { return isModerated; }
    public void setModerated(boolean isModerated) { this.isModerated = isModerated; }

    public LocalDateTime getPostedAt() { return postedAt; }
    public void setPostedAt(LocalDateTime postedAt) { this.postedAt = postedAt; }

    @Override
    public String toString() {
        return "ForumPost{postId=" + postId +
               ", title='" + title +
               "', isModerated=" + isModerated + "}";
    }
}