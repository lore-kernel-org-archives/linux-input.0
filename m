Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792837;
	b=hLH2toIiaMIIThiQlWGop7BFIFvbMKKhdUbH/RX9g9647VUDBZhFKIuPKUpbh6bWmcx/
	 9AnXESQfMC14Wqv0GsGtPF1VKxJTjV164vVvE/BuB+plD6IpS2IBhLsuXm/VI0LCXPbm+
	 cdNM3m6rVc8Hnv3V5KdTrWy34xk9oiZxidAPtz06M9iGVPjgNqoC+rWNxUyoeYw9jZv3V
	 ff1RuoSUV0fUE2MdRShXIFdG+zyO7aXZYAcsIjvvA4SPReXnD0UqGLXyrk0LU0R8yXX1c
	 BuX0BjOuRIvIAByBq7IpoGqJHxDkkXfpfMbkvWSJdT7IqsXlRuF4xVJqAasBwWpitqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
	b=wCOycO8mhg/w3CH5AGCXyi3ijGKcqDCuNXNxEPoEfUYb0qKi1rd5lK+UkU9GTKB17H8O
	 9n4PMBHsrXAShdhazuU7tdBr/RN5uk0bCNQARzuJDhCP+ccOHNKklxjCTApwNuaTK+jGz
	 W2NFaMrxwQf/YKJTZgps21H/fsV0DXsZl8506ctAHNcMTh4wC6OhV4OHYMu42NMXvrRb4
	 e2hk3XM8AW+hZSma7HHcfVScnwVFy7e8PCBK29bpUGgP+Bv+S4WKbOEriMdPQfvxRFFEJ
	 /m2prJjQ1jfdgR7pP6PKUkIMWQSd4IBJpeprdaLbwym3oJG16Ck9xwvcmp0p5XdkZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHS+tofE;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621BB606A688
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 08:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621BB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHS+tofE
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d03109f4cso2199119eec.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 00:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792836; x=1799397636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
        b=oHS+tofEENuJL6Pfo+bQjn+V+wq5YnwkaNQZUX7uYgplTrPnyAth6sTtBGOdDwcZwa
         JCAnk5TZP3dAby5du8AHC1XUenKMx2wGjXdx355ZVEDCUBhE0wNeVQYcwynbVHquAe+A
         oSxPS/NOT5dxhNwN5wMGhLOulRP4kHarxl4W9jnEjjVMMDFJqKsGzP+xMQt5vLibLRBS
         SZ7lWlBFPUc3t1r6SGCiDH738bkKtPWaiuQwLv960bfTmpSm9vwNMV+CU25yQsQb2SwY
         gDMjOCL6tRnE1qW3BYDOO/1wax64aTV4EhFjCUkCj1HiaXN2HLq7UDYl52EtB7OuiyGs
         WsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792836; x=1799397636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
        b=mPn16glCxQVAwjA6sCH3OxFBVgpRsurmjQsbPlcmDUk6KDguxnZg4x2lZD4pkXUsOl
         MKnYR50N/0q6olLALKCVmYlqqLYTCS/pADX5c24eooo90OIfLAILwf6bpof1pyRrlgM2
         VOBTMFxj4ICfeaXoCGOpQflwvIoSGkXIv7XRYT9FnMbvOrdu7i6L5zIIRyF2SLDj1D7s
         28vfJpzSWxezIvPvNExcDTpIoflEk4aJHgVaJo4me2c81/6Bul9xFBLKoZeB3NGfAHWt
         UA4pQtOj0SfxhElMC4jhSXzC3FgIgRgJ/HamjtoNSPl3jB6nq8PqnU3RW+vvnSjrOab6
         YYFA==
X-Gm-Message-State: AB4q+uG2E9i58vprYF1ZT11FhkxpMQxz8ovR9Vlz0Yc+hVDrld+26IbB
	oyVN5xUEcWAa7sp6KX80EiduVXmoQf0xmLvSYewi+83SWcDaRfp4dvctbGeSNwhb
X-Gm-Gg: AZFdTZcgzuv8a3qDPmDaHPevnk7U5cFiomgU15tpMIYY0biQQQwqDViFWWPbXjMjpyt
	dqI/Wxl5myTi1OxiXLhfzzarf/EOSae+HXIWWiLpm9KqRC1XbIiVwmoVW7vFQbQ4Ntbdm+A8Wju
	NahSg/+X924rqzM2cJlJPidirlwX9fhQGciGvvbVFbpzsXTUF1eMj0p+TXxj1iYeBq/Nm5kK8Hg
	xhvqOC6nAAhivp2XDvfOQYv7xj28jsksK3F7V/dDudo15tLPB0nLKwcx1+rrtgf0pu+C5VNorBj
	mhFa9oiJ9/FSVjR3K9lLbizLd6Zjdwn/Y8MxPpWWdbjygkAleQFYcpsoDCIOxSDsuXmWYhV67Ty
	z/uLoxGR3QQhv1ojRm8EvF1x9fYWsG9jpCx0QuohEYoSwgtX2AxMsNEaAvFS7gGYAeF4vxtSaui
	aPRDmgCls2QSzp7VOPaNRhg+PUoICBCzEU+vykTyiO6gkOsrj4cQIQK0SMXRGAy3iFL6gK8IPMP
	wl8wbirWoK0Txv0gzbEYOzzEgsbMZaCSs0wZU/jK+OHdt781uRhKlmCIFndJJAL6OzQX8s9P0Dt
	Us3STUjOgO+xCxx9Ynl9msx+72Eps5aeQ8P/RHu9hOldLuyFYFu6p9645aggBW9weuzwrqNf9Iu
	vnkb5raA6YjTdpRWheLQU93D4QDDe9M4/CmSnABBXL/OXWyhuVJx24Io=
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38b1fc8a16emr60915126eec.22.1798792836388;
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca,
	stable@vger.kernel.org
Subject: [PATCH v4 1/8] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Fri,  1 Jan 2027 00:40:25 -0800
Message-ID: <20270101084032.2345285-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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

Fixes: a23f3497bf20 ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f7..e77c55fb22ddd 100644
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

