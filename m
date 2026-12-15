Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377805;
	b=pPKhP/hQmOF0EYv2kOsSIFnLitHpkkVua27XnCK680O3PL6rcOJupn2B86lwv4gF2tUz
	 QfbOq85bgn5Niogy+SVP0CXJqwQYqCHp9N/HZ+YDwkvdPH4bAMC9svjslQTO+xPbOxL3s
	 vqJ/GJe89kc5qhc2uYClidPIkSyp2YkNBYXubkg2HcdDT5sqZPAxqQK79GfwTVnPFsYGB
	 jqzcVVrLdDAHJ/Qz7/4eMUCimvgxonlssRXs8SH1TDX5ZYkBNZViqm9SrTJHKmekTklAw
	 yBoaEibQ1QfN876CfxhJLIOtW28eWjyWo69vVWxx3hgEZK91vvJTwrb5Z8ZBwu0BRLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PjpGehFGopFltB4HRC06jVxiaHGT6SQ5WFvaNHEwiHU=;
	b=CfjTzU5e3Xy15LSS9ZS0bLtUMEvYavB3qMz1ldTT2cQWnGvQiSXB7vy3DdKfgb9OPBdm
	 QqyROTHGx3v7EQoWOAoPSUz7+H/Xq4fuW09qsgvNK26T5WvlXcBSUKzcmc5uwgCepctoX
	 p82G4Vl4hVG/MX5tpZCUPOXY6EtVKyjqzzehhHsimNOjhla1XfIcYdPHhOqJk4udl8iQC
	 B8vWNqVcGBXlfkgYi64CO5KcUBE4Ng5eUN16STKD0+MBgdlo8tpi5qmzOw5ac+KidJjNZ
	 dNYTjOmdeY9Btx4xiLCOnr8kf3+ilTk4Ml72sbXt62ua34jHwVX+9bPsAWzGN06kNqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCtqhwb9;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9119606A691
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9119606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCtqhwb9
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so3096358c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377803; x=1797982603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjpGehFGopFltB4HRC06jVxiaHGT6SQ5WFvaNHEwiHU=;
        b=wCtqhwb9WRiDpgu9OYiD2SA33NsbHs7/zfwWzYe50AxHzwnUhUgdtWNGvkT87qlPqK
         hhpJUTGUcHb66wjRb6BWDGGzHftmhMd/dWWtW1ZFdjXnpakQjuZNsb9j0b5Wriv8xJNE
         kJXcztSpcC0yqVfiKr6W3FPyipkISGW2YwSz8lxzOiqEh8G1bUrTTxQ9M9GWiKVa0KTP
         dSF7+oflNEAt3zwXViqsOtvS9pYo1IQ1Z+YNZ8DBm/EjPjSi2Icecgq8VHg/sUh4Xwro
         Gsms454koP08Uhj379KxA+/NRNTx1Pdbj8qq5PFVfzGZJSe8HiZSBQyAk+9GRg5igh/d
         /wkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377803; x=1797982603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjpGehFGopFltB4HRC06jVxiaHGT6SQ5WFvaNHEwiHU=;
        b=aGifRRAN5eCsAfVTNO9ArQ/hV7GDo1LcOzW4sHCLeoGvze0ytL4v2UfzfDop8u6pG3
         g8SgDECS76byL6qvI8JK1/cuIHhO3CO0nnTPRChFTbx7vnHoQjyajf61fhyyXPRg/zjT
         V2vBwb83dKZTXftckKJjoXCOIjlcMaSVJpSTvmsC/TOypKdSt3INBkiE7p59xvRkY0s0
         ykD05PU/2zYdxA2VD/gWNlbHYQcfgizpJ5wHM+t4YzuroVOvtpkE7BIBinn1Y5Rr8mkz
         pgbvAczgw397JDtBlm5H77vPNNFbzlGrZsGK+57/5zwSommJIHa0qo0Eq9go981QCW85
         3meQ==
X-Gm-Message-State: AB4q+uFZSzOSmmZnO4cbs7EazNY52Tqh20198iFVmcfHRvz/+YWMOt8R
	Xc3+yRuGHMX/u5Rt6SkutwUerAWqIo05AUR/eFxvXaaFsb4My1EM7QsG
X-Gm-Gg: AZFdTZdBJS7lJcgrqWxYeSmR+SnrbCi7WDf/rrQLbPYhFRjXIx6WKFsvDGOZ0I6d4+O
	Uk38IQnaO50ZhjLtioTf6N92/kNkwNtft1VRnm3AAgHU2xsJQKb1onRDJB8yWXi+yAG0+Ba35tZ
	1rwZG3hytzvTGjidnm85yACxFr4t4OSTmEGsTDCaiHfhCP1sjy7yJQHXEd5/k77Daq/2Gn/mwyM
	vDzxVADfiEtKdIjldPRUQjWzkkSVh+KQuQH7392wpF9ES/uqtpGvXp7YpGInhwnmRCrGIEmyNrv
	au9D12PuN06Gc5KulXfHwOgG6/RUeLFmUSWvOIurplpqk+9PrAbvDuqqaThv9sMiXVEelD9MKC4
	XAM96HmX7JstzuiiKV6K23hTCWj7Gx4r1CTULZQCY2a47pzluA8tiB6rbQkORnVQgUbffxN1w16
	9xqc9/C4oP7B72ruzOqD+KhZKjlN6muLDrgbzOnwHYhaUKkXmwXapyQyoaGXr0oewVZ4Pp9PSyi
	ZX7RTaPj4GPKrMrPPeFiJJBn+sIPhlBeVU8Q9mgYvbsLHVGVoLvzoAWBbMM2hzCXau8fAQBwOle
	VHpLn7JKa9Xywxx92KDHfH7lYgU9UH1bTLar4ejlatLuIyVPb3AQLh5xmHU8c91/nUuZ0Bfr3Bk
	8TsFf1d0G/tOx17V1HYaWBhLirABiBpg1cGyZBTkTNvWZ65IBGb8=
X-Received: by 2002:a05:701a:cbc7:20b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b8ec89a7damr372646c88.14.1797377803261;
        Tue, 15 Dec 2026 15:36:43 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:43 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 6/6] HID: hid-lenovo-go-s: Retry the device query when setup fails
Date: Tue, 15 Dec 2026 15:36:34 -0800
Message-ID: <20261215233634.1433248-7-derekjohn.clark@gmail.com>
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

cfg_setup() runs six MCU queries, and any single failure skips
registration. The gamepad configuration attributes and the RGB LED then
stay missing for as long as the device is bound.

The MCU is not ready the moment probe ends. hid_gos_cfg_probe() defers
the first query for that reason, and a query can still fail on the
first attempt.

Move the queries to cfg_query_device() so they return an error code
and let cfg_setup() re-queue the work item up to
GO_S_MAX_SETUP_RETRIES times with a growing delay. A successful
sequence clears the count, and a resume clears it too, so a device
that suspended before setup finished gets a fresh set of five
attempts.

Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 53 ++++++++++++++++++++++++++---------
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 70b94649f7db..6e0bb9b7f4d6 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -32,6 +32,7 @@
 
 #define GO_S_CFG_INTF_IN	0x84
 #define GO_S_PACKET_SIZE	64
+#define GO_S_MAX_SETUP_RETRIES	5
 
 struct gos_cfg_drvdata {
 	/* MCU General Variables */
@@ -42,6 +43,7 @@ struct gos_cfg_drvdata {
 	bool suspended;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
 	int cmd_status;
+	int setup_attempts;
 
 	/* Gamepad Variables */
 	u8 gp_auto_sleep_time;
@@ -1533,50 +1535,43 @@ static struct mc_subled gos_rgb_subled_info[] = {
 	},
 };
 
-static void cfg_setup(struct work_struct *work)
+static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
 {
-	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
-	struct gos_cfg_drvdata *drvdata = container_of(dwork, struct gos_cfg_drvdata,
-						       gos_cfg_setup);
-	bool gp_registered, rgb_registered;
 	int ret;
 
-	if (!drvdata)
-		return;
-
 	/* MCU */
 	ret = mcu_property_out(drvdata->hdev, GET_MCU_ID, FEATURE_NONE, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to retrieve MCU ID: %i\n",
 			ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_VERSION, FEATURE_NONE, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to retrieve MCU Version: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_TP_MFR, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve Touchpad Manufacturer: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_TP_VER, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve Touchpad Firmware Version: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_IMU_MFR, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve IMU Manufacturer: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_GAMEPAD_CFG, FEATURE_OS_MODE,
@@ -1584,9 +1579,40 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve OS Mode: %i\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void cfg_setup(struct work_struct *work)
+{
+	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
+	struct gos_cfg_drvdata *drvdata = container_of(dwork, struct gos_cfg_drvdata,
+						       gos_cfg_setup);
+	bool gp_registered, rgb_registered;
+	int ret;
+
+	if (!drvdata)
+		return;
+
+	ret = cfg_query_device(drvdata);
+	if (ret) {
+		/* The MCU may answer late right after enumeration. */
+		drvdata->setup_attempts++;
+		if (drvdata->setup_attempts < GO_S_MAX_SETUP_RETRIES) {
+			schedule_delayed_work(&drvdata->gos_cfg_setup,
+					      msecs_to_jiffies(75 * drvdata->setup_attempts));
+			return;
+		}
+
+		dev_err(&drvdata->hdev->dev, "Giving up on device setup after %d attempts\n",
+			drvdata->setup_attempts);
 		return;
 	}
 
+	drvdata->setup_attempts = 0;
+
 /* Pairs with smp_store_release from below */
 	gp_registered = smp_load_acquire(&drvdata->gp_registered);
 	if (gp_registered)
@@ -1716,6 +1742,7 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 
 	/* Pairs with smp_load_acquire from mcu_property_out */
 	smp_store_release(&drvdata->suspended, false);
+	drvdata->setup_attempts = 0;
 
 	if (cfg_registered(drvdata))
 		return 0;
-- 
2.56.1

