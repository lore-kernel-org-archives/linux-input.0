Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378758;
	b=YCbPTszWHTIiRbXv9S5WuxDJYkohwDASIffiJ8fcfK67Zwp/8irAfdfhADPlKitDHts6
	 JID/BCRYtaVTMAkp4bgZss65Af5cuJRUf4mbXiPAQlYknyKxjOQPvsQtQbau9FGpx2WG/
	 hctqm0i/wNTJJGersxe18PFqhhVWm2dPELS/E6uS+JTSrrizJmo3UlJqBWjWpszK3nHX/
	 pnGpO4O/2+xdjVhrO2jTfxyCpyTVRrXYOZPTXn0HgZq4TC+a9BWs8+FIdR1giGKPY3Y9L
	 LqL3gTY8rc49bcpGKXGDAd2kH5/msDXAy87kwjdoJWJO3hfVI5ECU2TyHaV2uifVY3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378758;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=vYp/aw0HcBmYlIuGnoIv/yr66Y7MUTv/ygMCUAAbeg4=;
	b=uxid/NHLcl+eCr7q3R+4Ru9YGs0P/6345B40rBYuN9U3gj/nQPaW6RbN2EsiNgk7sq6y
	 0eflcG3wr2eJWBXv5vDnGcyg5NNqPBtA2/9Cjqnyb7zW0g/9QZgQA1cUg19zHbjWoVApj
	 QUHVtRBvvUYHVjEcFCzkPJ9nTzzmTFNwCLBscEOoDi9re+kkgRp02U+bCUk1ti5zFlfep
	 z9+aG7efPo/w+5Ty67y5yXPVQ9Yo9Cyln+oyQd4aaqcvs4aX0mI0fyneQyzRrYHB8biME
	 hsSiUVQfuNkUQ6reQpMLTq4BTt5W6NFLq40MFQ3YGEifBuirOBbqakx37pIqzHaXzqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9Tm3wyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C249606A31D;
	Tue, 15 Dec 2026 23:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9Tm3wyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 959D51F00936;
	Tue, 15 Dec 2026 23:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378758;
	bh=vYp/aw0HcBmYlIuGnoIv/yr66Y7MUTv/ygMCUAAbeg4=;
	h=Date:From:To:cc:Subject;
	b=O9Tm3wyYEJg0W15QUF9ZNp8QvCgJ+swf52/irycyzfJeSa8qshdVD6HdZrEvhr8b9
	 Ti3MmBXxhkEJhheKaxv+M63dt2b6qUySel3HWKfDlAg4Vndz7dvtogNIAvhXgcL5Xx
	 I7X7PuxGKpzFvgulGLz50nDtkQoXGUOqNghtwpZa2JjbFK540lw997uKAQCnpVHFgS
	 W3F1FgAIs96aoV2QpaxshUmnguZwjuD32V+HFr4D1ELULRTTWLXe9a64NWyFz9kjVU
	 EWt1KrLxh+8HrEskOaDGCNk67fDDXm9k6i8Nsgedrq/98ceiEOSLDtxPDyI6zCBJ7S
	 MGFpAaaQviuxA==
Date: Wed, 16 Dec 2026 00:52:34 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org, 
    Peter Hutterer <peter.hutterer@who-t.net>
Subject: [PATCH v2] HID: hidraw: wake sleeping readers on HIDIOCREVOKE
Message-ID: <25qonq47-7rn2-r101-91n8-s2n76o811492@xreary.bet>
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
copy buffered reports after HIDIOCREVOKE has returned 0.

Check the flag after taking read_mutex on every pass and in the wait loop 
(which runs after add_wait_queue() and set_current_state(), so a wakeup 
cannot be lost), and make hidraw_revoke() set the flag under read_mutex 
and then wake every waiter on the device wait queue. 

The flag is also read locklessly by hidraw_poll() and 
hidraw_report_event(), so use READ_ONCE()/WRITE_ONCE().

Use wake_up_interruptible_all(), as the waitqueue is shared by all open 
files for the given device, and plain wakeup would stop after processing 
the first EPOLLEXCLUSIVE waiter.

Fixes: b31c9d9dc343 ("HID: hidraw: add HIDIOCREVOKE ioctl")
Signed-off-by: Jiri Kosina <jkosina@suse.com>
---
 drivers/hid/hidraw.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

v1 -> v2:

- use wake_up_interruptible_all() (spotted by Sashiko)
- fix a case in hidraw_read_report() that could lead to lost wakeup 
  (spotted by Sashiko)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 8615a6a387df..5a42151f127c 100644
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
+		/* revoke takes read_mutex, so nothing is copied once it returned */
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
@@ -435,7 +444,17 @@ static int hidraw_release(struct inode * inode, struct file * file)
 
 static int hidraw_revoke(struct hidraw_list *list)
 {
-	list->revoked = true;
+	/*
+	 * Take read_mutex so that a reader which already passed its revoked
+	 * check has finished copying before we return. Sleeping readers drop
+	 * the mutex while they wait, so this cannot deadlock against them.
+	 */
+	mutex_lock(&list->read_mutex);
+	WRITE_ONCE(list->revoked, true);
+	mutex_unlock(&list->read_mutex);
+
+	/* kick readers and pollers sleeping on this device */
+	wake_up_interruptible_all(&list->hidraw->wait);
 
 	return 0;
 }

-- 
Jiri Kosina
SUSE Labs

