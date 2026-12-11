Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958015;
	b=1StwfOQvW/XCXcC0BMdO3SW9XbBs5j2RIAq4fxiOHytbYzco4suKlqRIT5UryOoSvfdf
	 Bz079bt42SH/7FcwEVnc73mDnFlG+zeLVyHnv0kmI2Ic2X5X+nilf+4aZKdsJq1QIi2d9
	 ux2iAFh00Hu4SxIDPbEViRtqAKiUHtB/zAP0Ic/SCrH/rbiZjrfHFWc39ksZdp9Fr6pxO
	 bMBifkcT24Gm/GVRP2xkwF0Z0UhK3MSYSM1eFSUdUwKOqUN3lO9FIRSyCOKwcMHIOPeId
	 /znTAB0dJ4L1nNSyGAxjrWiBXL327g0zWLYY/Z6Uel2g7MOC8X1uJvf6clwipSj5Z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ncpitOdF1FJp256rV2S+5ekpjuBWjJwVwpIgTKeNLxs=;
	b=C3zJytngGhLrkXEGiuERO9HCWUrRjOur9X3pX2UG9gihVnXrl+64qOK3Hefz0hRWffpJ
	 RJ3ZN6mJ71TvGTFfZVKfR+k1AiczlCGmSpAfrNEnOg2OKFVC1DLGW4sW8ZQ9COLpR+XKC
	 Q80D4ZBlSTZE5jIk7fjS/UgJs4lnru2bLX7vAuryqaiFItBeEjtCe5POMdr83tjhQsUFa
	 bJcWEiLPxQ+ybf4OnckACNUMEtS+8TJQeazKxhPLgg/T8pEZUZxNSCWGnHqAjoHsZbTDJ
	 3j4aVeVNbgDUGTz+Nc47mybxcvEjQw0pIbTEKejlPllDYYHzGv+Cv8TlbwGk5FrYCJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2CQ1TWU;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FC360A3822
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FC360A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2CQ1TWU
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c52b17b9a08so4911866b.3
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958014; x=1797562814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ncpitOdF1FJp256rV2S+5ekpjuBWjJwVwpIgTKeNLxs=;
        b=d2CQ1TWUE8GeHk2s1UHoVPI7hJWSccqjmispkf+aJhaWhE3gkzHIUOMOqLOVRnOlMI
         Q169hYRmm77vgEWjwRxD5R3C3Uc60rx/zmVGSyhywZFR5Obnx53M5vQlrHmwEVhu5a3K
         NltVqfplhrF1pO2GRalHXX4n8Kjqx/1nkbcmSrvsTEXFMXnLAzwKIJowdASYSIxEUeel
         rpMzl1HdnclPbbnto4r3VzuQBa0wbBNll1y0EghOa/vgJfHwzoAW7JHwsLJkLeZcFnSs
         4dciHDTes1Xkl95OTUT6spLTlAjeKeUPdTwaBUcsQ1j77e65VMDmFzVOoRV+Y/VuM1xH
         STVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958014; x=1797562814;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncpitOdF1FJp256rV2S+5ekpjuBWjJwVwpIgTKeNLxs=;
        b=iZ56CjOu2h672MWECQ/hKgQRnGOc6bGjn+ydGrG1g5ijR/C6P2piAGDdiu1hZRI538
         e0b9eRqHZzj1KqOwbWXJjNkynCq/Aqce+fr4j/VL2mHc4mkEGMJxZEvCXMO5kc7Idaec
         YnzQYYDSuzQdDprDSMfy6aUDj0cesbSm3Ce7XOE11VmwolW0rRV11C6UglE+2ylUY0WG
         5JW5h+Zbt6m/1URzHaDRJRrhH2PEZDLgEpa/C29RXDFIWNd5DoIW+I/Th5Nyeua+VEJu
         P6lOKHv7bOH7hPw1jKIv/e6RtuLVcGKgoOq14thY4GrIk1n+Cti6991dSR/5f1fXZ+0B
         NAQw==
X-Forwarded-Encrypted: i=1; AL+hErG5QZ8HhxC869N/nd6zkIsCa4yr3u9t4o/fQVs5lm7Q1aaY1muSpO29k3cYLPWdkxqVmaznymx9zGebRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uESu6+c+usD5OF0MncsK9Rj09jDJTKh/+Z8Pp63wQLBXyZXjSP/
	+x8un8remr06//nrCM2JDEMSTXLupWnIAO1NA6f1Ja3CVuxl+02f00Fr
X-Gm-Gg: AZFdTZe4xoVb069uWxjlusFwv7vr5vM5fUlQBzWx7b6Q0w4duqTguDa+U5yPh9kXCT/
	TiugsaNgYpndU46CZ/asoY2cLdbkdmS4pvqfeSbI67XDgUcK1GRoGPVz1mWLx4gta5Lv6uoHVLn
	AVNbzak8ARrMKr/VtgpCDjjhgYGUNf/BdfFyY9rmJrbJ4xNn2P+oTrR/XZi/gETsshSrl5jqSU6
	2ayjQ9XHfCnppMuUc8gkEVPxT0yvk1IxhNvZV34woFHDgS9xCHY+a7AsBIVn/iTLybyE0EQSTDR
	nPlpodJdRcu0cAdqUGUvmAnDag4M3VI34EGEcQh75AamyogX/2wE42n0irT3PPSJVXgG3ZMARbi
	TGw5kV4/QCeCSWKbQs4JQK6DBleUZUBPbGAwuYxl8tVotEKq3bZfxRLW0JGNw4OwSeoeD5yv0dS
	RbevT5tbRiIwAkDCULxnS6GFV0DLHKuv7KQoTI0dGmI1NggYOYUHOJwxgBYCBXE/HkGlvXtAan+
	sSAEyFhYPK2geaoYKHqFjqEL8mUGrDwRsTutI8yLYXUn97OkI84gVE/r88/5UcFZX7SijHlvCDQ
	YNgVHUzmy+vfq5JVSEBl4ZB/MxbBeeQu0+t+vQackjX9ixIOX0WhNknhNTmM+p6XRrie2xdOtXU
	o7idHros+h6zCqYIT1ag2876uFVBr
X-Received: by 2002:a17:907:edcc:b0:c55:791f:fe45 with SMTP id a640c23a62f3a-c55d21c13a9mr63979866b.2.1796958013915;
        Thu, 10 Dec 2026 19:00:13 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:13 -0800 (PST)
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
Subject: [PATCH 42/44] HID: universal-pidff: Add VNM Elite wheelbase
Date: Fri, 11 Dec 2026 03:59:15 +0100
Message-ID: <20261211025917.2662277-43-tomasz.pakula.oficjalny@gmail.com>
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

From: William Valzelli <info@w-valzelli.dev>

VNM Elite (0483:a3d5, STMicroelectronics VID) needs:
- FIX_BLOCK_LOAD_REPORT_ID
- MISSING_PBO

Signed-off-by: William Valzelli <info@w-valzelli.dev>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-ids.h             | 1 +
 drivers/hid/hid-universal-pidff.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 85902527f3cd..62f6003e8152 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -740,6 +740,7 @@
 #define USB_VENDOR_ID_STM_0             0x0483
 #define USB_DEVICE_ID_STM_HID_SENSOR    0x91d1
 #define USB_DEVICE_ID_STM_HID_SENSOR_1  0x9100
+#define USB_DEVICE_ID_VNM_ELITE		0xa3d5
 
 #define USB_VENDOR_ID_ION		0x15e4
 #define USB_DEVICE_ID_ICADE		0x0132
diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index e77e72ca4d67..a829de6cac05 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -178,6 +178,8 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_LA_PRIMA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_TONY_KANAAN) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_TURTLE_BEACH, USB_DEVICE_ID_TB_VELOCITYONE_RACE)},
+	{ HID_USB_DEVICE(USB_VENDOR_ID_STM_0, USB_DEVICE_ID_VNM_ELITE),
+	  .driver_data = HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID | HID_PIDFF_QUIRK_MISSING_PBO },
 	{}
 };
 MODULE_DEVICE_TABLE(hid, universal_pidff_devices);
-- 
2.56.1

