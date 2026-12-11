Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958008;
	b=eoYYq4MZRMwz9RjWxZ0M/ez4T4vdy7LoyG2bWiRzY/1eG4UksbC4LVGj/ohcKhLJRpua
	 rfQBdZhDfAXBOQNFfuIoN0OhjvahzC/no3cJJmOtkxi3nKxOre7/14KOCRuGmHUkJ0OT2
	 XlGwMsQ2tEtgMbYwRpHlYKZCUTzXoxscp3C+7cCFNh/ETEhI9ZxKFgYNGdYqTa2CWDCp4
	 IYexrMJG4hXPZYhYiohqc8rjQoVNoSu6IsSeyGKZW6lC13mwd9B10YzU2SOTHEoDNfsE/
	 ZCXO5bNEUZdNgHk02BON4V2RSytRxfwsGC8OFB/4HBVt8ZMvJ57rdy9kKwha8o71GMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uRF0iaOLdByLaWKkJPSZ4humbxKzq8UciQ35oFNDZeo=;
	b=RraP+Xv5jeRLbZiPuQb8byVXyxnpJe0Jpg880+wDztBRtMDhfBVCkUQFzdNdI63swC0h
	 7815cYjRRbTrJoK5cy03dtOUl0BJIBWtCrP5i+GvcvPWzCKtMVNEhp/VAevQxVXfS33qg
	 xbi7Zp6GXUP1EKbHudOwpCTTjDq1Lk4pRE11uoQTc9DYjwvBY0eep1n0phwg4qzvnWkpd
	 wWTWppIalygfCt0Q1bUUz2XSnye1Dlaz8+QdMTTXD7gwEVDkf4cSoWh0zRNMp2yF4G1zu
	 6ng7hqxiouUjWnZYlSgWDB54oY3Ld1r/Q3T3v36pnHek9Ah/tKJQLmhdEYzJdre73hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onDAlx2u;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CAC60A6F77
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87CAC60A6F77
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onDAlx2u
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b75c0f5fe8so41223a12.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958007; x=1797562807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uRF0iaOLdByLaWKkJPSZ4humbxKzq8UciQ35oFNDZeo=;
        b=onDAlx2u6ZKiEko/POu9/SjVKAzNhrHnt0vKa+EU9Iq4ekVf7uJpauxd9+1HKL4yjM
         NPMuWmRohkCRvDPHAIFWNChB7bc5V/TUXtoypnuSrQCfutmNpNKw/xxa+r2hTzUVNf5Z
         oKSRy8SgzwH4AZh3tF/gF0uSCl3gnbF1BkmGDXgCyTA95g54FgDCWyaEE6GeRmxZBfBg
         1f4sNhx1WzNOVaghEHMbPMKkXjIrHCPdWGOkyyva/QCOXy+b3xI2d1DFw/iJnW7fA1f3
         X+Z63nAqBptHJBmJ6RmlHS5H0LEJOW/cvgvy7siiR2R0+mGwqeHRF3Fru5WGp4EC5qcj
         jgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958007; x=1797562807;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRF0iaOLdByLaWKkJPSZ4humbxKzq8UciQ35oFNDZeo=;
        b=QG1dSusYwebTu3uyruf5XKHxYK8UpJnyXpZAvj+ULQjkNqXW2aBfai7nPfKa/Qikpr
         lIE0Ck7rY3CLeUR36fuigU1h36EyOqKc2kT0Z2VcAkLOAuFJLLp3CUKpVgw9+M1tjuAC
         zEuHTL3KJm6DA2u/APYm8GL19cZi9ZcGJZp+yTeQoU8bur/oPOcLWxkbCj5Ki0tmpzWT
         7bdyC7NqZdRpyARjqndBhnRE6+gDAEE91nA7WsPzVnNUo6kjnHQVcTDkx0Fp/O0GKQhR
         HImYej26zQbs+2cVh19GxUmhX7dbKf+ETQpUUYgF7hD+yFx07LkpENENccK/+yPcztqK
         whxQ==
X-Forwarded-Encrypted: i=1; AL+hErG0i+mE8FP9sj0VDUKofmOAuHRf7rKDuVTPZkEwkSTuXMBTg8DE3WEpjwKly3PPgpZNl0jOe20T10wjcw==@vger.kernel.org
X-Gm-Message-State: APuU4Z92lzxIyfnlunGnMJsSpk8bkjLMbO96BohAjdu7KQwa54I3WJ0S
	Q6Y/0AFA/SluzorfE0aHkMCX99i0GFY5RPQrGMnMXQzjqSYRJ2d1YTEx
X-Gm-Gg: AZFdTZdO6Ew9oeFrPAeudloLXRRWPzclAJR3cnYR8xfmECguXlvF+neKJm7NoEuKCt/
	vOmKwvwTU2KZwbriwYgEp41ptrVmBol/a8oJ/RyhmmeP6b+8AVf5lpoOS3LyAwDZjdLtZqNneqi
	/DGQa+j1ksXDril+O326PsS2p+Buaoz4PPI38gdv6cBHJzeOFI9aFB8faaInDTTNLhiTkEGodHO
	VrnjbRe8tiMckTKtMrLXsSWFlgKCBzlI2oECLtRJYbZkapfNwn8rpTX1gz3WHEnL1hAq2fB9ngc
	JuuBpXPfPwHT4fYUoCbRxqquxTKdVdN0k3SPAkOn5nlJE/M0KslyIdUU16uNpBQJ+6N0/Zuj66J
	8Ff1CLi/4Q1e3kvxUNPQffYGcLgvSvHiNBbwJePDeHzaAH72nL7a3tylbzko0nHKEp0eQKtWl9E
	014GHR3WmMtv8jXACsSN5Rw6n45xotaFtyAkJjjgirn+ptisNYdeMAJmnRV6stj8jQml9FastO8
	jVRLzExG8i1YCszXzNBTh+YZYLL+wxkWLWyAg0O+N0LdUYhVRwqokJIdBu0nNm7tT8vjp0i1oav
	h3tYgyr33pwWTUuDaIpCchUAdX1Qf93WAyMVH09UCMCPKPqya1uXKfP0wrwyAfCMYrWxzI3mQfe
	Av/QH5T8=
X-Received: by 2002:a17:907:a812:b0:c55:8557:5a7d with SMTP id a640c23a62f3a-c55d0da652cmr79551066b.1.1796958006945;
        Thu, 10 Dec 2026 19:00:06 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:06 -0800 (PST)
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
Subject: [PATCH 36/44] HID: pidff: Refactor effect erase
Date: Fri, 11 Dec 2026 03:59:09 +0100
Message-ID: <20261211025917.2662277-37-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code.
Return early if trying to erase and device doesn't hold any effects.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 2a47001b9f59..b611e1be23dd 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1070,9 +1070,8 @@ static int pidff_playback(struct input_dev *dev, int effect_id, int value)
  */
 static void pidff_erase_pid(struct pidff_device *pidff, int pid_id)
 {
-	pidff->block_free[PID_EFFECT_BLOCK_INDEX].value[0] = pid_id;
-	hid_hw_request(pidff->hid, pidff->reports[PID_BLOCK_FREE],
-		       HID_REQ_SET_REPORT);
+	pidff_set(&pidff->block_free[PID_EFFECT_BLOCK_INDEX], pid_id);
+	pidff_hw_set(pidff, PID_BLOCK_FREE, false);
 }
 
 /*
@@ -1083,8 +1082,11 @@ static int pidff_erase_effect(struct input_dev *dev, int effect_id)
 	struct pidff_device *pidff = dev->ff->private;
 	int pid_id = pidff->effect[effect_id].pid_id;
 
-	hid_dbg(pidff->hid, "starting to erase %d/%d\n", effect_id, pid_id);
+	if (!pidff_get_effect_cnt(pidff))
+		return -EINVAL;
 
+	hid_dbg(pidff->hid, "starting to erase effect[%d] -> PID[%d]\n",
+		effect_id, pid_id);
 	/*
 	 * Wait for the queue to clear. We do not want
 	 * a full fifo to prevent the effect removal.
@@ -1093,10 +1095,7 @@ static int pidff_erase_effect(struct input_dev *dev, int effect_id)
 	pidff_playback_pid(pidff, pid_id, 0, false);
 	pidff_erase_pid(pidff, pid_id);
 
-	if (pidff->effect_count > 0)
-		pidff->effect_count--;
-
-	hid_dbg(pidff->hid, "current effect count: %d", pidff->effect_count);
+	pidff_dec_effect_cnt(pidff);
 	return 0;
 }
 
-- 
2.56.1

