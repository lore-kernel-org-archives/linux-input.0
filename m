Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792840;
	b=fbZzd8dZ9L+MUyXu6fnBCXeL9Sax8KdDoP+nsaCnnPN/mOKTkivY6f7sXnnotSoQKGJI
	 FjO2xm1hodCkhKOVZGWNc5ZV78zF6JFQ4KLLonfp0TGNmG2dF5Kx8TNt9HlVnwvNlTJ0y
	 dJGls6NlR2ebZqixMwfNp6q8EcvHR8oqwuKz2UTzd+7onzpOoI1jQCfU3ezXyq816nHgC
	 JsCdEUwXFD6uAiMwDDz/qgc1qVHi7T+V/0IBR/o6r4Z1yhIFe4839y1+6f31i1Ry+9FqU
	 Gs5DVKPqTFvVj9SDpoHr5icYxWsYDPuuzlGSL1+DQpf3XN6aPn7jg5A8juPglgP8HhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
	b=T+4kr8J+Il+tnt9LmMIILzftbOIm7mztx7hPvAyLhzkF41b1v8kvtajZKN+qAUlOSoxu
	 Dkz4XmAyqetr8xnpmX8wtWvoGz1wJwarmdt6RKQ9zpGSpQO2Wr748kwcilTlGcf1q2Nu3
	 /iLdL/RvonwBlP2uFmFKtB57/gnmxlChnQNXzYSD+NFSClcFsik+PZvAANQ5o5Hstsmw3
	 7bmvxGvA7CAroYGa+e6PoPqXpnUsG5x7AiD1fcLPVkVhpKln9BnuJ84YgCcfmDHPkdlBb
	 LT8dAQ+AVCAQTTdwKHWZXbpzTpyN7MNDCbvRVweh1nhECCtQ9wVMQsKEmzN3qkS2ZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGV141K3;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27C6606A685
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 08:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27C6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGV141K3
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38acbc73b74so8300392eec.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 00:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792839; x=1799397639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
        b=CGV141K3mnAY1leNzONX5xh8SBxp8S2SVFwEOTb1lwmZ3C9qasVjQ4QstF/63ENufb
         YqMUIcEl4HI2uJLGV6K4KCIhx4Iqg/7MCPMCZU1DNPwYOzhX0QOUkwUdEWCueY2c/XiV
         02vsFP3jBV8vABQt1FwDOZEIUaYYxR0MAzUfgHJ4ut4+a++jv7WSiaJTOapTrKsCj1lo
         4GX9f+Qo8V0ZUnkn/SE1gkHWmGQbymUUfCbIXWvn3XLUXR0EHERTZtEHL9BVrkJS2pLE
         L3qhJ4uorbWxSdzFZmd/RbNmRze8waO60SkaW8Kvz5OaSe5nHC3blT3zQDZDQ4u0qlgR
         2Vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792839; x=1799397639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
        b=sCGz63x693XC6eJBhIVGl3OI/J5qiBNjVScEqhX+rU5GBhly3huVuhG1IqqMNeT0HH
         Kv8bc/f3L9+toLecHEJf7oTy5H/youl0JuFn8Rwg7FbP2wYtxMKEyTR3iB/4UFPLxUGR
         Ljxbud2EYLCLtGu+TnAdjlmI3X6nsWMM51xOx4wwRxuVWh09Sgn5bSPQUTCR1a7MZ4eY
         ldpCyuHB5UxHdJU9wrEvStLObPxpNPIvsiRz/J8ialyaHe3iZ5wmpjs0CqSwhuxezgKm
         Q2OVc+OB/53tEvBFdYUuakjEc4ig9abTFPHYmbAZu+4dUfzYJyOyl7xF4VGsSleZDbJR
         RWHQ==
X-Gm-Message-State: AB4q+uETrm081BS4DMUvUJoLHsyGwxu7z2i6NCea9hKnbi0RoDO549VC
	I93FTy5WKsiHTqxaXJq1C/K7+y3Ur6jWfYRwMSXzlM4hgWsKLRBMZbMF
X-Gm-Gg: AZFdTZftDelViUaN7dSw8e8V5vzY22p05DGSPPoH+Su4uXegbEQRHXTesITzYPCsEFz
	VVVHglS9XDVKcC5CTxzNawH7uEy8zlFaG1KCz8raWAao1FlBGyMBoa8HAVQ6vfZANNUvrwj5V8r
	NBS9KOEYNrrfJZGAXIsqTvQTcPw15im9LSwAFzIB/0rWC7bwINHJQv/YmAoOIuldBUnCg5uR+Ay
	YIAmm2P5VXmHqAFAcB9d0DxAS9pNdDuqQm6Zd4m5CYLmtESe3t2cfLSYEG64lyjK0c+oL0c7qoQ
	WlPq5mfaqcVmHJvD+CzgRY93lime/vTvsOzf7i4rAlLFpKEIdGYk/HSJiU296wy4RKmNTvUwJr2
	XozvNGWEmbocrQiiIcDBBFTI29JmO+NOGgcLh2yTXFrBNxHoI2mJ4UlYvNuJJi8zbf4LYPq2vgh
	adinvnZDOc7BxY4mqcgvSoSH2nUuYuhDdVJUnH3j4Por4DcxThErcv1DSkuHCquaJgN72NvbPDy
	84GGlOrrcTQREmCjhsYTizmLdCDiuZ3UC9mNxa2NjZQU1yILUWFmXHlFhNTPEt4IbbAWi/Hp18j
	T8YCHbvz7KF6pYvmVnX3YAYOjsXaPacGx/kyQqHMY6Ct3NtyMrPIpH4eF/BNcBZzuzbtdi2aWxy
	9Bblij7jNvTuJv9qKFxtMe6Rf3Lc/HDWrC6tZi6TsC32GL4/VNNkgLg==
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr51559643eec.11.1798792838965;
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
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
Subject: [PATCH v4 4/8] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Fri,  1 Jan 2027 00:40:28 -0800
Message-ID: <20270101084032.2345285-5-derekjohn.clark@gmail.com>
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

The driver cancels gos_cfg_setup in .suspend but has no .resume
callback. gos_cfg_setup is only re-queued from
hid_gos_cfg_reset_resume(), and USB calls .reset_resume only when the
interface was reset while resuming. On a suspend that keeps the bus
powered, which includes s2idle and runtime autosuspend, the work item
stays cancelled.

A device that suspends before cfg_setup() finished then never completes
registration. The gamepad configuration attributes and the RGB LED stay
absent until the next reset or reconnect.

Add a resume callback that re-queues gos_cfg_setup when either
registration flag is still clear. When registration completed, the
callback sends nothing to the MCU. A resume without a reset leaves the
MCU configured, so restoring the OS mode remains a job for
.reset_resume.

hid_gos_cfg_reset_resume() opens with the same decision as
hid_gos_cfg_resume(). A second check after queueing could see a setup
that finished in between and restore the OS mode from a stale value,
so the flag is checked once. The registration check moves to
cfg_registered() because both paths need it.

Fixes: e69b64d3d75e ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index fae871031896c..da9d89f863dfc 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1678,30 +1678,42 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 	hid_set_drvdata(hdev, NULL);
 }
 
+static bool cfg_registered(struct gos_cfg_drvdata *drvdata)
+{
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	if (!smp_load_acquire(&drvdata->gp_registered))
+		return false;
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	return smp_load_acquire(&drvdata->rgb_registered);
+}
+
+static int hid_gos_cfg_resume(struct hid_device *hdev)
+{
+	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (!drvdata)
+		return -ENODEV;
+
+	if (cfg_registered(drvdata))
+		return 0;
+
+	schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
+	return 0;
+}
+
 static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
-	bool gp_registered, rgb_registered;
 	u8 os_mode;
 	int ret;
 
 	if (!drvdata)
 		return -ENODEV;
 
-	os_mode = drvdata->os_mode;
-/* Pairs with smp_store_release from gos_cfg_setup */
-	gp_registered = smp_load_acquire(&drvdata->gp_registered);
-/* Pairs with smp_store_release from gos_cfg_setup */
-	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
-	if (!gp_registered || !rgb_registered) {
-		ret = schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
-		if (!ret) {
-			dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
-			return -ENODEV;
-		}
+	if (!cfg_registered(drvdata))
+		return hid_gos_cfg_resume(hdev);
 
-		return 0;
-	}
+	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
 			       FEATURE_OS_MODE, &os_mode, 1);
@@ -1796,6 +1808,20 @@ static int hid_gos_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static int hid_gos_resume(struct hid_device *hdev)
+{
+	int ep = get_endpoint_address(hdev);
+
+	switch (ep) {
+	case GO_S_CFG_INTF_IN:
+		return hid_gos_cfg_resume(hdev);
+	default:
+		break;
+	}
+
+	return 0;
+}
+
 static int hid_gos_cfg_suspend(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1840,6 +1866,7 @@ static struct hid_driver hid_lenovo_go_s = {
 	.probe = hid_gos_probe,
 	.remove = hid_gos_remove,
 	.raw_event = hid_gos_raw_event,
+	.resume = pm_ptr(hid_gos_resume),
 	.reset_resume = pm_ptr(hid_gos_reset_resume),
 	.suspend = pm_ptr(hid_gos_suspend),
 };
-- 
2.56.1

