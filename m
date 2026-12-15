Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377801;
	b=TOYr4aVzmbgcMlU27RrFuGAtjBK996VeI3SoBYwpSrbJyT4E1fl33eFVTmacHNLCkBFD
	 Wtz5nab5VPXUXLK1GrmhKwPoQm5zgNlTNqnJSaHfLODLz40B8yV0QeofXBNFDKYoPdymk
	 mz/PgKJuOfvyzBesWnrlAohe84DMQvdo/bhtnJWHVLU054Xnl4sDKLjObKwuz6uSj7RJp
	 3pme5xFczo4eer0OPlAqmblvgmZAUr/h2uXg4XUvJETWOTlXkz9CgrDTQkGfNPFzlc39u
	 kNd4c5OvSIvWQxltCTCsuiwNfJ13CFie7kLapZOnmjAQYgBFJI5E2goC5WWm4tR6fvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
	b=x5Us8N58w8n2Hdc0dZu1vMjbbkmZ4ErgG6ZUOfc4cg7t1s13njHm/kmUh/Zew4WnwldT
	 Dp+EZEKerx7541duymjhQpAV5v+u3ck3lxE8X+LhSOR2tWpl1dTpTaM6FAgZaazx+DhQS
	 Ugl4o1nN3UKmLCCp5lfkLsefdcXzZvAF6Y4x+xtbQsBygQY+SpCHLO/6+mVijSQs+i0qc
	 kq4AHVim7P/F5yEW84w59HsUmDzETTYBLXHF8w5Z1tl0ml/u2XtW9C+AtYMchpEHKH8W1
	 3240PL7jguyBqMQEv/k0j+Pcd5nnZwrwiCP8joaEYIVyl9pSH6BmfJL2agok/pGt/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kgUL1sk/";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA73606A326
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA73606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgUL1sk/
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so2067135c88.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377800; x=1797982600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=kgUL1sk/Pb+wP+CLMHH6lAlgcla4KFdTvuUcCBnw2fg6ljalMP1Oq0cRNMLuG/fZXH
         VtRWK0qajIg3bUUwNadgBYLPj8XeLOGeJAFNSJQx2Yo4T75mTZBWA7S/8IOAMabWmdBD
         Op6CfCRGTD9Osrj3CeAu7NrthCXNU9XWieWCwBfO74KCgctxAlegne5hUl5foLbdlL5/
         XamU6uIJ++cvjt9DLFTwtXmcKTm/brOE97LKQK9qeoHzUCUs5+HIjdwNL+w2gCDp8BCm
         WoiZRGE5fCqKZXv62hVEHe8e+FFishMUwso+PcrTUeHeR6vVbVO3p/Dobks368du1Xb5
         At0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377800; x=1797982600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=KYENG4ivUDEGYNdhT/6Lp9chArlfxRp7/8yzNxpo2mhEyr9EuTnqiog+hQ3oMmUrP4
         bHF2TOdST009Xv/6sH2wa9sYmyi3s2jCFUPlv0ge3B3o1Oy0zLgB82BDNP3kXZjD5j0I
         x2VO2o0uqa1CBdpIp+Jq9+knYL2xLH7lim22Qo2d/1iG1X713BgocqyFJYuKyuQoMJpU
         WqsJ8AH/dJlYBte5Z4IBGLwQ+1ytDu4KLBe0uuR5iqrmSmhnDq/Et1MgRjw+EwSM3qpY
         z11sNKn5i+oqnPMEbrbCreRgEXezzqy+TRBR4Ed4gKP2uPAO1cgbLwc5Px0RN7IGPjBy
         Objw==
X-Gm-Message-State: AB4q+uFM2qf4LWbU5hGvQKh690lyhuH983VoBshWeQ2vP925p0PgVBkV
	b2Cef/Kr2qzsoYCFSV6ss3Ws3oSdNyXyVxkuv7kSoZ+ckGxs2BZfaXaH
X-Gm-Gg: AZFdTZfN1KkZhIRrzJmEkHtxVAjbQJ2+rHDS97nV+RgqDqC85g3ak+njARv5DS9eBcV
	nMZUX/lwMLhJrNrLv/gKRZAkswN51QwvMCvhHX0DhBCpSgG0yhSuJqzDbJ+kNVsLrb8JohPWTZB
	pcNFNwqCCZKh+/gH3FTmq+fjqNABpJEOiQlm2u9PVg4PiC+zPPmj4CAXoZR2QcnEKtE/q1rYaKA
	hsta5ONvE5jkMXeTITKosyIZqAH8h0pavIkoouTqo5qmcgiUZi1frQ0XKR3zN10+pWNzelj4PNZ
	Bj1f1knSsJeSxmzGuMJu2F7UtaswlI8xEGo9maoDSCHs8UQBUPZfdyxaQgy6ncKJMI95hkhteBR
	CtQHSf4bjPdLHXGpFZx/H215mmrvHgS7t180Z2sShcjCVAZwQl3neRMyJ7VL9M0BjzBnTGx8uTf
	DVtuQDbNkVogSi3e6JheB85ksWSUZoaFhLX4izbpKvYFFAIbKIoqGLwB00nEunHqs2yRFRwMvjK
	Zn+Gjk2bUj+BqLGG4qeKCv+sLW26/vhtNoH7/a3HNfovl/4xLkAi2soycdHyEuT/1zGT4TN0ft4
	GfCbXi8RVxiTiYfqdpkXOEa/Y18rW8iBBD0Bm9Z2ZA9R12ieSP6bibFbdvKPkDRRNMCYmoIiGv0
	CovOSZS6noqwQ3zAQkugkMV5aERxZXw==
X-Received: by 2002:a05:7023:e56:10b0:1b6:2c3a:ad25 with SMTP id a92af1059eb24-1b858987fd4mr1039962c88.8.1797377799898;
        Tue, 15 Dec 2026 15:36:39 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:39 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Tue, 15 Dec 2026 15:36:29 -0800
Message-ID: <20261215233634.1433248-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf208c59ad ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f..e77c55fb22dd 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1749,11 +1749,16 @@ static int hid_gos_probe(struct hid_device *hdev,
 	}
 
 	ret = hid_gos_cfg_probe(hdev, id);
-	if (ret)
+	if (ret) {
 		dev_err_probe(&hdev->dev, ret, "Failed to start configuration interface");
+		hid_hw_close(hdev);
+		hid_hw_stop(hdev);
+		hid_set_drvdata(hdev, NULL);
+		return ret;
+	}
 
 	dev_dbg(&hdev->dev, "Started interface %x as Go S configuration interface\n", ep);
-	return ret;
+	return 0;
 }
 
 static void hid_gos_remove(struct hid_device *hdev)
-- 
2.56.1

