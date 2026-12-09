Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841347;
	b=F5Q36/WN4tNQ7A8g1w0BqQGXufM/I/vWuUdElr2ElYplNclZ+/+3xx9plRr43Tywgtik
	 Qktlwllxn2esS1O06pp7n3+DWlHQms3jacPr1r3fxvcSf++PrysOU/XYc4zk/ZF/Zy3E1
	 CWOcZdvXnKYk84J8PRbjFQR0waKc8g2N0mlVQb4LcVW0FJx+t6Ysl6B8tfhONBVeao7D9
	 P0y9pjnmrtVXFfhNQPo1Qibg4lmUrUOeNy17hF5IF3tXmBYWARz+CpUfH+82qYsQrzpX6
	 qLhm7KEEWMsf9hArNmWl27jXFS4VZ/7qbLwWhqqx5DayXQxtMTiSlgVXBOu2L1vMbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ObVFPThHSkQsi2WQFm36BjXhDazkfRHNv20FLi44is4=;
	b=siXsNu740NKT/Rt1zOKzNqRClCyOrBkUQ9Qyz4zyPAk4LJFwywCXZ51Iz3vKgp43/aXw
	 DWJ6SRYzByp91tcDNyUQgeksDcgZ+Dbf5ik0fGcBwACYymRhn4yL0Y9TRZdKa8EmUqBFS
	 hXNsq0ybyCeDGC21Ug3b3bVzuu01JQjDZRi5cl+BPNQAimM1jieRjw9r+rv1fqW22I7dW
	 EtSAO1eR33VicqCdg/R7YIUIr/BxO9xF7hj2bF7N8gktvm5mL7L9rZYvzR/6xL/FAY1FM
	 14Q9eyt3tUpo9o3keVoPVQRU+Nlk+Iim/sKJM2VpmxmJxuNnBEZFNetqhOhJbJeRKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VFGkfcYT;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80319606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80319606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VFGkfcYT
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-717080a2d50so1310591eaf.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841346; x=1797446146; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ObVFPThHSkQsi2WQFm36BjXhDazkfRHNv20FLi44is4=;
        b=VFGkfcYTL1s3HWyl8/TjFKx5xbdYnGPrgxE6IJFyt28rB9pPrmd4NlR5DDHaQV5yhS
         4OXPkcoC30o2qYNiL2iFm4Jk15oIoXK5YmdBaYIdT5mqNOpWtVgnSZbK7u0xv44kMFgw
         PoEtRwAR0EJWTyqGOYKf12AC6i3usA5RW5P9GcTnJbRYIil+QafZJkb8PSRpRjj/OoUc
         ltSzqqkcaXOSvCyaFjoS+YvfFtVSomuqgY0iWBXnTaFCg0obrb5nPVz/a31EZj15+fpX
         cYABbOglfESMQUYvaZVFBy5JtNznCJJSUxkHNSVpLAIWwCnQG2AMfLYCslQjmLmsvd9q
         TgDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841346; x=1797446146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObVFPThHSkQsi2WQFm36BjXhDazkfRHNv20FLi44is4=;
        b=haICvFFiHVG6eUaydwr2Rd7XcFkZZsYTamMSXV4RyzwEyw4L2M3tDzK53ETdMcCkNL
         +pdpkgLOkAnTj4HhMmmzC1WZpVzzsvw1tlkF+A1I49wzirMhZzkAXmh+Mi4OCLA/dC6+
         xQlvazCDudg1qyeeY4vituqSGy5YMB6fkHiu63JfizkOGt95bnZU5g3WYlXhEqDQ3xuv
         pT1U5GekOS1hK2MtxKKpDvFCPcbcGw4vjE6ZBnQxwk/C0XorgF/gUPC2pTL1zbHZya4z
         LE/XuqUW8yT2lzc8Uoud1eOcAf2vFfhxz1u+V1+9mTgad3aWkxh3mRq+tTsEOsF+QK0j
         KDEA==
X-Forwarded-Encrypted: i=1; AL+hErFUmu5mJHlIAV/m9UdAgjuI1RI19L6P0wG9CEUOH12tusIdZUBRfSAUSdQFG0d3sGafktjzUNzpD1eSRA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9hUwEyA8sCcd2lT8WycldVd9xQs1OjiD4PQZ+vM/bAFBnglv0
	t/4E55/9QLBaNjQdNVUsn9xupNFCHbjGCuyW+9R7+UKFuf04DHR7JmO21068ByRgluE=
X-Gm-Gg: AZFdTZclsp8aNkc1XrU6YfXXYLTPjGZq6umsHw3fvEoPUXiJOkLWYMZN+FsNErSmY9C
	02AYzT853K+6mR7W1DgRElox3wvllcRba/0QmCTAxajTIUQk+QPsg/EJfOu5gjxmll3WOrvaTud
	4bJKluDXuN9TEp1LszxQjookxtGd45EhT0AyEX0/iuVqBYPeXjsUS05mvzzpVdnZNoAaA+4RwaN
	M5JGnH7WSD8HN7MllTIvHeRgtZODPWFmejymkcepfEZYJKw/hSACfRb1/vq5jbvW+lVErcF9seK
	X8PFJH8KkYdqRP1DUOPAaiYbRnOQMyCOerUPyhjs2W0xKHaNHqeJrD1S1j3Z0lNzCO7lousnkWK
	Oq9a7pZPiDWUOhb7hSGCpi59JsycwDBA58JSG2LyXBQbm2s9Zt5cObl0VDTL3Ya1C5tl1BWgZih
	NfMFDoLWrmpTTqNrJMuPsRiHuvYkl8md+yOg6j6ofGWY79OH1pPrkeE8GYK2v7yo9GbXOA3tbYj
	4uBBB7IA0/lN8O3PyKq+MJNCDueUOIEWona0dOOwyPnYHl6hDSwKk8YypNrFkX5FGK6Ah6qGXdv
	9JJcrGyuxhIHXHkGBpVEDeMVYcwV4NbUUujyKXMUJwBn9MPCXyUEPUYvzR7Kz3EkRQ3UKwFRo8z
	mbIQ2JFEW0FyZSk9YeGRsM8cUbuzJUIaO/FLqA7+qQCKxi4M=
X-Received: by 2002:a05:6820:162c:b0:71b:c1a8:c658 with SMTP id 006d021491bc7-71c29c3f6femr2886126eaf.73.1796841346429;
        Wed, 09 Dec 2026 10:35:46 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac8fb7fsm2946818eaf.7.2026.12.09.10.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:44 -0700
Subject: [PATCH v2 1/2] HID: uhid: convert read and write to iter based ops
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-nowait-hid-v2-1-6e2d6e83abfb@kernel.dk>
References: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
In-Reply-To: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 David Rheinsberg <david@readahead.eu>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

uhid reads and writes go through ->read and ->write, which can't be told
about IOCB_NOWAIT, so io_uring has to hand them to io-wq. Convert both to
iter based ops, treat IOCB_NOWAIT like O_NONBLOCK when waiting for
events, and set FMODE_NOWAIT on open.

readv() and writev() are documented to handle one event per segment,
which is what the VFS does for ->read and ->write by calling them once
per segment. Do the same for the iter based ops.

UHID_DESTROY waits for the HID device to be torn down, fail it with
-EAGAIN for IOCB_NOWAIT. The other events don't wait. Reads and writes
take devlock, which is held over device creation and teardown. Don't
wait for it for IOCB_NOWAIT, return -EAGAIN instead.

Cc: David Rheinsberg <david@readahead.eu>
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/uhid.c | 101 ++++++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 80 insertions(+), 21 deletions(-)

diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
index 37b60c3aaf66..d5cb3e7bbb2c 100644
--- a/drivers/hid/uhid.c
+++ b/drivers/hid/uhid.c
@@ -21,6 +21,7 @@
 #include <linux/sched.h>
 #include <linux/spinlock.h>
 #include <linux/uhid.h>
+#include <linux/uio.h>
 #include <linux/wait.h>
 
 #define UHID_NAME	"uhid"
@@ -416,13 +417,13 @@ struct uhid_create_req_compat {
 	__u32 country;
 } __attribute__((__packed__));
 
-static int uhid_event_from_user(const char __user *buffer, size_t len,
+static int uhid_event_from_iter(struct iov_iter *from, size_t len,
 				struct uhid_event *event)
 {
 	if (in_compat_syscall()) {
 		u32 type;
 
-		if (get_user(type, buffer))
+		if (!copy_from_iter_full(&type, sizeof(type), from))
 			return -EFAULT;
 
 		if (type == UHID_CREATE) {
@@ -437,10 +438,10 @@ static int uhid_event_from_user(const char __user *buffer, size_t len,
 			if (!compat)
 				return -ENOMEM;
 
-			buffer += sizeof(type);
 			len -= sizeof(type);
-			if (copy_from_user(compat, buffer,
-					   min(len, sizeof(*compat)))) {
+			if (!copy_from_iter_full(compat,
+						 min(len, sizeof(*compat)),
+						 from)) {
 				kfree(compat);
 				return -EFAULT;
 			}
@@ -467,19 +468,20 @@ static int uhid_event_from_user(const char __user *buffer, size_t len,
 			kfree(compat);
 			return 0;
 		}
-		/* All others can be copied directly */
+		/* All others can be copied directly, type included */
+		iov_iter_revert(from, sizeof(type));
 	}
 
-	if (copy_from_user(event, buffer, min(len, sizeof(*event))))
+	if (!copy_from_iter_full(event, min(len, sizeof(*event)), from))
 		return -EFAULT;
 
 	return 0;
 }
 #else
-static int uhid_event_from_user(const char __user *buffer, size_t len,
+static int uhid_event_from_iter(struct iov_iter *from, size_t len,
 				struct uhid_event *event)
 {
-	if (copy_from_user(event, buffer, min(len, sizeof(*event))))
+	if (!copy_from_iter_full(event, min(len, sizeof(*event)), from))
 		return -EFAULT;
 
 	return 0;
@@ -650,6 +652,7 @@ static int uhid_char_open(struct inode *inode, struct file *file)
 
 	file->private_data = uhid;
 	stream_open(inode, file);
+	file->f_mode |= FMODE_NOWAIT;
 
 	return 0;
 }
@@ -669,10 +672,51 @@ static int uhid_char_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
-static ssize_t uhid_char_read(struct file *file, char __user *buffer,
-				size_t count, loff_t *ppos)
+/* Device creation and teardown hold devlock, don't wait for IOCB_NOWAIT */
+static int uhid_lock(struct uhid_device *uhid, struct kiocb *iocb)
 {
+	if (iocb->ki_flags & IOCB_NOWAIT)
+		return mutex_trylock(&uhid->devlock) ? 0 : -EAGAIN;
+
+	return mutex_lock_interruptible(&uhid->devlock);
+}
+
+/*
+ * One event is handled per read() or write(), and readv() and writev() are
+ * documented to handle one event per segment. That's what the VFS does for
+ * ->read() and ->write(), do the same here.
+ */
+static ssize_t uhid_per_segment(struct kiocb *iocb, struct iov_iter *iter,
+				ssize_t (*fn)(struct kiocb *, struct iov_iter *))
+{
+	ssize_t ret = 0;
+
+	do {
+		size_t len = iov_iter_single_seg_count(iter);
+		struct iov_iter seg = *iter;
+		ssize_t nr;
+
+		iov_iter_truncate(&seg, len);
+		nr = fn(iocb, &seg);
+		if (nr < 0) {
+			if (!ret)
+				ret = nr;
+			break;
+		}
+		ret += nr;
+		iov_iter_advance(iter, nr);
+		if (nr != len)
+			break;
+	} while (iov_iter_count(iter));
+
+	return ret;
+}
+
+static ssize_t uhid_read_event(struct kiocb *iocb, struct iov_iter *to)
+{
+	struct file *file = iocb->ki_filp;
 	struct uhid_device *uhid = file->private_data;
+	size_t count = iov_iter_count(to);
 	int ret;
 	unsigned long flags;
 	size_t len;
@@ -682,7 +726,7 @@ static ssize_t uhid_char_read(struct file *file, char __user *buffer,
 		return -EINVAL;
 
 try_again:
-	if (file->f_flags & O_NONBLOCK) {
+	if (file->f_flags & O_NONBLOCK || iocb->ki_flags & IOCB_NOWAIT) {
 		if (uhid->head == uhid->tail)
 			return -EAGAIN;
 	} else {
@@ -692,7 +736,7 @@ static ssize_t uhid_char_read(struct file *file, char __user *buffer,
 			return ret;
 	}
 
-	ret = mutex_lock_interruptible(&uhid->devlock);
+	ret = uhid_lock(uhid, iocb);
 	if (ret)
 		return ret;
 
@@ -701,7 +745,7 @@ static ssize_t uhid_char_read(struct file *file, char __user *buffer,
 		goto try_again;
 	} else {
 		len = min(count, sizeof(**uhid->outq));
-		if (copy_to_user(buffer, uhid->outq[uhid->tail], len)) {
+		if (copy_to_iter(uhid->outq[uhid->tail], len, to) != len) {
 			ret = -EFAULT;
 		} else {
 			kfree(uhid->outq[uhid->tail]);
@@ -717,10 +761,16 @@ static ssize_t uhid_char_read(struct file *file, char __user *buffer,
 	return ret ? ret : len;
 }
 
-static ssize_t uhid_char_write(struct file *file, const char __user *buffer,
-				size_t count, loff_t *ppos)
+static ssize_t uhid_char_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	return uhid_per_segment(iocb, to, uhid_read_event);
+}
+
+static ssize_t uhid_write_event(struct kiocb *iocb, struct iov_iter *from)
+{
+	struct file *file = iocb->ki_filp;
 	struct uhid_device *uhid = file->private_data;
+	size_t count = iov_iter_count(from);
 	int ret;
 	size_t len;
 
@@ -728,14 +778,14 @@ static ssize_t uhid_char_write(struct file *file, const char __user *buffer,
 	if (count < sizeof(__u32))
 		return -EINVAL;
 
-	ret = mutex_lock_interruptible(&uhid->devlock);
+	ret = uhid_lock(uhid, iocb);
 	if (ret)
 		return ret;
 
 	memset(&uhid->input_buf, 0, sizeof(uhid->input_buf));
 	len = min(count, sizeof(uhid->input_buf));
 
-	ret = uhid_event_from_user(buffer, len, &uhid->input_buf);
+	ret = uhid_event_from_iter(from, len, &uhid->input_buf);
 	if (ret)
 		goto unlock;
 
@@ -758,7 +808,11 @@ static ssize_t uhid_char_write(struct file *file, const char __user *buffer,
 		ret = uhid_dev_create2(uhid, &uhid->input_buf);
 		break;
 	case UHID_DESTROY:
-		ret = uhid_dev_destroy(uhid);
+		/* waits for the device to be torn down */
+		if (iocb->ki_flags & IOCB_NOWAIT)
+			ret = -EAGAIN;
+		else
+			ret = uhid_dev_destroy(uhid);
 		break;
 	case UHID_INPUT:
 		ret = uhid_dev_input(uhid, &uhid->input_buf);
@@ -783,6 +837,11 @@ static ssize_t uhid_char_write(struct file *file, const char __user *buffer,
 	return ret ? ret : count;
 }
 
+static ssize_t uhid_char_write(struct kiocb *iocb, struct iov_iter *from)
+{
+	return uhid_per_segment(iocb, from, uhid_write_event);
+}
+
 static __poll_t uhid_char_poll(struct file *file, poll_table *wait)
 {
 	struct uhid_device *uhid = file->private_data;
@@ -800,8 +859,8 @@ static const struct file_operations uhid_fops = {
 	.owner		= THIS_MODULE,
 	.open		= uhid_char_open,
 	.release	= uhid_char_release,
-	.read		= uhid_char_read,
-	.write		= uhid_char_write,
+	.read_iter	= uhid_char_read,
+	.write_iter	= uhid_char_write,
 	.poll		= uhid_char_poll,
 };
 

-- 
2.55.0

