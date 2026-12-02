Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197097;
	b=pMa4GMPjE6OtX8HnpxNPqHDQdMNqkvwvKpxpzFoeLEBEaUlcDnd4YYYaCYYyG1rkTZ9w
	 jt06b+3C6khkm7Y74mCS7tYkCSUpv7Txm90oRXQGWMwFFHUU22JsyFhRZPypAx7SKwRfb
	 p/Ecztj4Evyyc8Hyhz1qtR6IUQV6n6s3IFkf+sI3cJR8DGXARkDCnC6h8I6guxWaak93d
	 elg6BWBXb6xLfiNpUUL6fGudYPG3tSWSIxUjqAMTqgBctfhuF4116uxAWzYF+D3ln5uCw
	 aj/9VwM2PlzZJHiGEdb1SorNjyMJljcPSKFpL7knsue2u2IsaLP77kSwErlLb4lwWjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197097;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8kISoQtHjYh1G35QsIAmmashlIkKNPI44Khi+ntes9o=;
	b=gb/Xr2YtivZedqBK6e0PxrmCXHY1jlKHbrY7JkKaXh5w8+xhpI99XORCmHR6tUVBWsy8
	 PqdY0oPhWWscs44M+M3kGrwlQKIpQiW46/RL/P1HFLloVt//AcEsgs3opoA4kNOmwnibn
	 EilKYJ7lJVckGyfcEpTjNLPG1Yt33KKUTKwnFdWzCbPtElDTu3lCa7Tw+nwVKSGCs2L1/
	 5AHcq7SBOuQKAvwf1ZBm/Lkawzkz8HfJtEdTA72bQgRUM22+HjmMDlkOi0zposPG2giUg
	 yas3pkmZ8iV3ONcJQ20fR74KTzLvHSo/wFBSx6SYAEvzWlwKZLj+Qbdc6KSTFkGdLAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=h2oonD+P;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6AC0606A31A;
	Wed,  2 Dec 2026 07:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=h2oonD+P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=h2oonD+P4zPuw8cVAW4Dkpo6JHLqi7sp/v67lw8lelmVbL5V4QQmevfg/gvRDNSHgtoXMaNPH2Olf
	 QaFBWSnQsUhxVNUQkIlzQ6SJZX1e0LIBPSLigIKIIKVQdM2rY75bgWuist36mYoDIyzHSaFq1RKQpd
	 jauI+st+9mgfUb1A=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b0fcae48ac-939a2;
	Wed, 02 Dec 2026 15:38:13 +0800 (CST)
X-RM-TRANSID:2ee96b0fcae48ac-939a2
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b0fcae37aa-c5a14;
	Wed, 02 Dec 2026 15:38:13 +0800 (CST)
X-RM-TRANSID:2eea6b0fcae37aa-c5a14
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: keyboard: use scnprintf() for the physical paths
Date: Wed,  2 Dec 2026 15:38:11 +0800
Message-ID: <20261202073811.1447-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The keyboard drivers compose the physical path of their input devices as
"%s/input0" from serio->phys, which is a 32 byte string, into buffers of
the same size.  The composed string can reach 39 bytes, so it does not
fit: the path is informational and truncating it is acceptable, but the
call sites do not say so.

Because -Wformat-truncation is enabled for W=1 builds and COMPILE_TEST
configurations turn the warning into an error through CONFIG_WERROR,
these files do not build today, for example:

  drivers/input/keyboard/xtkbd.c:80:55: error: '/input0' directive output
    may be truncated writing 7 bytes into a region of size between 1 and
    32 [-Werror=format-truncation=]

Use scnprintf(), the helper that expresses a bounded, truncation tolerant
write, so that the files build warning free and the intent is visible at
the call sites.

No functional change.

Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/input/keyboard/lkkbd.c     | 2 +-
 drivers/input/keyboard/newtonkbd.c | 2 +-
 drivers/input/keyboard/stowaway.c  | 2 +-
 drivers/input/keyboard/sunkbd.c    | 2 +-
 drivers/input/keyboard/xtkbd.c     | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/input/keyboard/lkkbd.c b/drivers/input/keyboard/lkkbd.c
index f5c2267a2..5a7141719 100644
--- a/drivers/input/keyboard/lkkbd.c
+++ b/drivers/input/keyboard/lkkbd.c
@@ -624,7 +624,7 @@ static int lkkbd_connect(struct serio *serio, struct serio_driver *drv)
 	memcpy(lk->keycode, lkkbd_keycode, sizeof(lk->keycode));
 
 	strscpy(lk->name, "DEC LK keyboard", sizeof(lk->name));
-	snprintf(lk->phys, sizeof(lk->phys), "%s/input0", serio->phys);
+	scnprintf(lk->phys, sizeof(lk->phys), "%s/input0", serio->phys);
 
 	input_dev->name = lk->name;
 	input_dev->phys = lk->phys;
diff --git a/drivers/input/keyboard/newtonkbd.c b/drivers/input/keyboard/newtonkbd.c
index e60d1181d..675d744a9 100644
--- a/drivers/input/keyboard/newtonkbd.c
+++ b/drivers/input/keyboard/newtonkbd.c
@@ -75,7 +75,7 @@ static int nkbd_connect(struct serio *serio, struct serio_driver *drv)
 
 	nkbd->serio = serio;
 	nkbd->dev = input_dev;
-	snprintf(nkbd->phys, sizeof(nkbd->phys), "%s/input0", serio->phys);
+	scnprintf(nkbd->phys, sizeof(nkbd->phys), "%s/input0", serio->phys);
 	memcpy(nkbd->keycode, nkbd_keycode, sizeof(nkbd->keycode));
 
 	input_dev->name = "Newton Keyboard";
diff --git a/drivers/input/keyboard/stowaway.c b/drivers/input/keyboard/stowaway.c
index eade05542..a33166241 100644
--- a/drivers/input/keyboard/stowaway.c
+++ b/drivers/input/keyboard/stowaway.c
@@ -79,7 +79,7 @@ static int skbd_connect(struct serio *serio, struct serio_driver *drv)
 
 	skbd->serio = serio;
 	skbd->dev = input_dev;
-	snprintf(skbd->phys, sizeof(skbd->phys), "%s/input0", serio->phys);
+	scnprintf(skbd->phys, sizeof(skbd->phys), "%s/input0", serio->phys);
 	memcpy(skbd->keycode, skbd_keycode, sizeof(skbd->keycode));
 
 	input_dev->name = "Stowaway Keyboard";
diff --git a/drivers/input/keyboard/sunkbd.c b/drivers/input/keyboard/sunkbd.c
index 5a0020827..0c0179a1c 100644
--- a/drivers/input/keyboard/sunkbd.c
+++ b/drivers/input/keyboard/sunkbd.c
@@ -271,7 +271,7 @@ static int sunkbd_connect(struct serio *serio, struct serio_driver *drv)
 	sunkbd->dev = input_dev;
 	init_waitqueue_head(&sunkbd->wait);
 	INIT_WORK(&sunkbd->tq, sunkbd_reinit);
-	snprintf(sunkbd->phys, sizeof(sunkbd->phys), "%s/input0", serio->phys);
+	scnprintf(sunkbd->phys, sizeof(sunkbd->phys), "%s/input0", serio->phys);
 
 	serio_set_drvdata(serio, sunkbd);
 
diff --git a/drivers/input/keyboard/xtkbd.c b/drivers/input/keyboard/xtkbd.c
index c0b4978a8..256a2b703 100644
--- a/drivers/input/keyboard/xtkbd.c
+++ b/drivers/input/keyboard/xtkbd.c
@@ -77,7 +77,7 @@ static int xtkbd_connect(struct serio *serio, struct serio_driver *drv)
 
 	xtkbd->serio = serio;
 	xtkbd->dev = input_dev;
-	snprintf(xtkbd->phys, sizeof(xtkbd->phys), "%s/input0", serio->phys);
+	scnprintf(xtkbd->phys, sizeof(xtkbd->phys), "%s/input0", serio->phys);
 	memcpy(xtkbd->keycode, xtkbd_keycode, sizeof(xtkbd->keycode));
 
 	input_dev->name = "XT Keyboard";


