Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420395;
	b=flC6ga8ffVmYsYjKndARfPO6VtDHNUdg9G3RnOdASnP/sMihJVlE/ixCzIIUnApBVRcL
	 YNzLR8UWqHq3x0B78DKpsZKPND6LYsqUfaaG8v0Bpfp+w7gRCxtdAG+48+TVgba1eSH+0
	 6INCiXfsV7ROFS0GvMEWw9wX2eiFTMW98rtPW00de4nM+js1RK+6g4uDBZ7KTCs2BmXVc
	 AKpX2EbhkajqW41S/GJb4rwC4fhQBWuC03jMFwsJ86azgvd/5sZyFbJjYs5v1Ud0uA4/N
	 ma5pIveFBkQ5dFUWvvu9W+9otPiOdWmtGLXS3lOJfn0Qy6LvkuGJE4ROCGu7ZcwWU7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420395;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=GmCGzBLc9jZp6bnE6wwBUZLzf1nAJAb9m7f+G5e0r3s=;
	b=me7tXH1kugcQSNl7evtI3g6MTBbS1OYpUnyV9/hIty2CQdEn1gRP77CMouw76Yie4zxJ
	 ew4eEQ6GgkksP6CrAQpSREWlmLxvwYU7GTKnCK0y4RdHhtusc3tUHd8AgmXk2RoMtPc76
	 Szo2xcly5dUz8xdYu903IJXo9q+MUsDAAKbYRUx5rALzjEj0MuogUz6YX7coW4zrP7fOJ
	 BPGInlUf2QeD6GjTLoPImSQHzhzs2p76b+i8vvMTjq2qugmRDigDKu2F5iY88vRKWayAR
	 1uhLV5Or9Xs+l7ByR2q3724TFlrXGXlaazHiZAHURaH8QV6hem/OokGB3Qq19Q9WM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7ebm9M5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DCA606A326;
	Wed, 16 Dec 2026 11:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7ebm9M5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828871F01568;
	Wed, 16 Dec 2026 11:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420395;
	bh=GmCGzBLc9jZp6bnE6wwBUZLzf1nAJAb9m7f+G5e0r3s=;
	h=Date:From:To:cc:Subject;
	b=e7ebm9M5gxXHm0FBv5O5Lvx3vSQJt+PG5wSX8gxZqgWI+3b7zNiZ+4Fzp0NzFfPXQ
	 ve3jdd8uvYo0+F0AaQD6/62+6NjdloDWmBmZ+hzzn4ZuNfQk8atFzgY7WSbZZHu2hN
	 Wbb9GcbRkyh6X3LgRninsjHTMQsiXFLGah3uskD10z/0/9YoGf8+JFFjeauXhi0Yp1
	 +knpbaurUVX7pPhChhDgJbgmqtaLKk43vUAKAGNbncbsKGdSOuHNAX/kilrq5XIr1B
	 LyeIl8UmX7RTrdc521FE4oLgQj+v/gTVwxLtqmtOl4M7zC/yDeoFxjKY/LOlXaYO8W
	 Z0s9pExJNJICw==
Date: Wed, 16 Dec 2026 12:26:32 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org, 
    Peter Hutterer <peter.hutterer@who-t.net>
Subject: [PATCH v3] HID: hidraw: wake sleeping readers on HIDIOCREVOKE
Message-ID: <s623qqs2-75o7-88o9-5450-840opn82q559@xreary.bet>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

From: Jiri Kosina <jkosina@suse.com>

hidraw_revoke() only sets list->revoked. A reader already asleep in 
hidraw_read_report() is not woken, and its wait loop never looks at the 
revoked flag, so it re-enters schedule() after any wakeup. 
hidraw_report_event() skips revoked lists, so such a reader never gets 
data either and stays blocked until a signal arrives or the device goes 
away. poll() waiters likewise are not woken to observe EPOLLERR | 
EPOLLHUP.

The revoked flag is also only checked before read_mutex is taken, so a 
concurrent HIDIOCREVOKE can be missed: an empty non-blocking read returns 
-EAGAIN instead of -ENODEV, and readers queued on read_mutex can still 
copy buffered reports after HIDIOCREVOKE has returned.

Check the flag under read_mutex before dequeuing every report, including 
after the reader has slept and a report has arrived in the meantime, and 
in the wait loop (which runs after add_wait_queue() and 
set_current_state(), so a wakeup cannot be lost). Make hidraw_revoke() 
wake every waiter on the device wait queue after setting the flag.

hidraw_revoke() deliberately does not take read_mutex: a reader holds it 
across copy_to_iter(), which userspace can stall indefinitely (e.g. via 
userfaultfd), and HIDIOCREVOKE runs under minors_rwsem, so waiting for the 
mutex would let an unprivileged reader block open/release/connect/ 
disconnect of all hidraw devices. Only a report a reader had already 
dequeued before the revoke can thus still be returned.

The flag is also read locklessly by hidraw_poll() and 
hidraw_report_event(), so use READ_ONCE()/WRITE_ONCE().

Use wake_up_interruptible_all(), as the waitqueue is shared by all open 
files for the given device, and plain wakeup would stop after processing 
the first EPOLLEXCLUSIVE waiter.

Fixes: b31c9d9dc343 ("HID: hidraw: add HIDIOCREVOKE ioctl")
Signed-off-by: Jiri Kosina <jkosina@suse.com>
---

v2 -> v3:

- fix for situation when hidraw_read_report() could still copy a report 
  after HIDIOCREVOKE returned 0 (spotted by Sashiko)
- fix for a situation when a reader holds read_mutex across 
  copy_to_iter(), and userspace can stall that indefinitely with 
  userfaultfd or FUSE (spotted by Sashiko)

v1 -> v2:

- use wake_up_interruptible_all() (spotted by Sashiko)
- fix a case in hidraw_read_report() that could lead to lost wakeup 
  (spotted by Sashiko)


 drivers/hid/hidraw.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 8615a6a387df..bb3e97e90196 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -41,7 +41,7 @@ static DECLARE_RWSEM(minors_rwsem);
 
 static inline bool hidraw_is_revoked(struct hidraw_list *list)
 {
-	return list->revoked;
+	return READ_ONCE(list->revoked);
 }
 
 static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
@@ -62,6 +62,11 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 	mutex_lock(&list->read_mutex);
 
 	while (ret == 0) {
+		/* checked on every pass, including after sleeping below */
+		if (hidraw_is_revoked(list)) {
+			ret = -ENODEV;
+			goto out;
+		}
 		/* nothing to wait for, so no signal check either */
 		if (list->head == list->tail && nonblock) {
 			ret = list->hidraw->exist ? -EAGAIN : -EIO;
@@ -76,6 +81,10 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 					ret = -ERESTARTSYS;
 					break;
 				}
+				if (hidraw_is_revoked(list)) {
+					ret = -ENODEV;
+					break;
+				}
 				if (!list->hidraw->exist) {
 					ret = -EIO;
 					break;
@@ -89,10 +98,10 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 
 			set_current_state(TASK_RUNNING);
 			remove_wait_queue(&list->hidraw->wait, &wait);
-		}
 
-		if (ret)
-			goto out;
+			/* re-check revoked before copying a report that just arrived */
+			continue;
+		}
 
 		len = list->buffer[list->tail].len > count ?
 			count : list->buffer[list->tail].len;
@@ -435,7 +444,16 @@ static int hidraw_release(struct inode * inode, struct file * file)
 
 static int hidraw_revoke(struct hidraw_list *list)
 {
-	list->revoked = true;
+	/*
+	 * Don't take read_mutex here: a reader holds it across copy_to_iter(),
+	 * which userspace can stall indefinitely, and we run under minors_rwsem.
+	 * Readers check the flag under read_mutex before dequeuing each report,
+	 * so only a report already being copied out can still be returned.
+	 */
+	WRITE_ONCE(list->revoked, true);
+
+	/* kick readers and pollers sleeping on this device */
+	wake_up_interruptible_all(&list->hidraw->wait);
 
 	return 0;
 }

-- 
Jiri Kosina
SUSE Labs

