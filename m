Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950755;
	b=pR4/clxXwoJcBdyDHJJheHjDLzIxkVZetSJhSnanZhhEC2kuOSNr1eilIbdv0c69M3Io
	 ZNdH6kYFioI2K1JCqBJN5PadvQMQObhcZxhXnUeC3/GimxZ4y17j8WMxLHT/HatpyNjgF
	 ODaf7kWrKjhZRKLPENutYAtfwSpPKezxZ+MHMCzw0ure2J+ZRfZnzGDnTItyHWtMfjEP7
	 w7H5tXSr+fpCAMRguwDVtu1Rl/kp18tIwTHdf1bO6EsYa8hwrnQxQ9swSATMGzoXHcozj
	 mBJZpmIrZzI3eWocQGulD/8pJ0m/ZX/mqU0DUZ2v6Do4PRU0BKkNDdiUmMGZGoI0cKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
	b=ooA3h7Fz+/icCMAM0vDIYDwuRY2glPBdkBw5KGAMHlcnWo2YV6O7ROSSpxcNUs9lIZfg
	 eEN0DPv4mOG1B/8IJf1vk3J66rmBlOnN6J+Yh08IyZPUb+VbaceThQ00QRnwZ6A1ZG2uB
	 6faBlt36OzpUjFevIKFzithtWm3JAKk4f9IPjgwHQBA0FqDGnbZ23eRg9nLwbTSAYfci4
	 u2aX98gKTxFWZWpR0LQUqNOGJ2+dEdHW7Mnfrb0I+tQLkgalkY3tgfjb5gj31NXia4pWg
	 z9fuEO14A8TDmY36DWTtjXWnnwh38FEtvGOHCB+80Vji/NCdKuDZaaxvWiaOdUyLalA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peDqtUHN;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D06E606A682
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 00:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D06E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peDqtUHN
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so945477c88.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 16:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950753; x=1797555553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
        b=peDqtUHNDDnvMAUXNeZvO3LbCUryCpGn480+S7useQ7zLE0cXKNoajAiCKDYeVBbk/
         BKraLWr+FK8H+5W4rLQK1sGJ6ZXU0beQrpX2vFr2jj97pxua271oEcvyNnvxChb97q+p
         ML1ocD7J3/zrfUTVToH6sR7X71d9Lgi6yyHnv849xm1h7oFSW9rfFWcKFIeYEIUbaBwX
         Yv/ue3Rzo3DhuGsGcsV1bXQ/jNoj9MwtbJLxIHZuAgslEdwtRqYJ7fZcM94nfZOBNRs2
         EschA9zV2g8Jqfier2oOM342d8I7kATOZ5RxEjXcjybJ1E6YbEUJThrWL7fxeFMFveCk
         vSzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950753; x=1797555553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
        b=QgIIKQ6PM7KS32QlrVWU4OHVqBwj8CLtkJndx6c0zwfhnOSVFGHn6mSLvYFXGLIGnk
         s7JT0DYQPopzY0YlXkLuBJWlDXOPR38w3/HU5PjmMCmKlTVZswpFOnLGmkuCuA538Aym
         dCgoq1hFzKWau+rSXvq3QmrqsvyZu4XZayih0p27J9mvJUTEPISekREa5RryM6Iy1Yyg
         X2b3s2FkeufkuqlNqQtefu7legeAOy3fQNIpqJGsfO5NkUSBf2i8AguRyzDvsoO0dc51
         PSntLvWlUDF6Ad98mmLx+puKxwMCQS27Fiih/cStZyLN4eCuwWmFwAmnzLMhsWSyOiob
         bD2w==
X-Forwarded-Encrypted: i=1; AL+hErEsPQzhgFYNvPvWBb2BOuMcgQpPOrsGgReWXcA2uABEsuNUmwG7d9tWVMx1jHyLyUwymNi4cN9S7o4jzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z96q9JFi7kJle7O6eoNvebGu0CbO+ojD9kF8M1mtHtJESiGFgDP
	ao4oDQSaK0bPNRnOldRhxnOuAhVfIRYTk6abwk0R0c6z98hT0fC23WAX
X-Gm-Gg: AZFdTZd3SdHo9Ekndc4CcJ9ZPo6aflX6yMhNVDaG5xRZGncw+HfyBuJjiH2AfR3ruMS
	+Y99Mr4PjEF6+rGZrloh7DzkLHTTcsB171pREcYqlX7uMf1GX8KZBhb0uah2XUpLwjhpyNhYcuy
	w4kupvXvTYVYwIZXFDfK4JZFIbn2OvlDGMUIbRkj4gzgV68/dtispWo+dCUiIem/0nSDDf5T9kN
	F4AlVXJ8BnaqWNRKd5qCMMEUQPNWxzGr6Skcm6U6mfqJKJCPlXHJDCWGSh0fRAcM3RkZhaHUWoi
	4tLu4wFL/0+WQ8amYwo/hsObwAMVm3lkYCsmnKD31hUGYWLj348GyO65BO8zdQK93/TQ4QapPU9
	4yxYwM69XWHPRYVwEGXZnUIEvr0gUylgVoVhzSngqiJvzCN47fCvfv/MkSSY3rzWLJybVccxQuM
	aWX4L7MmXtR7gGuS0UAwHb/d7sqrcb9cf+RAQH+/UQhqI/STdw8Xo3OY18OgxPWtfF/2z2qmJqf
	TnAxXpz269QTfX2mitPD9gUyFwnVRLVLdpfNOn1zOFWYv7zwiia5rlhyg3vfTf6WE+zJpj4Crfh
	FFgOPfd52viCKcR9GXLvSXGGp8JR3dyf3GkZ5fvyQHdNhlmpO80qLxE6Z7VtgnGiBn6k4KHN+Ku
	XQ7At+bp6CsDTlJJI0UZ14pKsctT/Mzk=
X-Received: by 2002:a05:7023:e52:10b0:137:5b9d:cf87 with SMTP id a92af1059eb24-1b614c19e38mr1033347c88.0.1796950753316;
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Thu, 10 Dec 2026 16:59:04 -0800
Message-ID: <20261211005908.1162868-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

mcu_property_out() marks an orphan reply whenever the command returns an
error. A reply that arrives with an error status from the MCU has
already been consumed. Marking it as an orphan makes the next command
wait 25 ms for a reply that will never arrive.

Mark an orphan only when the wait expired or was interrupted. That is
the case where a reply can still land after the completion has been
reinitialised.

Fixes: 6224755416e627badf69b330afec9ac6b85e5098 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c33cdf71926d..8363ad726633 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,15 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	/* PL_TEST commands can take longer because they go out to another device */
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
-	ret = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
-							msecs_to_jiffies(timeout));
-	ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
+								msecs_to_jiffies(timeout));
+	if (t_remaining > 0)
+		return drvdata->cmd_status;
 
-	if (ret)
-		drvdata->orphan_ack_pending = true;
+	/* A reply to this command may still be in flight. */
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1

