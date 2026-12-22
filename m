Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925654;
	b=ZcxD6tk7RBXzFj2OsCT/jdS0bonZEOkZdAvJpi/S+HUmgnq8FKlq366PkBp84EIezdtA
	 lQtcK9e+PgMZGhU4gXAHqblZCAUOQSR5oPIbkYPEbSL0YDxVLfl8aoYTpOuGKC47xix+Z
	 v0TpdUWZwz//TLgfiowCS/qi5gkjnYaeW3ICCjT3pg6Q2rhqlEqUp66FBCXGYC7xS8lfG
	 o5f38VWFZBGZh/4oTqSCiRKXcPE1Usm43IGbui8WUi941/8qeta41N+t32J/pSE3Z+ClG
	 3d1A3pUwg2lJdfxw69pCA6OW8eoL6ffbvBjhUmPVmljySSAyBdcT+ziYE875fuSQZaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N24A8FASe6y7bwVwZIFJNhS1ZPGPajCUqoZqCdhvX7c=;
	b=hTUa68juNEGIiiiznytip+0Zmr9z/aLPvD0Yd4vRnZ5dPcDOF1FGw3vJyaT5YNpKALnG
	 3/gAZx1Pku17Bh5e4rFMiY67cLHeefz2t/DgFUsBoaZFEpESpUDL90wpzxSmFphOsYStV
	 kSnCAzQ3g7pZgGcscUnZmp5pgUFGmMDRWl0VoW+w0WRxSQ10yalR49oDvynlux6OM16s2
	 rekCCube5E17g2JSwvqDHA3KzdXHkhAVJtMN5muRrSRsGGbSv/LD6Q9hc+XGgawFOjPDh
	 EMW6jCTaC1p2LJV0SC6mNJbNMxEMlYJnrGXjk0/0qd1xJHFgzwXqSPA9kTKD3K5ladQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdWRd2ua;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAFB60A6F70
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 07:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAFB60A6F70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdWRd2ua
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso4782115e9.3
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 23:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925652; x=1798530452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N24A8FASe6y7bwVwZIFJNhS1ZPGPajCUqoZqCdhvX7c=;
        b=CdWRd2ua8jAam8WyCjMqbxtPEvwSk9uvv9i8A6jU53GbJxWfONkzHMZvJ/D4KHZphA
         sY66W17cF1AqQ74uvoSEiI7RQB3rFIxldVrzA2MS/PVddGf0KvYRHxLqJAe3f7YtMJD6
         OK3XQYDcIhC6XGQjXq9xDt/R03ISaD/7Swt+xhB9oeGKujeXtrkacq4OJgATspL6We2K
         YKL9Hw7BQ2m2rGB2oizSDHnxyYb7ZX/UsDnKyM8g43Y/dZiFJuwMh3IT7VlPMbp8U4Eb
         dV+Uf2Dq5+6JIZN/px2ySw2XeSCnSxFOp8loj+35iQ9RXtxDW3F4ExZ11vulDEhDp5ry
         XQ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925652; x=1798530452;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N24A8FASe6y7bwVwZIFJNhS1ZPGPajCUqoZqCdhvX7c=;
        b=qiUO1nAHQaqos93QTzit+id2CdFUbbzx0UCkTRh8Dd61sSgmSameUe+Q7v2jVma/5e
         MdKRJ0ky/C1wSV/NlbgYvzlp+IyxMh/87Naom/GxPAyZXv/7jk/ssMBQ6JBhW92jRsvp
         8v8EV3j4+bqUgKrs1c0QKC8sLkftgd5CJ4Gch8MFw5ZkKMoFByWMUfk0xMF6uPHqeACF
         vRGzD4bTQLMYBJInyY7hsrIWkeGOrorAQFWNpUNZKBW3ny4JliPFP2H4pBHVoiVo5NU2
         niOzLUYYdau1avfVb54Uud7vOXqm3XhlDY+sJir9gWFUabDBLT9Y9Elv0Ok8373gKlK0
         f0cA==
X-Gm-Message-State: AB4q+uGgXVnYzlSlsRaUyDyRr0Xdi5UaBH9JG0XKgLBRxw48skBnpaLq
	4/0JOOq0qDpET44kOi5L29Pmhxjui6T4Bh2Ata6nM91wkBwWszAWjX5bHLLUGRyW
X-Gm-Gg: AZFdTZd/hPBieBG1pWR8fGTwlTtiWfJ3bxc7E7I62bH0Fj/1v8fSfdEDWimvotJ/mpT
	V05ToXuPuiWy/Y2YOsufkVMh4EF0VpcjFzVcNnJfgvrhTxkyZKd7Nghj6gDbwHQXbgRPcPzrB9b
	Eg5PSlC8kvVC3cwtaCsIVhTVYmTsboeX0DOO3lg1+swR4rzJB2nmuW6GzbJILJ+oluA6ecIV5WE
	Kzv3In0RczC+o1wkQY5k3zLGT358WbAK54VhZ685OBZSz8GskLmxPSsOFcwmQuPyxoQ9D6mWxd8
	LfozUPM9Yo5VTwTH+nqcsNWRE3LNYBd3O0IfDNeKqTnlGOS/K55VB40ZnQq6zekq27tEkjj5S3v
	Pp5waXVBdcohatdiGARj9+nWErOmpIN2p5D3Q6/HdIUd4b5ZHcaHgcSBxzbqx47jGraPERfYKHz
	LFAbur6fhTrutVwDwfQSdXZLMED0knR/aV8FIhvN9korRqv9IDwH2ItsaO/CrR3PcnR1S15qJSE
	1PXhWOPNGWuL7uo/2eaUjZ8oYk35YWFJKi7cx4InUBIBs2QJ4jyXLA3tj4WhHm9oz80QVHpZDNU
	XKxvAmBQ2nla7PtCv9kV0Plgn2j9waqT27oWyaz1W1vBJr/3M9iU7L+1i2alQISYk+48FXFSHA4
	QtfU/l38rjguXM8fLf/MtwQ1e5Ods
X-Received: by 2002:a05:600c:1989:b0:4bd:972f:d342 with SMTP id 5b1f17b1804b1-4bdcf8c93eemr19164275e9.16.1797925651997;
        Mon, 21 Dec 2026 23:47:31 -0800 (PST)
Received: from directelite.dmsas.sda.sas.junta-andalucia.es ([159.147.189.77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm272886495e9.6.2026.12.21.23.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:31 -0800 (PST)
From: =?UTF-8?q?Pepe=20Garc=C3=ADa?= <jose.garcia.robles@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Pepe=20Garc=C3=ADa?= <jose.garcia.robles@gmail.com>
Subject: [PATCH] Input: usbtouchscreen - release Elo touch on untouch status
Date: Tue, 22 Dec 2026 08:47:23 +0100
Message-ID: <20261222074723.594658-1-jose.garcia.robles@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elo_read_data() reports BTN_TOUCH only from the Z byte (pkt[6] > 0).
Some Elo 2700 IntelliTouch controllers (04e7:0020) send the untouch
packet with the last non-zero Z value. With these controllers
BTN_TOUCH is never released after the first touch: the pointer drags
instead of clicking, and libinput sees no new touches after that.

Packets read from such a controller with the driver unbound:

  54 82 d5 0d 1d 02 3a 00   touch begins
  54 81 f8 0d cd 02 14 00   finger down (sent while touching)
  54 84 f8 0d cd 02 14 00   finger lifted, Z = 0x14

The same panel works on Windows with the vendor driver.

Check the untouch bit (0x04) of the status byte and report the release
with zero pressure. Controllers that already send Z = 0 on untouch work
as before.

Tested on 6.18.19 with two 04e7:0020 controllers:
 - one sends Z > 0 on untouch. Before: BTN_TOUCH stuck at 1. After:
   one press/release pair per touch, and slow drags are not split.
 - one already worked. It behaves as before: one press/release pair
   per touch.
Build-tested on input/next with W=1 and no new warnings.

The problem was diagnosed, and this change and changelog written, with
the help of an AI coding assistant (Claude Code, claude-opus-5-5). It
read the raw USB packets from the controller with pyusb, captured the
evdev events, and compared both with the driver code. The tests were
run on real hardware.

Fixes: d2cc817a7697 ("Input: usbtouchscreen - add ELO IntelliTouch 2700 support")
Signed-off-by: Pepe García <jose.garcia.robles@gmail.com>
---
 drivers/input/touchscreen/usbtouchscreen.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/usbtouchscreen.c b/drivers/input/touchscreen/usbtouchscreen.c
index 0bbacb517c28..a275b4251d8a 100644
--- a/drivers/input/touchscreen/usbtouchscreen.c
+++ b/drivers/input/touchscreen/usbtouchscreen.c
@@ -1158,8 +1158,19 @@ static int elo_read_data(struct usbtouch_usb *dev, unsigned char *pkt)
 {
 	dev->x = (pkt[3] << 8) | pkt[2];
 	dev->y = (pkt[5] << 8) | pkt[4];
-	dev->touch = pkt[6] > 0;
-	dev->press = pkt[6];
+
+	/*
+	 * pkt[1] is the status byte; bit 2 is set in the untouch packet.
+	 * Some controllers send that packet with the last non-zero Z value,
+	 * so Z alone cannot be used to detect the release.
+	 */
+	if (pkt[1] & 0x04) {
+		dev->touch = 0;
+		dev->press = 0;
+	} else {
+		dev->touch = pkt[6] > 0;
+		dev->press = pkt[6];
+	}
 
 	return 1;
 }

base-commit: d23ce7cdbec182e4f6f4c80847b7e386c9caf587
-- 
2.47.3

