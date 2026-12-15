Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347283;
	b=IfLz6be78LcQsi6+oIhkNKNNtbgCtmHI5ZCPgPeox+aIYiRoJsUMnj0hkjBRp8/2p/Pl
	 6EEIforrp1BFEX7ZAkidHEKnv7KtoXOjG+q9wKVVlPXCuy/c9evXW62YBaH/I0VOWy8MT
	 uRXVzk5BMNv2QAME0denVA44b/2CoHmJvxsNnOPoy8R3yF7kSUYGW1vt/MzI29uUXf/L6
	 B/9rmnHeUtNN6E7GsY/sfoQxWjPPP+qXCT4s6uNfmHGekgq/MY8HkylF3lzJe2MKnQwps
	 YTBiHQczWmFwKDDSskGYBcRY95SthfDyQlPrIHftEYlPnWZmP0E3MNUzUTSdR+lbkjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347283;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=TlXRz6LAdTss5LA2k/6L7RI2nt8lyTh8kDqZbfsynXI=;
	b=bfzOpD/m4a0cKonz8PZv4Q8agiHNVX0xP+FqwFYuj077+ClhbOLef91mEXfJOAcb4Yhg
	 mUjxyn2SPmiJwCGDWD4CnPB0ERS35a++J1ySZbRzzcN9Rd6zWj3kMLLmc5u5eDdJi1X7Z
	 YA9C2xMXc8VRZGokNZYQGDgkfTtK5Yy7O217t3mtK88v29UcdjHfiSpwBaFCYgTqhe5S/
	 W+WifmRCZkHE70Q9F86XAg7TUK528wBj1SrGt/U/HY4ImQQXZ1AJax4PZs61BRlm0JDbH
	 uuX+HYcqRohnQW+oOBVu8g4dk6lTo6m7uhlOMtUNW/lF4+mz7zYLcv/yfk91dHnWf4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAL37GIK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E0F606A31F;
	Tue, 15 Dec 2026 15:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAL37GIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A591F00936;
	Tue, 15 Dec 2026 15:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347282;
	bh=TlXRz6LAdTss5LA2k/6L7RI2nt8lyTh8kDqZbfsynXI=;
	h=Date:From:To:cc:Subject;
	b=BAL37GIKbqV//TCAIrR3cFJAs0lDrEmzuCCGgst32dbJSqoRKxNGjttfs95pB9t1f
	 Ryei+vZVLlsNoz14vfCt0ZjqfjnyytAcINm7zzjoH46OVc+B1J2AE4Nz3HaR0dUmYO
	 K9W5BGdlkUfbeb5Rw4D1MxrFtzGLwZClQnacBpDtRhG0xpjM6cA48pLt3GZcOwd5fY
	 vQVzTyM/i1aYXuE4Ign2QuM1Wi/t1G8MCHffY2y9sgwu2h75ELlv7AC6kzaubNWewy
	 NDpipyGMP8f2xBUerTI8AVbX81d6uokzIs1CnpgqOsMQHK6AQxy4WTt7T8skJc9zet
	 86tBrGBXEruPQ==
Date: Tue, 15 Dec 2026 16:07:59 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org, 
    Peter Hutterer <peter.hutterer@who-t.net>
Subject: [PATCH] HID: hidraw: wake sleeping readers on HIDIOCREVOKE
Message-ID: <so9q5764-6425-6762-pqn4-8pp670nr9899@xreary.bet>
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
revoked flag. hidraw_report_event() skips revoked lists, so such a reader 
never gets data either and stays blocked until a signal arrives or the 
device goes away. poll() waiters likewise are not woken to observe 
EPOLLERR | EPOLLHUP.

Wake the device wait queue when revoking, and make the wait loop return 
-ENODEV once the list is revoked. The flag is now accessed locklessly from 
several contexts, so use READ_ONCE()/WRITE_ONCE().

Fixes: b31c9d9dc343 ("HID: hidraw: add HIDIOCREVOKE ioctl")
Signed-off-by: Jiri Kosina <jkosina@suse.com>
---
 drivers/hid/hidraw.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 8615a6a387df..b4eb3efedac7 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -41,7 +41,7 @@ static DECLARE_RWSEM(minors_rwsem);
 
 static inline bool hidraw_is_revoked(struct hidraw_list *list)
 {
-	return list->revoked;
+	return READ_ONCE(list->revoked);
 }
 
 static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
@@ -435,7 +435,10 @@ static int hidraw_release(struct inode * inode, struct file * file)
 
 static int hidraw_revoke(struct hidraw_list *list)
 {
-	list->revoked = true;
+	WRITE_ONCE(list->revoked, true);
+
+	/* kick readers and pollers sleeping on this device */
+	wake_up_interruptible(&list->hidraw->wait);
 
 	return 0;
 }

-- 
Jiri Kosina
SUSE Labs

