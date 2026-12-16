Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447043;
	b=dDQCIJmYoevy/rd7X6LiFhmQSK+ovGwLd8kWRlc33pIvHpRikw10gf/r4FpTwf+zoHo8
	 wgWtONNXm7TvmhzGf1NxTM6DSEdQBeQe0xokBDUhZyGn8B1DUEFvUDufutRW/fE9SBTKn
	 6E0B9+Sj0OqG5jAbIa2krnuJ1T1E5iLIXhbkx/M9ijtRbMdxivt0o5Jpyp4Nva4G6Vx97
	 X5sAbQOKHbtn7C83udPqJW5feuZXE0jfXSxs99XFan3IExXA6ptEt/cmdnw1H1EI26kJd
	 I/HAd9tLjrOyY1adLY/c9RnxgPbDOQHqntxN3kIvpHX1jU4yi4JPi04i24jEZkl8M2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
	b=mX5Rvrmykt9qsbmA2E+ya6Mcxibj72SgEcDbCcIxnKtHoMmapQGRAbLYeyEO1viYxC1d
	 PxDHjezZADOMN8hrDCCQjpMBQx7hQyZFkmzrh74q8F3klyCryf+hs7mMwhl9OAo9RCtAA
	 I410kmvWbT//iXf4La+gp2sfJ8NhCSs88cB0ULggjnTiV4o0a4zVLRU7QUJ39ig9dGJJ7
	 lnvfyS+CeYzV6p3oz9Stz4byVluZu3wBMZkf2yJSV+8NPtK2FbrBLnIFTvX1jyIS/mws+
	 rAW+KgBummLcuKqD+c5Qxvw3prr5VkNUjxPh5iEWxa+/3QuR0Loax87RdUvC6Ozq7gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k1DfZ/CO";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727BC606A32D
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 18:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1DfZ/CO
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so5438415c88.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 10:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447043; x=1798051843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
        b=k1DfZ/COhhjYjxiP94lE4uGdTk2ZgHU2lBZhTFW9yCxMqCdSlCMmlm4DK69NDVhDhX
         ItZ27jRMDYe0hF0lNXd+ah3P+Im92rorlUs05jwmRjrd5n2qoGuv1kVO9kTTFeq6b+pR
         e9Qc0v0ixwgXq5pnQHHZMIo5+TnTDPOkvZHDgzLfqYuj84t+aSa0fgaA+b/rgo+5oacH
         OQm5an9z1zHcSImLxx6lyHAZITxwIuoduttXGyTP/7G4iBop3qATB4QRf2TtR0SA7qDi
         Hva65Sgx3oW0O8qPDPqZLWeZacxkg+mebhkEC5jzWnhOiiXhtPLG7oCvkFMwGcBtF8IO
         cI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447043; x=1798051843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
        b=0jFOZDOghJoFhEWqYvIPweO3FeDoBEeYGeNlvHS4YvvpIrzxijppKQl/+zoQWr1Ekh
         356TauKIZp7lXSgUhanItGsp1SYNqUJG69EZtAf0XPF9DhXsok307fyxzzQwgDxQTXiZ
         bW2EARm3WOi/8ziUTt7ubSC9NyiJ5Usq+eL2DACwL/mtS9FC9kgefQhwY3FlvqujnIMd
         SePw/LNxwKZjQ0mxW3IjEMOxNw1l1XWvikD+UfjFD50mXTZGarzQL8kyIvEJv00YQS2d
         a0wH1nl8CdbF2gRTdRFw+5NHsVlHvhkzwvhTT2pU2xcv2dmam2igOVUk2S5LISpSD8zG
         poMw==
X-Gm-Message-State: AB4q+uHrsQoVj3F2P1f37fk6kcv8HjlgyO9lsboGSucvV5bmsaS4BuLO
	qgF0jV8wGudyyoncXcPRM7bXKHCSD0Vn1amQcuCHQy8HRjXpsYrl68pm
X-Gm-Gg: AZFdTZdsmag9OjaMqn1mW0Qe6VIPyDYBEunb4K0K3NU42IL3JTGeNUxGtjrXqnOsuw/
	/O3hViQnw07K1fO5ILoXb+twlg+c5HpGTeZ1ZTmczkP4Suiw3jP4lxG5/NaYDbTN6zIACpEsZ2x
	BZkQXAunjCPHtH9wIEbk5NIP+mq1FKAy/8cD+L/4dNU2HdGPziqzvJopeY+IVMm5dFKFCq04W/w
	CNaBCnU4hIg1PP9oBGUFYRh/UOUFKOfl160cbND1zWNPC5uhacRnlNWKb/AbdT3uaGOZBKl5vp5
	djwrPG47t9xFvn7zr3Ff2Jfsitfr77sqrGJt48gEGVP693hhY41J1K3G5ZkIvt/yFW8dQfXPAxw
	2ClyQDbJ+taiZAJ54Q2rcilVuN49DzxMb60hPgovb37UZzF+qoqHpWTMFBYNKHJjZ0/0zBuIMAE
	dbXeJBNgI8zshPJwM7HDsxOeuiVTXkV805wla5ir5I6Glbjbl1/fwLmq+Vb7chXmUZVv1UkqG6X
	QfQAsYyMA4hLZO9gK8Xt1LPF5aQ4NNc0iiFnF1Eahb6DJNUjHzkcXrZWDZNF+uCqPXqMOHt9YjO
	+JtJH43Fkrataaesdrz0kIuZtxIh2DMax7iKun0I0j8pEsbzJwMiOyvcDAzF/tf2aD/OotChJFM
	EApI8oLBKhaCMVUtkN+mmlyiVydPEuaEJ5oPFUE+qhavoUvivwvQ=
X-Received: by 2002:a05:7300:f602:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38a577d5c04mr4079567eec.26.1797447042557;
        Wed, 16 Dec 2026 10:50:42 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:42 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Wed, 16 Dec 2026 10:50:33 -0800
Message-ID: <20261216185036.4054918-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on gos_cfg_setup,
and the driver never re-enables it. Every later attempt to queue the
work item fails, so hid_gos_cfg_reset_resume() fails the resume with
-ENODEV when setup had not finished before a suspend, and the
configuration attributes and the RGB LED never come back.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

A re-queued setup can reach the RGB path with the classdev already
registered and the attribute group missing. It would register the
classdev a second time, corrupting the led list and re-initializing
live locks. Unregister the classdev when devm_device_add_group() fails
so the next attempt registers fresh.

led_classdev_unregister() leaves brightness at 0 and sets
LED_UNREGISTERING, and nothing resets either on a re-registration. The
cached brightness feeds multi_intensity writes, so a freshly
re-registered LED stays dark. Initialize the default brightness just
before registration and clear the flag.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Fixes: 8f456881ba40a04494440663231ba773a06588f3 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 612f994d9ecd..fae871031896 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1594,6 +1594,9 @@ static void cfg_setup(struct work_struct *work)
 	if (rgb_registered)
 		goto update_kobjects;
 
+	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->led_mc.led_cdev.flags &= ~LED_UNREGISTERING;
+
 	ret = devm_led_classdev_multicolor_register(&drvdata->hdev->dev, &drvdata->led_mc);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1605,6 +1608,8 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to create RGB configuration attributes: %i\n", ret);
+		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
+							&drvdata->led_mc);
 		goto update_kobjects;
 	}
 
@@ -1637,7 +1642,6 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "go_s:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
@@ -1799,7 +1803,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

