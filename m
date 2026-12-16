Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434971;
	b=17+gIT4VyXnLLtkkys/xzr6KjLVl+XTJQ7z+9l4yALMCB2cvni0TwR0ZsbTApz9SbXX7
	 CmgoNyBnGzXogJhRuahhMSA0paslGj9MNmf5r5KMs7wRp0T7o3A1CqKtq8em2JVkWMQ9t
	 +dpqu2smkMaebgcpYsAnp6qKHW3KgPa7DpwMY1uj0VYkV+Nz7eAmBFD8px9E3XNWnfLoe
	 rb06OlQqTAfcpKQkqhHiiGFJkyspajfSi1TqduHcGupRJW1E2AMlnM2k6978zCGv0SPZz
	 QjtAUONN1Qkb42JjDSarD/LLy8jH6d241USmvsTyBxUhhmcqlkf44/JOIu86VTDjAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434971;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=deUZ/rkI1E8AAR8S2cMZ/xZDpdXd3IGCDbNiYr+PBKk=;
	b=b6Fiyr7LKcBDZcAYFPhKjDJr4LpgE3H5yk/IKRIbZMBPGhuqQRs37s32FLsr6KlUdlwo
	 kd8UR72TgmuuXaUFZQ6u0ogmLHhI1TtnTDUkwVf6Ss1goCu4s1qDkxiM3Swl8nhNedVLD
	 rvMsPJN3MlItXq201v0iJrc7lUmupdvy9Zm1YqsiZVNUXgWv0M/lvXbmkZInQq/lGr8Lz
	 Kura2ila6K/iUSs0SOTrSbuqdxBxm23bPVGVtRYwHKinqtS3OTDJzyAMVwuQC2bni/Q09
	 7PqkN1c+5wLH8/rGh55yLdyY+ThC/mAGZEbzym6s8UiQ09JL+1UdLOsCbF/Mcizy+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aihm3kzy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A26B606A320;
	Wed, 16 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aihm3kzy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C446E1F00936;
	Wed, 16 Dec 2026 15:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434971;
	bh=deUZ/rkI1E8AAR8S2cMZ/xZDpdXd3IGCDbNiYr+PBKk=;
	h=Date:From:To:cc:Subject;
	b=Aihm3kzy3JqXGyVQ51CGZ9UXIwQwNfd0STQTQRk9GBY5HCXlHif7abCG7GHRznhnd
	 enYsD9k1F3vLudbTRHuxFQL/wnNts8m3M1VKebidlWfirNOTqgWi+NW0Nswj4Jy9GL
	 xCHDayrZWADiM/YvWsWU2Q+lbqqF1cYs2vVx9eycTj6dvB3tdMZJzllIKDwyufr8Oo
	 aPE+blec9ENOsYfBVC2lYssoel3Jb/4YmQ5gr3nkyciMqIdijHMAdpd4eM7DjjHVxY
	 5yhPM3jNzyGubHKmfl9NuVwjXjENrQ9PIHUUzvveLnBe99O9Cy7KZH4uLkBaR5Yiaq
	 kaHR6F3vS3z7g==
Date: Wed, 16 Dec 2026 16:29:28 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org
Subject: [PATCH] HID: hidraw: zero the buffer used by hidraw_get_report()
Message-ID: <q60nrp7n-553q-oo66-6sp0-3856rs5o3p1o@xreary.bet>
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

The bounce buffer is allocated with kmalloc() and is then copied back to 
userspace for the length reported by the transport's raw_request() 
callback, clamped to the requested count.

If a transport reports more bytes than it actually wrote into the buffer,
or leaves part of it untouched, uninitialized kernel heap contents are
copied to userspace.

Use kzalloc() so that no stale heap data can ever be exposed.

Fixes: b4dbde9da8ec ("HID: Add Support for Setting and Getting Feature Reports from hidraw")
Signed-off-by: Jiri Kosina <jkosina@suse.com>
---
 drivers/hid/hidraw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 8892fbe4d9dd..65a9fb66a414 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -280,7 +280,7 @@ static ssize_t hidraw_get_report(struct file *file, char __user *buffer, size_t
 		goto out;
 	}
 
-	buf = kmalloc(count, GFP_KERNEL);
+	buf = kzalloc(count, GFP_KERNEL);
 	if (!buf) {
 		ret = -ENOMEM;
 		goto out;
-- 
Jiri Kosina
SUSE Labs

