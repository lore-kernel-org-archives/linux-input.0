Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326390;
	b=lj9EzgKvSa7mCxgEqtfZw916YO1Ip7GxHWFCrgQxehQABP4qK9GGJBhznmqMbicx4wy4
	 XztTQdCwbVYAWTXasC1bInhwl6BL4eODqYQHGBxt9SBr6MgI+S7Wpdw0pZOUTZQVUeesj
	 Y/ClEyz08mc1RXEmLYZX6DpeinmR44LDU9UofES/vTCFia+mdkaLyMzE9D/+NlGiWHUqX
	 3zZo3IVGsX2K31oENPsvly5V7leAHGMsBaOuTKhr2EkG/v7GEeKpvZUqkfkANLDpVepxJ
	 L06lNxERBTH+RoEo0u2XyuhwCwmw5hjMeGpuGpvLUBImeHgkIhirFPNa8I16wVsyJqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
	b=MaWO99iVjh+8SLPUV8rAHcngt2apCZzvzmFU8hIEmaXH/VK4gc2IskMKnYNRMhN6T9ft
	 Lg3tdt83niLJGCcOYayjqSbJ8DnccZuxZ23cgBu+7yXVJ9yfDQfPDx04i+95t1utXqEf/
	 CwQvsO61xoJ7cmMJ5CSUBevh8XbEboTOSVeDHZRpQ+QWn/ZzauswQyArOHLy3V2kEFAjx
	 /CRkx3nRaCkyjsxKPUNi43D+ySjRYx9W51KoIycC5aqR5BqmMCl9kHkZcxshnYYdWWynC
	 Okpmne6azZRbOauZwO76FNLUFefqOIZ7SCRCyNltWVXzlLWNJhmSMYt/KMpy9qUWjoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q6GDlP/h";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD6B606A320
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6GDlP/h
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2681113c88.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326390; x=1798931190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
        b=q6GDlP/hjDW32AYTa6zzqIj+wssN7R8NGRRZbOu2jDYgaioMyaXo2XaKIofDa6TSKM
         LsUCovUuEYtBTtRXp5k2GCA5WiH3SzAL8itT8r1R/hkzARV81oRT1uD2yvuBEEfbUr9v
         3xqXj6b2K0qHKNmRXfp7C8HTyU++PFrb2rEDENHKhaj4fv/EW36o/EaFhrUZWjztjwUn
         1oVOUPMy1XnRy2llqrR9njF0TLmI1tCQOAvh/vvMEHFgSxKFKoLsBT+eFdqgHbIggdXf
         y0PkUogHC0Jzry1NOFGb55Pax6sWEi0/h5zxANMC54+CnYBk6Gh39nR46Egz9Bi3gHmZ
         CMFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326390; x=1798931190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
        b=QU2XTYlHW7/Drv5DKx0aBPZguklb0YQOKY6BdfbGX5oRrvo+5RSLqFWau2cvIbyWM8
         AuzFIsw2KjXNcw7eD2TPhDu7wIrBrfHp/w9RJ/br66rFaakxMexdmsxWgbShmN8mtJ8C
         qVo2EYXxmafv60kRHZBMFkPU5UuD53hO3TJhOmNJno0qzPcftNffAkGl4YeZAU7e/sbY
         f78UIO5xxm5eG9MZkbK67im+KIqdawOt9PHhrSoa2h2zS3TqZ6dIDnV68ANOgsoZbyBR
         RmmR2iVlF7CjHEYRIQmcu2ddUIq+rLzE2t8bzcmHVWZODY4uW3W6i11Afuvqw8uyisgL
         xiaw==
X-Gm-Message-State: AB4q+uGtal89faQeKCZ1d4soKXP207O0lR+nJWXe6VT9OAjqmqGJu6U4
	0hYY/Im882JHdyWyMb7lQbNlb4sVbc5epXNIPyvH4JvGgGUmvfsmsgRaFackaQ==
X-Gm-Gg: AZFdTZcmwCHeqwEM0mcQoiRvFNO801BnHWPfV6TC7yWmeeNoiDkyxbnSbXnIwN/6qj8
	EkoqQa/qjPdQAI/Xjp6TfFaeWSuemEyMbmw/rmyOFamU3aDF1XaTdxAvflLv371nk/ErF5xBh+B
	CuC94q8wlbDWc4hhS/jj8oYT0VQCFqrwwdTjzZemHltviSWcAlfEOqsilRRGYemZS77XW01Kzd/
	anH6auEKHn08PFyAXiMEtG0Zxy4oyzQONnA/iJ7xpZV3/fN8z73bvCyFe27/pMq/qYatMC5BwAz
	hi85sTC1Hv0xpQR2PDRvZvKpBqqmWKlQuKBWf5SM84vcVtHpOAgZgL9cD11pLz/pKYzixQ0YGtE
	V+XnXL/pJyq/wrZeziS28uP3Z/QaEgv/dUaPpxU8JchVW9ujuQB26i1Qvb5l0NS0CMKExPLpqix
	yw0l+2ecGU3IJBy7P7pMrjV+wS+gqHPFUBhGBw98+rk3BwhjmDYwzI4N36CRQn/QwLS+1EJv7co
	AKOKEHx9QyfUjw/hS3AvI2WvGhUPEXVfUnNc9I/3LcESPRYR9LeCX/OPLDhEwskeqpKsS6fyx+V
	H349C09gV8wdBg2rfV/elnf/Cu3ifU0Fk8P46xHJn0L/jq/ZRpVztQuJLmVPiW1T4N3xFJHMP8L
	BB/e7RfstNZFg1utWzQsipiNYiwaPhbGsutPS2w==
X-Received: by 2002:a05:701a:cc8c:10b0:1c7:4301:e0a9 with SMTP id a92af1059eb24-1c9b78e4139mr13807894c88.25.1798326389527;
        Sat, 26 Dec 2026 15:06:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:28 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
Date: Sat, 26 Dec 2026 15:06:19 -0800
Message-ID: <20261226230621.1562985-3-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

rmi_f01_suspend() modifies ctrl0 in place to set the sleep mode and
clear NOSLEEP, relying on old_nosleep to restore it on resume. On
SMBus and HID transports, resume triggers a reset that runs
rmi_f01_config() before rmi_f01_resume(), writing sleep mode back to
the freshly reset sensor while functions are reconfigured.
Back-to-back suspends, such as runtime suspend followed by system
suspend, also overwrite old_nosleep and permanently drop NOSLEEP.

Compute the suspend register value locally instead of mutating ctrl0
in place, write the cached ctrl0 directly on resume, and drop
old_nosleep.

Fixes: 2b6a321da9a2 ("Input: synaptics-rmi4 - add support for Synaptics RMI4 devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 8871f85437c4..7d8d3a91b6ae 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -129,7 +129,6 @@ struct f01_data {
 	u16 doze_holdoff_addr;
 
 	bool suspended;
-	bool old_nosleep;
 
 	unsigned int num_of_irq_regs;
 };
@@ -632,26 +631,18 @@ static int rmi_f01_config(struct rmi_function *fn)
 static int rmi_f01_suspend(struct rmi_function *fn)
 {
 	struct f01_data *f01 = dev_get_drvdata(&fn->dev);
+	u8 ctrl0 = f01->device_control.ctrl0;
 	int error;
 
-	f01->old_nosleep =
-		f01->device_control.ctrl0 & RMI_F01_CTRL0_NOSLEEP_BIT;
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_NOSLEEP_BIT;
-
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
+	ctrl0 &= ~(RMI_F01_CTRL0_NOSLEEP_BIT | RMI_F01_CTRL0_SLEEP_MODE_MASK);
 	if (device_may_wakeup(fn->rmi_dev->xport->dev))
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_RESERVED1;
+		ctrl0 |= RMI_SLEEP_MODE_RESERVED1;
 	else
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_SENSOR_SLEEP;
+		ctrl0 |= RMI_SLEEP_MODE_SENSOR_SLEEP;
 
-	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
-			  f01->device_control.ctrl0);
+	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr, ctrl0);
 	if (error) {
 		dev_err(&fn->dev, "Failed to write sleep mode: %d.\n", error);
-		if (f01->old_nosleep)
-			f01->device_control.ctrl0 |= RMI_F01_CTRL0_NOSLEEP_BIT;
-		f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_NORMAL;
 		return error;
 	}
 
@@ -663,12 +654,6 @@ static int rmi_f01_resume(struct rmi_function *fn)
 	struct f01_data *f01 = dev_get_drvdata(&fn->dev);
 	int error;
 
-	if (f01->old_nosleep)
-		f01->device_control.ctrl0 |= RMI_F01_CTRL0_NOSLEEP_BIT;
-
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
-	f01->device_control.ctrl0 |= RMI_SLEEP_MODE_NORMAL;
-
 	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
 			  f01->device_control.ctrl0);
 	if (error) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

