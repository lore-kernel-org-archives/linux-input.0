Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434892;
	b=qFF7049tNfjXL+jfTImicoG/0wapxVa81HrY83z45F0OHxuJ/Z9vMwFT1f340VOo8U08
	 nvnmxzrljgtJMZxv6+c/pr3kF3UbMBMoyZLXVU13YwOAXILCNNLxUCmUlbQPAhRiBNIft
	 W/WgM2zG7FU8vX02RB+wIunKpFlTAzr0+ePmXtBIxrx2Ql/VSvVSEdqyeq1W+PxsAC7Dn
	 Msy8BFzLLEC16Ju4vEoOU/ssKqaS5h+J+95R/kUbqcQTPM3MHre5kcpeviJ1AUGpk9kB2
	 AuK6T1PXhG5F6rxsiTTbm9PeAjWUtJRf4tKC8U+aj8UaF68zuh6YiEz/WI6SSIbY18g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434892;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=GuRwXkwDnzs0E+dpZexC2QHcZku41U5ugOeapFlrdtQ=;
	b=HzTw0o+z4NYZ7QzZThBa/PUMrOgqlHlkjf5bup4HiBp2ho0xyhAuYc69ygH8zYMEXrMR
	 jDdayRj5kumEccVBub/kWzqoZwyOes1dYk1hvd40nJVe+VTC9oonsXL5ssKxMeNJ4k4uU
	 WlT2fPlgzi1yOntZ6f0w6qqpwniYmEmaSfUgA7sKX7cncNh8gXWD8saT8n6c+l/c8sNwJ
	 7AW/zJVKfgraxq97sxzZjLc1rlIcFxvOyyBXd3a5f+PICPlA/ECdrvT+eSQBRss60709n
	 FKgTVl9rPBBUTyOSS4YEkb7XkZMGvIzH2AIGoFxD9MjaPyVuZykR132q7n9vIFuicTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrJbPZyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED256606A320;
	Wed, 16 Dec 2026 15:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrJbPZyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DD091F00936;
	Wed, 16 Dec 2026 15:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434891;
	bh=GuRwXkwDnzs0E+dpZexC2QHcZku41U5ugOeapFlrdtQ=;
	h=Date:From:To:cc:Subject;
	b=ZrJbPZySa/ec8p1dfXqmEmhGoynYd7Q5RP+iP6auuG14Z3zgYM38tqQyH+k937a1m
	 Nnc2PP5hMSzt1t3N0+nX/oCBRzKk1DOW3RUuFafayx99BBgg0R/VcIVD5FouZFMZH+
	 w7QeT8Y1bc/6QgZG08pO9EY/IUo8GDghRhtQiguv6GHRO5jbqSHLP2M3No35Oytqw9
	 AFH32drVlL/KiMGpE8pm3cuTC2bBs24mpVEAmBWuXYyctehRaJ26qDuFX15WJiikuW
	 JupWEjipDUBQ4E+M/PeLYpWDwRItVndyGdC9p8eT5YRRvP82wQdoQyY+B52IHlbLBg
	 K+7q+/tDHb52g==
Date: Wed, 16 Dec 2026 16:28:09 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org
Subject: [PATCH] HID: hidraw: fix hidraw_instance() race with disconnect
Message-ID: <r72s23r6-2pss-r286-338p-4p4r529n8057@xreary.bet>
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

hidraw_instance() reads hdev->hidraw twice, once for the NULL check and 
once to dereference it, without any protection.

A concurrent hidraw_disconnect() can clear the pointer in between, which 
turns the dereference into a NULL pointer dereference, or can drop the 
last reference so that drop_ref() frees the object while it is being read.

Load the pointer once with READ_ONCE() and do the access inside an RCU
read-side critical section. drop_ref() frees via kfree_rcu(), so the RCU
grace period keeps the object alive for the duration of the access. This
matches how hidraw_report_event() already reads hid->hidraw.

Fixes: ede179fbd571 ("HID: hidraw: Introduce hidraw_instance() helper")
Signed-off-by: Jiri Kosina <jkosina@suse.com>
---
 drivers/hid/hidraw.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 1a2ba9f81f31..8892fbe4d9dd 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -773,10 +773,21 @@ void hidraw_disconnect(struct hid_device *hid)
  */
 int hidraw_instance(const struct hid_device *hdev)
 {
-	if ((hdev->claimed & HID_CLAIMED_HIDRAW) && hdev->hidraw)
-		return ((struct hidraw *)hdev->hidraw)->minor;
+	struct hidraw *hidraw;
+	int minor = -ENODEV;
+
+	/*
+	 * hidraw_disconnect() can clear hdev->hidraw and free the object
+	 * concurrently: load the pointer once and stay in an RCU read-side
+	 * section so it cannot go away under us.
+	 */
+	rcu_read_lock();
+	hidraw = READ_ONCE(hdev->hidraw);
+	if ((hdev->claimed & HID_CLAIMED_HIDRAW) && hidraw)
+		minor = hidraw->minor;
+	rcu_read_unlock();
 
-	return -ENODEV;
+	return minor;
 }
 EXPORT_SYMBOL_GPL(hidraw_instance);

-- 
Jiri Kosina
SUSE Labs

