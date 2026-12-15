Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347350;
	b=1Wl8ZCMv1AglVhedAv0QUJ0+Dqtrtrm/0FLI8fPD0RwJJLMwrKsfJpkxDyvvnANK3OL6
	 lwCausUpAEMVHezMODhFdGFc9GE2yZ6MOkYOrMu88SizuM4yN++Qd3WVcR4AfAuFK6rUy
	 oVOAv2YyLVmC/+QTBDW7TRuhZrvV6KsCkfMN1l1K4FXEUzKx4hfz6tVWW588YdCcnViNG
	 UtKvlohuhIzUeSxUT3XuYod7u/bWbn4H+LRbKplHuVKcptLFhF0xX8lK1cUUFs4FU2gC/
	 wHOPdg/8wyadI5jqjz1F2C3x4U7wiXnm7IX6Wb1t0wNacMedjZW7oT2bISRktQhCYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347350;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=3jEXBF+eJIG811MiiqT+o2S0ZF7HvwoTelTuf+niV5s=;
	b=OWihIQJHUn5b29V49oyV4oJvYSF1CVnl3K99x6t+GyBfjweZi/tml7opLMlaLoqTEWW2
	 pBNm7GvaZRadAtlQVJN4QtNmgIceyy1NA5ysAhE7NfjbZOQwoXoRZ3WgnQlWjdQ2SNUz8
	 rcNtwfp3yZHTFqC7RpPBq9T2hi326YkksiaQu2neSPLSOWdjdcpmp3wCAl+WXnM46iBWz
	 kShy0OFotZkwbx0UCukUN4iT0Ik8DWts+tDW32OhSAf+Rhh2qAlso34V9EacUf8gmF8Nr
	 5ZkjjNkJerUzWmp0XvimKxwUGNmXDpEhmXb00zTsxq89HuYImsmaM9FAQ8R3HEp50qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkPDBZS4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B6A606A322;
	Tue, 15 Dec 2026 15:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkPDBZS4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98BBE1F01566;
	Tue, 15 Dec 2026 15:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347350;
	bh=3jEXBF+eJIG811MiiqT+o2S0ZF7HvwoTelTuf+niV5s=;
	h=Date:From:To:cc:Subject;
	b=BkPDBZS4y5k6rEbOCi0KNI3Kw/4PLjxyvF0yP+ze1UmsXE9Gmr9wcat/v5Cag1U6c
	 exbDSL2R5qWZFTTuMGQyn8uYgX5e84cWz9bkw72YeMo9f2JFxJvesZtZKBfr1tPu3g
	 x+rgbmQ8PTrw5ZqFPeS0yTUir+D4OvvFwxr+YgvuQLAqD3rviVB67uIZORYlCWzlZF
	 DvVJIGMG06+Ub9heg9LbX5Hl6JRcRYzeT0eHfQ80qi+rYqmrcAA4Q7OC32IJ1NQmqw
	 mIg/F8WF1lXgbormWE3BwRpKGWki6Lt9avQ1keRl6txA3/aaluyYkEwmxN9BObCOxH
	 TGiE5l1cfBE7Q==
Date: Tue, 15 Dec 2026 16:09:07 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: linux-kernel@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
    Peter Hutterer <peter.hutterer@who-t.net>
Subject: [PATCH] HID: hidraw: allow fasync removal on a revoked file
Message-ID: <09s521n3-s59n-83rs-p7s1-15p28r6q27s2@xreary.bet>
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

hidraw_fasync() returns -ENODEV for a revoked list regardless of @on. The 
VFS calls ->fasync(-1, file, 0) from __fput() to unlink the fasync_struct, 
so if a file with FASYNC enabled is revoked and then closed, the unlink is 
skipped, the fasync_struct is leaked, and the list that anchors it is 
freed by hidraw_release().

Only refuse new registrations on a revoked file; always allow removal.

Fixes: b31c9d9dc343 ("HID: hidraw: add HIDIOCREVOKE ioctl")
Signed-off-by: Jiri Kosina <jkosina@suse.com>
---
 drivers/hid/hidraw.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index b4eb3efedac7..35697674cbbd 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -378,7 +378,11 @@ static int hidraw_fasync(int fd, struct file *file, int on)
 {
 	struct hidraw_list *list = file->private_data;
 
-	if (hidraw_is_revoked(list))
+	/*
+	 * Removal (on == 0) must always go through: the VFS calls this on
+	 * close and the fasync_struct is otherwise leaked.
+	 */
+	if (on && hidraw_is_revoked(list))
 		return -ENODEV;
 
 	return fasync_helper(fd, file, on, &list->fasync);
-- 
Jiri Kosina
SUSE Labs

