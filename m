Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958011;
	b=loTHv2mUsZUk8v/zJOfhEGiouTGkDJqQ1qBL4DeL3W8z2yzIaBhAqXUvckuuSgR7dsPt
	 NehkH+YtYFVIQSWtOrUCVXLh8OX1JYRIgjPj9tKHItELuVN717Fa8D1WjbrpIWqmJYrA3
	 6uFhBxqeDKPZFnIvfIhdQi1xxkWRNH6Sg71qoP8zaG1330Jecun9XUP8TRt6dv28jUBHP
	 2aE0OpKlYvDXfmPF/heyyvRH5le80OAxoxKN0OljBHDrAQTcbUIr8A0qPUTH08NH0Nwx6
	 6V+4OldUvmxMcJdUgBepessRJrI72c++eU7cibAxUFCGxTJeprOrD1uvGktJJ+fXv4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OgnvMar0eBtrTW0Sl0b1RlAkYH+9iTVgO4MA3b5ZH2E=;
	b=iYUT4k0gRvpRatJde7rBLUEeYc2mQxr1Itz943PZiusgRfaDFQe3YRjy5MrM8hjXRkJo
	 aCD70gped8UiIia2zbudWoQD4IRHnTMyz6EChwxCXBwQrACnY3/awnS2/ldwGW5qg+dEM
	 i0mJIeXUG3T+mZ7e6W5TW4oL1Q3QrdnQXxj2+q0+f8xH7rGa4bSYou2tInieJyh6mKAZM
	 oPDg6wFouvaRYJQzTb0SyTW0ll634wkHb1JXwJiLIVxxAkPTxO5W6U61W0ZqKk2YhK89W
	 rs0rDxzhGewuOOckzueYycF2SjNOQu60qXM7pf+Cp4YouqIOLMrrsaTO4DKy1Dblj8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6EEBYnR;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AA6606B6D4
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AA6606B6D4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6EEBYnR
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c52759d62feso7067566b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958009; x=1797562809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OgnvMar0eBtrTW0Sl0b1RlAkYH+9iTVgO4MA3b5ZH2E=;
        b=p6EEBYnRfLylM7ejOpEaG3v2qwLSTI5IyUGxhvTbTv8/xQ0oWZOSQ/faig0BdF79Cr
         XEP4FEDGx4ojEJDXAiRQAS67VjyJMswT7w7N9qHcIjljYVJWq4gV7/FprsI9ejiYJLaD
         UfJGA5Uh3JGxmH+18q7ZfcPkqzb3KjWV4xHR9jHYntdgM825o2PMWbG65XAiDM340LLw
         HacdtoR7R930ophAeny7bjk/00AKnQxudcWEXxiR1QYcBzAMR0Ege98JZRNlUowYa4Tb
         xLI8cuS1IW/qJW/WhoLvPw0lHtsQbC5I1md93JH7QxYHFaL+/dRzGqzYzy7PncBVEB+2
         2Gog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958009; x=1797562809;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OgnvMar0eBtrTW0Sl0b1RlAkYH+9iTVgO4MA3b5ZH2E=;
        b=a1FLxzfUr5Hv1bZkyc4hPFoJLP58SQhxWUE7s0ZIZOCHn2MrrQj2xpM1+MfewMp+Ec
         PWiazoenEerMvBm7cDoNUAAo4LAjhtuuhTwX0Ibc2ST6riRJxX/pJKga+71Vc90z/Uyd
         MiZ2Lns+m8qw3neI7VnkWbqMGcvTTB5eVVt/8KNG/dyyHooVplA5toBr9k1ncY1R8Ij5
         K3L1YXZkrwWoupkgwxQWSjjcP/Fus+8LP+ZwPgGpU2V5/CdCDDywBqK7dWIp8K6BtCpr
         Dv8j1hvJY/lDIDSdmmxTkajO3GSCYu6fqNwPTc62pWx8thHeWDETKgyD6JOKjl5N8+xe
         5oUA==
X-Forwarded-Encrypted: i=1; AL+hErErpiLhpzmhD0PL6iWX1lZsd0M4D73xfCbEyB8fycFcoQlF5gKQRbq8+g7u4y4AICs/as00F8U3Qxa8bA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQLoA+K1g+pyYX+FcpssMG+Ho9b2fuWMOF9eEwCs97f3B+9mdu
	VKqCztW0GnYV8I70tF21ERUkYUzhLO+vDY8f/a0Q6BdmHsU8Aez4i8cT
X-Gm-Gg: AZFdTZfelEtoX5DvaK+g4J85/WWJ7GwAIHMPT726vfwjFpVeCVmvzyZx7fxH1coKdr4
	UnsHdxDpWQl9nsdG+Rylr40lH8GMNk91+IGuZNU+Wfhd/od9/jNxTJrlnAxAjz8OFHnyHMnhdiV
	f75GolE7i7updR4sTuV8VTqQVHjQPNXdqiSCN1jyOwfYIEzSuVROEnQgx5sgsqXUv86scN4L+xq
	ioW8bCKrmMw613fMDRjwHQsStN1Cm957fOVlQ2vc7GBBydZcD6VKCK6GHg/ofrnGfI4cDjfxUDK
	rzhYY0roClMCFFQurWlAYAiLIQRnVoqaKZflYqZAfHHXp3uidCjsBg1bf6d2WHtMbWm5YK5Neiv
	aeA8i39U46TCJcOqo6lkDSG+f/EH+rvGjUHDprp097UWMvxFMPMys81DzdzC36CRaL5JlC5PtiI
	PGaM/aGDb0RXj8fB2oIIGTv81etYcrJDEUfEiO83iGU0tCCbViYHbaAvg5gMn5UJk1LRyDDx9Rk
	2MVVD1s5DCCgYdl5Emu6PmA18Shlr8tRtMpCnXqrvj8ZxF6ICb0piDmqefdhDsnpEo7o7fEXos7
	djCUWYRuSroFFqsspQdg/HSc/UHhMbhrdw6at/l88wuv/KWq5ItLz8km5EKXzis4afJrIQDGDSq
	Qt+WeXlA=
X-Received: by 2002:a17:907:a601:b0:c55:85f4:859c with SMTP id a640c23a62f3a-c55d101eea4mr79467266b.2.1796958009259;
        Thu, 10 Dec 2026 19:00:09 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:08 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 38/44] HID: pidff: Refactor autocenter
Date: Fri, 11 Dec 2026 03:59:11 +0100
Message-ID: <20261211025917.2662277-39-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 33 ++++++++++++++-------------------
 1 file changed, 14 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 980b124c8f4b..fe14f6c3c0b9 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1179,31 +1179,26 @@ static void pidff_set_gain(struct input_dev *dev, u16 gain)
 
 static void pidff_autocenter(struct pidff_device *pidff, u16 magnitude)
 {
-	struct hid_field *field =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field;
+	struct hid_field *bl = pidff->block_load[PID_EFFECT_BLOCK_INDEX].field;
+	struct pidff_usage *se = pidff->set_effect;
+	bool play = magnitude > 0;
 
-	if (!magnitude) {
-		pidff_playback_pid(pidff, field->logical_minimum, 0, false);
+	pidff_playback_pid(pidff, bl->logical_minimum, play, false);
+	if (!play)
 		return;
-	}
 
-	pidff_playback_pid(pidff, field->logical_minimum, 1, false);
+	pidff_set(&se[PID_EFFECT_BLOCK_INDEX], bl->logical_minimum);
+	pidff_set_effect_type(pidff, NULL, PID_SPRING);
 
-	pidff->set_effect[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum;
-	pidff->set_effect_type.field->value[0] = pidff->type_id[PID_SPRING];
-	pidff->set_effect[PID_DURATION].value[0] = 0;
-	pidff->set_effect[PID_TRIGGER_BUTTON].value[0] = 0;
-	pidff->set_effect[PID_TRIGGER_REPEAT_INT].value[0] = 0;
-	pidff_set_scaled(&pidff->set_effect[PID_GAIN], magnitude);
-	pidff->set_effect[PID_DIRECTION_ENABLE].value[0] = 1;
+	pidff_set(&se[PID_DURATION], 0);
+	pidff_set(&se[PID_TRIGGER_BUTTON], 0);
+	pidff_set(&se[PID_TRIGGER_REPEAT_INT], 0);
+	pidff_set_scaled(&se[PID_GAIN], magnitude);
+	pidff_set(&se[PID_DIRECTION_ENABLE], 1);
 
-	/* Omit setting delay field if it's missing */
-	if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DELAY))
-		pidff->set_effect[PID_START_DELAY].value[0] = 0;
+	PIDFF_SET_IF_EXISTS(DELAY, pidff_set, &se[PID_START_DELAY], 0);
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_EFFECT],
-		       HID_REQ_SET_REPORT);
+	pidff_hw_set(pidff, PID_SET_EFFECT, false);
 }
 
 /*
-- 
2.56.1

