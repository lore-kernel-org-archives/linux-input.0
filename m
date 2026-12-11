Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957969;
	b=Qbeeb0aZljSAFsXcxRjyhPacIUfI+bNBJGAxGdVl+wpyHB1A121I9FreHfznvzyjV2I9
	 gnKnkzULEVCPYE2mtFRf2kv8dL5FdXSc7mDGYlKK0Xt2get1JgIz6VhM17nOhBa2LEa2p
	 pMLjUWeF8rbOJAxKRAPw5qFi/cquW8sWi0OUOeMeNz9PqMSPPZpK5PNoBmXRYpDIMzsYD
	 bsf+kF2QAV8md8L1vqIqg4Bch1vUtRlQwF9Gy5aqa/nmDMJvW4ifTi3X6MDSI/KLEI2d9
	 fbRO+HGTpGVAkudOUDEUd5hjjfsphL0pR5wNBvV4ImLIYGGYMb0S/xVgY2oTGLBxJFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NrgsYm6sDETp6zs6RhWgRiC953KqF5a1rfr79b4/3sQ=;
	b=aoRJW/dTJ96MtPOdD/ChtruRebq4pl4G7gPxuN35kAUW6t+t0zo+d9EBVFjut9DpI4uZ
	 eRqYGbe4WQPaSEIMJcoazNHn9s1Ol1dNJI307IF2Qo8VoAEV+dbVlHR5vzWM1KtrhM3Zn
	 ByhlKJbdSi6jbocyirU2+XHO1M8yubjLdZeVC4Pt21wWOKeEJUtuwUNkG9rZooc4uswzx
	 4j5VoQZi4qbCJJz6AZ4AM1TLA6E01o8V/K2SFOQuO+gw4H3PC5rMOmViCZGQ/tVMiHYSH
	 ydQE203RqILXE4/QRQ++aWYSGE0Rat+Rt1FnEHyQqSimJtbUs3yB36tTlRrTEKCkZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGZsQEtC;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49698606A33F
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49698606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGZsQEtC
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so62069a12.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957968; x=1797562768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NrgsYm6sDETp6zs6RhWgRiC953KqF5a1rfr79b4/3sQ=;
        b=JGZsQEtCKs75YPcWxwheHjbhnUH9/A5LmSYgA5iwu0Ju8UTNEJ0lLsCI62qOFhScHf
         2OXgdLdKCDunvqMvkot7JQpdNRR3eEtAx35iCcAlYijxWzbpYSNAmvHsYvliPw90DRfF
         iWY+wPMZtvdloDqrWi4LgjOem4W2svmitYS+zXgEUQvyLnctLZad1jvtlVVYSBUHMDBX
         6P0SyV4uRy8l6Mv9lgCYalYMyAPaH7+bkz/J1teLzy9/j47ZQaFFCHm329EEfjHb+0ub
         q0Shg5rX99z8ezJcQcsPQGJ0VbyG6RnHvVZVwBBjCwK42Yq0CVAWk6aDWk+dIsVWF6Pe
         SarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957968; x=1797562768;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NrgsYm6sDETp6zs6RhWgRiC953KqF5a1rfr79b4/3sQ=;
        b=pS339rdg8gV8ULUGJio2hBaTKeEJLXJOF9vraRgqYWoHKqxLOG5sxKQRFR+b93PrqL
         mKk0fFWKN3NX/CLc+jF7845PaSlX7nuVWxR+fNVBXdxIAcg9THuaZ/QUVEJ+oU9QSZ1e
         SC3jweBHLNy19GlzRAP9LKxTWxraKyefvfOKexaLBYOkUvsXwxdSzR9w/axiaaRxcrOp
         /kOyYZw/w1Jo1PrqtuOrdA9ejr7pUG47kM5GAX70Jrwh+m8KVQ/dr3b8olaGyfNrq12p
         fNJ5rJYeZUQ4iB9svfo7qLUh4nVzbjFdgq+dlF+iD2Ar1pBifNaC0vYE0z6vaUBJEOah
         rvkg==
X-Forwarded-Encrypted: i=1; AL+hErGCgNGLEVYB+nPG/V618QzMz6VLETPaL/3e/aKmzsvmBVrbg6pb+UHc9qLj/wUXVgeD2zCuLHq5N49NjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHItLH+enGahqu/MCOthdKIcFk63rc7+jOmxUMeih7UdssJQgDs
	shuaI+KgXcmYwUnymShbIGDdBorYGvNnCnncndTc36qLgsOxBUImqg6O
X-Gm-Gg: AZFdTZe6j6gsPDmNd9RiZ2ZuRFPt4iGpETGv6dK4sOH+eBEmrv2KfvOJCpvKLuQ45cr
	CkEDztz35axcet56v4DczTNHAESnNGuGyztwXfnWCb1Pdo2JrCQSfoLCUscUQQu9VVkha2pt38M
	9WE6XTO6elPPq2rB1zkGPMvApxP+gomg+tHbW4OmDrX0fTgtwkE511Z4oCPMI2AkTJf7MNRlM56
	flhsHqXVfhHj2w6n1zjO7T5IGyCzhIObD4RNHbf1aw8W9t3o4JodZ3UBL88Kx7OCCO2wzeNnZ0H
	35l8VUSXGUJ+TQ82OkWGfmPF32ePbCav2KqDVn0ELWVxxTF4TIsR8BW9UH6KGoAovYS+wd+P9/l
	3Ybais+I7EySdLZsMZ2Fo39MPR0AjrkSHj2Y7HVG51rONAc89LtBGjnCWbch9SgUcp8tL//uRb6
	ynh3tRpIVwjNFZKFvjjH0CJZdy2ON1Fq3+hexd0sJbatdldXUhCKP+vtKPOBMoW3C4f73OZqZY0
	d43jne2YG6VM7eFTTK37BUXrb9UVU5WUksTbkfX56QLHA1WCa3L50h2fL5dXVx8C+ae4sZ0F0sS
	Tvkv+jZ2qoeeG4DdPT5ssXT5ZtXCFCkWhn7DLfPmZYzB6ME6Er+WSRFvbSaELUysV7TDh9dABxZ
	bxN/aIKE=
X-Received: by 2002:a17:907:fdc9:b0:c55:957b:a57 with SMTP id a640c23a62f3a-c55d10ad198mr77278066b.3.1796957967489;
        Thu, 10 Dec 2026 18:59:27 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:27 -0800 (PST)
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
Subject: [PATCH 03/44] HID: pidff: bound the unit exponent rescaling loop
Date: Fri, 11 Dec 2026 03:58:36 +0100
Message-ID: <20261211025917.2662277-4-tomasz.pakula.oficjalny@gmail.com>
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

From: Shengzhuo Wei <me@cherr.cc>

pidff_rescale_time() walks the device-provided unit exponent one step
at a time, allowing extreme values to cause billions of iterations
while ff->mutex is held. In a UHID test with an INT_MIN exponent,
EVIOCSFF took 3.1 to 4.3 seconds to upload a finite-duration effect.

Stop rescaling once scaled_time becomes zero, since further
multiplication or division by 10 cannot change the result. The u32
value becomes zero within 32 multiplications by 10, and the u16
input within 5 divisions. This bounds the loops while preserving
their results for all exponents, including wraparound.

Also warn during initialization if the duration field's unit exponent
is outside the range -8 to 0. This helps identify unusual device
descriptors without logging on every effect upload or changing the
rescaling result.

Fixes: 8713107221a8 ("HID: pidff: Rescale time values to match field units")
Cc: stable@vger.kernel.org
Signed-off-by: Shengzhuo Wei <me@cherr.cc>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 856e49249936..d0638f6b5a78 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -354,9 +354,9 @@ static u32 pidff_rescale_time(u16 time, struct hid_field *field)
 	int exponent = field->unit_exponent;
 
 	pr_debug("time field exponent: %d\n", exponent);
-	for (; exponent < FF_TIME_EXPONENT; exponent++)
+	for (; scaled_time && exponent < FF_TIME_EXPONENT; exponent++)
 		scaled_time *= 10;
-	for (; exponent > FF_TIME_EXPONENT; exponent--)
+	for (; scaled_time && exponent > FF_TIME_EXPONENT; exponent--)
 		scaled_time /= 10;
 
 	pr_debug("time calculated from %d to %d\n", time, scaled_time);
@@ -1442,6 +1442,13 @@ static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 		return -ENODEV;
 	}
 
+	int exp = pidff->set_effect[PID_DURATION].field->unit_exponent;
+
+	if (exp < -8 || exp > 0)
+		hid_warn(pidff->hid,
+			 "duration field has unusual time unit exponent %d\n",
+			 exp);
+
 	PIDFF_FIND_FIELDS(block_load, PID_BLOCK_LOAD, 0);
 	if (!pidff->block_load[PID_EFFECT_BLOCK_INDEX].value) {
 		hid_err(pidff->hid, "unknown pid_block_load report layout\n");
-- 
2.56.1

