Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867298;
	b=QHVcxlt7HMq2HCOVTLv7qOEfr3g9HdKvC+0eWZlwwSgOVIj7bAb77SOGQI7d2GjTtLwr
	 zEyBZUpFxrY8ml+AJ8gwFdSlimP8kDncR2SsPk431XuZbZbIGZQH3XLfNN2vgHDdh/kjk
	 gLjOK4DZu4n94bLC6VjPf6uuAPHJ8VN6GkLo2D7Mj9kX6GpNDYI2XTCayL2fkDffC+Ssy
	 iOONpTkdasaHysWA0j0zt+jIBIRt5zepbxguTI71kEEDiyue/jJ5nHSxX9zWPb28013WF
	 9qSpDEmLlGGpUovTbBzE1F6E7wmozGtJyuUB6zgdaeAE/jONVVoZBe7og6i3d7krZLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=34Fo9RDzjylfd5BIcfk2Qyw6Lk7YYpatCJDFzaRU3MI=;
	b=Dsdi16UWT+vyaoFPjZ4MUnsAXd9q+Ww3GpG8Jr7Zb1nJvcS0Gl9iEKFB5goNidqq0qgJ
	 AvXdWcd22vv5DuoKArwmrT4NOZtMn0T60NS9hHHVWbG9z3CaBk7aq/D6qOujd/OYgvi/e
	 JwbIA6CCwp9gV0duLT40Z/xTvAgxlg1WHtz+ZvnhAVIODSP6vZ2tPBmKYebLY5VtbKo+j
	 VFtqJ4NAa+3XsR6HI9Gaof1d0j6HbaNWSBnySPU1lz1QUY61UNXkFufYWF7mv9LH98SBR
	 HSs1I1akExS3H61uYCNGVM1lojoI1pkJ7cwQSdemmWFJBAndXEhJgaGRYv1IqQskaMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KpV66p9P;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640CA606A690
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 05:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640CA606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KpV66p9P
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1430eec0070so278474c88.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 21:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1798867297; x=1799472097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34Fo9RDzjylfd5BIcfk2Qyw6Lk7YYpatCJDFzaRU3MI=;
        b=KpV66p9PWgfbbfnCyZjl+I+rmDyi80Ebv/uDXYHG2VvlteAEAN6B5s97fRX4Ei0oPa
         TqxPogqVjj7UBUf20D8Hb2yknvaQ6b29ENEowMZJC2D20v0KG9nkuBf+PijpG0rJuk25
         JtvaBkQlr5ogJ8qkSwJ0ZvrjfBSxkokm07be5Jg95LfRxAtajY5jDslj6Xf1NtQ9KaPt
         kiqsYN8mkRhwQqAN6iQ18HdUR+yFnyONtMIvHVY8Qg+4Cu6PFlZrDrjlEpy7NvCF9TPX
         LI6ZV8WecPRtseyzB61JBYcr8kFFFQhL0lX67MN6YqPq6NoK7nYf2unMOJ0sUmthP5Tg
         dSMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867297; x=1799472097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=34Fo9RDzjylfd5BIcfk2Qyw6Lk7YYpatCJDFzaRU3MI=;
        b=rmIX9hM8OUb5cCjg+sHmsqoOM17OG6Hxk7G2QzzHInX5Sq18QtlUXFemfH0q5y+KWA
         FdeyVOGMt8xRK5MS5TrRayAz4ZNL9faAtKGJrwtd5/ko8Y4IXZzgbx0lyr79xh+8M+JI
         azlTC+UlOFCX5+xIMeG04rqmYicxhxZzXOjTsArQ6HXn0QEF886kwgf+X+czddqCUvSi
         v8zDxeJOvtGjtATRF7pz3n296JOxYDGNzuoLfLBuE6UMX5ShbW9fip3ZzVfuJYMJ5Ny6
         P22Gb9Jv2iuQKgJvVuXuvy+jUEvFp4K8mM7w++CNzerL+NhcJ+tUYnKbteKrttgunF2V
         qJvw==
X-Forwarded-Encrypted: i=1; AL+hErGYJ2hAzyU8lWR50Ey8aNtdu1OkZNj9Rhtgg9HJIB143e5z6NwZJjdYUCiGaiJcevr3pagJ9P2gTsnmJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEL6mh0z/DPsIUMp4Ye35Yy+81WmYQ4Hy/h3nAVpkUFB+rOZLgp
	YdpcIGMH16DjA+r8NCQ7us3XQ85StQ2Sebv1hr8Rq5NrKh0RfjWsNrU2Gh3w1E/CI6g=
X-Gm-Gg: AZFdTZfkuIfnFgs5IWwFX8CrnaB+N1PBNDo6VWaBYMSl5dsjmrye9PhHQRy01jcfOFU
	O1VLQSAw/3G/u9fTBajHxzAPVi3INDMGV/gNnPlu/9YoMYzuvbYiCIMW5JS0hv7bD5KR3uWlgUr
	VYN23gcsfpBEDqd5a/DoXeyhSMAEQDELNzra2nuO/96L0N8iuJf6lgWEObDz+Ipb+4tav22/zIK
	xJUmaGz1FKglYORlJsWKTPlEeNB1CbBRrgKsr7bEJcFb9D8kVCk1qWI+i5x01uZPswTa/40DjTX
	Q1z7tU5dZWeydHR2k5/PTjkgIaNPBrizOZywbZF82rY5Epw0QCVevjQZmO+KnmYzLVcP3fFp/Hv
	hDaGEfpgsMiAXJAIY6xZDY7nACnPvWuImHxGsOcxPsKsGck/NKDYn+/4opiEmczC2+0lTGCy25E
	wwIQEEfJH4BkovdIMboMPRyeWWIRwRDiymYOhA1KE0K7k25p0IEMWJ0zgMuMXLSJIq7o5rds9vz
	fzB4a6tYX/lgIbVGe6yWdzyJzQ1lIoQKaOAeMCnVgT0slLUMhvd4106EldMERTgJMl/wseqUt2P
	uHABZdw0W4FPa83v6X3Nit/jqGzyqwDhSfWHU7FwOD2bQtFkjgnB3XwEcY+jnJ6TuvlYJo2PNn4
	MoARLxxKBhEbsCsH3eXgN3LRPW2ANCUHCabqfgxes5ZiXSQW9qI5A1v4LYw==
X-Received: by 2002:a05:701a:814a:10b0:1bb:4ee3:95b7 with SMTP id a92af1059eb24-1c9b6e5020dmr45935861c88.1.1798867297491;
        Fri, 01 Jan 2027 21:21:37 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:32c5:79bd:d4c4:da52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm127143911c88.0.2027.01.01.21.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:21:37 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kenhou Iijima <kenhou@kenhou.net>
Subject: [PATCH v8 2/2] Docs/ABI: hid-msi: Document -EBUSY from delayed-ACK waits
Date: Sat,  2 Jan 2027 14:21:29 +0900
Message-ID: <20270102052129.195389-3-kenhou@kenhou.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102052129.195389-1-kenhou@kenhou.net>
References: <20270102052129.195389-1-kenhou@kenhou.net>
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

Before sending WRITE_PROFILE_DATA for M-button mappings or rumble
intensities, the delayed 0x06 MCU ACK guard waits for any open ACK
windows from earlier timeout-0 commands to close. While a single commit
window simply expires after its bound, ongoing delayed 0x06 ACKs or
repeated timeout-0 commands (such as back-to-back gamepad_mode or
mkeys_function writes) can keep the sliding quiet window open past the
wait bound and make the write fail with -EBUSY.

Document this -EBUSY condition in the button_m1 (referenced by
button_m2), rumble_intensity_left, and rumble_intensity_right sysfs ABI
entries. Split into a separate commit from the guard fix so the fix
(Cc: stable) applies cleanly without depending on the preceding ABI
documentation patch.

Signed-off-by: Kenhou Iijima <kenhou@kenhou.net>
---
 Documentation/ABI/testing/sysfs-driver-hid-msi | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentation/ABI/testing/sysfs-driver-hid-msi
index 94162179f2c6..403da74e1f42 100644
--- a/Documentation/ABI/testing/sysfs-driver-hid-msi
+++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
@@ -92,7 +92,10 @@ Description:	This controls the keys and events sent when the M1
 		This attribute is only present on firmware that supports M button
 		mapping. Returns -ENODEV while the gamepad interface is not
 		registered, -EBUSY while the device is suspended, and -EAGAIN
-		while the driver re-reads MCU state after a reset.
+		while the driver re-reads MCU state after a reset. Writes can
+		also return -EBUSY when earlier commands, such as repeated
+		gamepad_mode writes, keep delayed MCU acknowledgements pending
+		for longer than the driver waits.
 
 		Applies to MSI Claw line of handheld devices.
 
@@ -123,7 +126,9 @@ Description:	This controls setting the intensity of the left rumble motor.
 		that supports rumble. Returns -ENODEV while the gamepad
 		interface is not registered, -EBUSY while the device is
 		suspended, and -EAGAIN while the driver re-reads MCU state
-		after a reset.
+		after a reset. Writes can also return -EBUSY when earlier
+		commands, such as repeated gamepad_mode writes, keep delayed
+		MCU acknowledgements pending for longer than the driver waits.
 
 		Applies to MSI Claw line of handheld devices.
 
@@ -139,7 +144,9 @@ Description:	This controls setting the intensity of the right rumble motor.
 		that supports rumble. Returns -ENODEV while the gamepad
 		interface is not registered, -EBUSY while the device is
 		suspended, and -EAGAIN while the driver re-reads MCU state
-		after a reset.
+		after a reset. Writes can also return -EBUSY when earlier
+		commands, such as repeated gamepad_mode writes, keep delayed
+		MCU acknowledgements pending for longer than the driver waits.
 
 		Applies to MSI Claw line of handheld devices.
 
-- 
2.56.1

