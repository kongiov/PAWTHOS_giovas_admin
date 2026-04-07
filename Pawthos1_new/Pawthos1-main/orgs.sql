CREATE TABLE IF NOT EXISTS organization

(
   id INT AUTO_INCREMENT PRIMARY KEY,
   name VARCHAR(100) NOT NULL,
   email CITEXT NOT NULL,
   photo_url TEXT,
   afm  VARCHAR(9) NOT NULL UNIQUE



);



CREATE TABLE IF NOT EXISTS organization_photos (
    id              BIGINT PRIMARY KEY AUTO_INCREMENT,
    organization_id BIGINT NOT NULL,
    photo_url       VARCHAR(2048) NOT NULL
    
    CONSTRAINT fk_org_photos
        FOREIGN KEY (organization_id) REFERENCES organizations(id)
);



CREATE TABLE IF NOT EXISTS organization_announcements
(
	id              BIGINT PRIMARY KEY AUTO_INCREMENT,
	organization_id BIGINT    NOT NULL,
	title           VARCHAR(255)  NOT NULL,
	body_text       TEXT     NOT NULL,
	typeof_need     VARCHAR(50)
    



   CONSTRAINT fk_ann_org
        FOREIGN KEY (organization_id) REFERENCES organizations(id)	
	
 



);