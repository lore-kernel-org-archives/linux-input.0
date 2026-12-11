Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957993;
	b=U2X/ldWaS8tB2Bga2I80Rz7yBAqu4zAInIXF4sMTC90RXFr5xzYs1bGZFvuM+PbJfhDG
	 mGHJRI3sGBN7onmd5FysL8bWEKpQjT987N33yvnf3wIVkhgYtFWFXA4gnGrtQd31Sp/6X
	 LNxUSi/yiBqkX/2IwTXJxY7dBjq5YzWZxRKzuoGXObwUMH9sWrW19Ge31pO1HkGXrST96
	 OfvnM157Pf0+VQD7/WE8vDQXKQpDXa7hB+FVVvG96alSuNZXpJdB4/Tg1KAdKgu79r1cX
	 Fhh3Hy2Hc1dibysDRqvQ+aeYbFTDPp1L/ZQasoFwB+jNRANaEwadIGaYlsL285PSlUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CV/Qg7PZYaVOBC8mOop8HSm23s4Ew+XE5OpqvaLUGnw=;
	b=lt+TcecPipGSibx+2xdrmFzxAwmHnQpEFdFAfAclb/F+McqffM3GMca5OCpmNZKz+Y0V
	 ukC/EZc6YEsVbk5NJ6UD/u9YbBFulMtgXB6EbaYK4oOImADrWvmlpvmRnlhyEHlDEQ1kg
	 4A83rB8X9vzkZwrqOpJEdgxTxaCCoVMK9f+rq1JdIvn+aD87JYvb77dOqtxxVLi8TgKIP
	 W6T+IMXjJwhXZzYUeroX79W5pSSeZcKqPP5kMBMGvdFGlCEm4KR98WoHcbJ6XKS9zA+jV
	 MrGhW89Z0V2jHrPv8jnPc/5Pq2MRSzWy9AEXYOZNs15k4CA49knc2vQSCjeCJprf7yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NL8tcsHu;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2286F60A380E
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2286F60A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NL8tcsHu
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5563bb6eabso3817866b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957991; x=1797562791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CV/Qg7PZYaVOBC8mOop8HSm23s4Ew+XE5OpqvaLUGnw=;
        b=NL8tcsHugWPHXG9dni3Ewgl5oAtsK3vSjIGVW5pYL/zJf1lRbT4UL5m9oU//8YJWD/
         czM3glwFaKP7Y76qMVjA7bmbEiDBgRqiVpuRCAGQsjO+5m9eLZeBo1LUfonW5XHpjo/F
         2nm1Evs+VFAadY3Dnlq6PkXILCUjVYkTkPOaTDcuyjT4ty8ojJJRPN/PM9MgwzjX45WZ
         mtOcN6zVDLreXT2jI7VulBY5NYElMLPD0AFTyMnBOt/Xqzs/SUlCnhBgdvNQwdzQ/AGX
         4ulAUbhf1eETN/T5d6jsJL1CcyXICBL5eaZBmXFyVT6KP85IFKiUhzWLMRs1LUBy5EUP
         2vUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957991; x=1797562791;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CV/Qg7PZYaVOBC8mOop8HSm23s4Ew+XE5OpqvaLUGnw=;
        b=2mdnu6mJbuCb52U1NgoaBpKnkYRIQKAFbKdRo122IpkvwawaniTApAqJIEmYBGq/Yq
         PouT67b03weTDr5OZqGMuMmk41yd8WDZoSyPenIkRBT3P4As9tJrCrHBAITg0YkNuCPf
         1xmK0Tq2cN1j/VixPf41PE+nDd4TV8TAfJpffwtToPiJHsGLSCcm0FxaEvtCY6z29hhb
         3tBNtvLxCSUinPEqjSg0gcry9lMEN8URVyvE9zK7a4giwAvG1k4iD8AtMnBrH5BpYXBO
         OMirTA2fcaJv6RQkN44JMNMUV3mMxGKWIyQFxxpIbn/wMN8lLwJSbexRcSbI1rSg744p
         cILw==
X-Forwarded-Encrypted: i=1; AL+hErFmqunGSGnlZO3YBklsH95a6A1kOELVxUpj8XiSZNv27V36f/RQ4rnwEeytSBUTj+LWNHcrIUxxrYa1wQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/FEWDRRwP1+29UV6YW5zzqTG122VB3ogj0cnBLRl1iwGMCnvui
	7JsRYKiB4C12Qcwp9Rl8rO8uG3+6V2lygBAM9goCHyHf/V2MNVmhcOA4
X-Gm-Gg: AZFdTZeeR3HX39dxKxqjszd5PkP0JehDahchrtBtXDRuH/5/CyAfGdfKJ+oDYMG0KmI
	3vVhymk/cFeQPdveMQIlMLW95pmNYGh/yWSEYMA1nU0rqqJ+LrFRb+7Nnrn3COZjUojKa3ZkFN0
	31nEeFuO1YoeUo4sdHheJxXioZmxdONEOqKhV/5rgLI1MTDnq7m6zFyMrbbtgXQ0d+rZqltBl0Q
	AZ5L82mT6PZpK3Pssbjb9MhJ7yIVTkpIMUkC5hRgCqN9pLVAT8qC+e96JiEOM48gg7g1P3mP3R+
	J0XQX8F4V37vBuSVuVp8bR9naPJlAeluuIxZHkl+XuJUsU4PLX2W162zH0rpwj6eqTkNBvEeXSn
	Hl7OBNEhNfjZaKZqc1Nmkkd0SNwnjSlgT8hFBw3i1apNMOtfBGjawXAcE0HqeHKyT4RkWg8jQae
	eaMYhlFRoXhpHoxcXjAEjGfpkcr5thG6DU+tSK6fbT3koXpKUClFFUgpZu1owS/Mspbz2S00N0W
	BUKD+SlnGuViK8ZZMwbkPYJrCOY9QBlbFhAXISjcOjRMp07Jaj/k//QHosa1+U0Thfe/S6c4TT3
	ZBhnFsQc0E0Gru1ldIRdCIyj0IQtgsc/Tc6jbe27t1qujf88uMWVRx8EybrHNnk7GsyFd3xJKFr
	xxRuZp/8=
X-Received: by 2002:a17:907:3c8:b0:c51:8bf:9f22 with SMTP id a640c23a62f3a-c55d107216cmr63774966b.2.1796957991252;
        Thu, 10 Dec 2026 18:59:51 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:50 -0800 (PST)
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
Subject: [PATCH 22/44] HID: pidff: Define attack/fade max and retires
Date: Fri, 11 Dec 2026 03:58:55 +0100
Message-ID: <20261211025917.2662277-23-tomasz.pakula.oficjalny@gmail.com>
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

Name some magic values used in the driver.
Will be used in further refactors.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 2bbd8267d96c..b469c1d69168 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -17,12 +17,16 @@
 #include <linux/stringify.h>
 #include <linux/usb.h>
 
-#define	PID_EFFECTS_MAX		64
-#define	PID_INFINITE		U16_MAX
+#define PID_EFFECTS_MAX		64
+#define PID_INFINITE		U16_MAX
+#define PID_ATTACK_MAX		S16_MAX
+#define PID_FADE_MAX		PID_ATTACK_MAX
 
 /* Linux Force Feedback API uses miliseconds as time unit */
 #define FF_TIME_EXPONENT	-3
 #define FF_INFINITE		0
+#define FF_ATTACK_MAX		S16_MAX
+#define FF_FADE_MAX		FF_ATTACK_MAX
 
 /* Report usage table used to put reports into an array */
 #define PID_SET_EFFECT		0
@@ -159,6 +163,8 @@ static const u8 pidff_effect_operation_status[] = { 0x79, 0x7b };
 #define PID_DIRECTION_WEST	0xc000
 
 #define PIDFF_FIXED_WHEEL_DIRECTION	PID_DIRECTION_EAST
+#define PIDFF_FETCH_POOL_RETRIES	20
+#define PIDFF_BLOCK_LOAD_RETRIES	60
 
 /* AXES_ENABLE and DIRECTION axes */
 enum pid_axes {
-- 
2.56.1

