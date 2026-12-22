Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941238;
	b=dykdFxnmm+QxLyfNzfD5oS1mkdL+uz6QfOFbo12rMme48HQ1HaV0WWwDz7tr3F8ATYXp
	 eH8hYeAAr5qofcVFjvv5A9OuRhpG2amorYE/yT1ccaSMB+KXH+66kGUEgevq2CAD4jbgv
	 gnVqLCQpelNy5keD/OgvFWGjTEayk3w21J6j/1PAv8l+INVT4uMwubwsGAIGaS4vCcYj6
	 eHBMZWfCPIwt2Xqv0VdKYDoq2ZoxSLvrQNo/jiCYHucTXSV0BXIst7KnLiDg2mz5ucsCM
	 Wsjo9AyMj3jvLYmaGzLleosqp5bCKKBKnvCsJlg5wbi9fF4vB1XDfbdtJF0ZNwyyRxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GSzk6TFkKfr0MOvnC9C7ZPUyB+gafySBqSJwq9GM304=;
	b=rSbmhH0huxfnh0q7Rl0DeIh/Z1ZRWyjG6xKjS9paY62Y4zaZ7d/MQaWZnldddfEDDCmd
	 a6icywc+zqrJj67zRQOoq2nCZEiHLsNrdx6xqalqCr7jdsrJUnDjYVXDZ5iCFmpslq1cV
	 LoFaZVp22hFI4OO5hKvnu0ASwDlzkD9471nU5mKs+VxfjHddvliheLVcv4Woey9vhy78g
	 Ut+iQRFifGnv+xs5neRf7xc1pbyJwBrzpqmmDse+d2O4YCMVLf5z7e4d6b/w6SlysE8kt
	 LPp7df66ZnLwSlMS2EzWlQ3faXBAnfByzFu3ue2KWypdEWHdGBx0ZXZkguzJsxF8Pcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpB8DuQR;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4AC606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 12:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpB8DuQR
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso650468f8f.1
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 04:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941236; x=1798546036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GSzk6TFkKfr0MOvnC9C7ZPUyB+gafySBqSJwq9GM304=;
        b=UpB8DuQR1W9TszgH2bArxud2oqFKKIWmkJ/yUR+4DX53ZD14H+b5YiCK5vQgyNncvd
         qwKvXOogbx0SMu1/GfgmICC7WpGnltolDE+4cxmDJrNpVGwtHKLeCPzTValj2I+DOAvI
         a2P2KBeam+9HLk2pbGRxeXG7x0SOHc+IjaV8DtuRoIBn9L+4N/tPdR5PVY0CLNhn0G8A
         wjDw3AH9269RBevFxJBuf61mcpOrTNZmTZPKxXOPGfGBl+mAfLeAPS6poMFYTwu15BvW
         eHHvCKoKucmqO4VFScKzKaCvY4jm9iAFE0BCGUutmHo0Ev2XjREKnHngM084aT1bh5Fu
         NcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941236; x=1798546036;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GSzk6TFkKfr0MOvnC9C7ZPUyB+gafySBqSJwq9GM304=;
        b=zfMC80367fTYPNVKKmT0ZNp8V0s3AHIJnv8qmPLdcdHToRwmP6C3/yMjEdx0WzEyVa
         9NJpuuzVvEXT6fhEFtz+VnHSP/OsohcNECpfAlJC3sNEjOw6qU1lulqrNY2hySrcKjS4
         2/cpRj1TXHdFkMJacQvaasGSafXBaEI3vLkLIPO06PzEIHjz0cp7RXbe7g7BnA2cvVxb
         a+8Aeh4J1P006vfIdAxkxS9tytMvbotuscVklURCy8mvpCfFA0YOEmREyvvJ87g4MzhG
         f3g8PSVzhJ/A0DXyBqoa7Iq4EjfdDxbqhQf9gSftxPxGDhdfy1feWG0KVUjsAC0blgNU
         iFCQ==
X-Forwarded-Encrypted: i=1; AL+hErE9RE1ClM7GB9qawcY/eRFCFHhVgEpviDnvPIznEnvRpmaQlEljtW3obncHs9cPh5uhdIk4Q/gedbB8jg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFL00sOHG1Wr1Y170KxhGzBigtQQv60LgQW/d4qe/KLcqfauiqv
	GE9jUIjZwLn3Ry08zcREA8KjeSJcWjWgIvUA2n6y5toM1SoEkz7P8fpr
X-Gm-Gg: AZFdTZf432a5XSt9cWcnQvjJwHVOl3gO2C88Saxqnv+xx6YL8MklsUOsYdYOyMs7+ES
	Ejx+Se81ZVyr6ugQPXaRbDsXfOxhAaLk0kL+HnEHCkI5w4moMZvfDcO+P5xo4/P5rXnSZVBQenX
	+LZsp6nikFtJp414pOOvXp+inmYxLrG3upZ2bdxmXt9QvoqAEfJ9XSftj5AUqXzlszYoGRW6hUi
	mq01cFSJpdNPXPiOOSll8c1XFLgowmD7/6A293QJcAhM3F3fty2znZ5+QQovYlIiZ+lvGZydXx/
	Z7o1CkjqV+FI0esDEZagzux6zp/YzwBx188wEHxy0ktJ6hwpJ2J0pmfiU021wW0QgOJUQmo/SIM
	YLtq88WiZ2+fAFNGjhq2VmBVfZ40Nw8VDutAxsoMHfB+URdYYg6opWwmtlPQI2q1XD2Cp8SPPAc
	mGAfOgxhYwyxprYo5V/aIoh8fBeqOV73ivud/Y5QyYEKh0W1yO1hUjO8/YhqwXrXlpVvYN9Kt/W
	ArXJWD0NDZMNiTOebA+RAkjurvY0u0xfpSeNgERFbkhRIxna3WrbXSSYuzqNuCdtPR6OYgiTyLx
	k1cDtTP+gYOn/qJK9+z5K0YCoaz3ih3f5pansUAx04zH8d1QZRbl4ZmJKIAssoLgz55oZt4yIJF
	WHpoeCO0=
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr3500484f8f.48.1797941236296;
        Tue, 22 Dec 2026 04:07:16 -0800 (PST)
Received: from mantas-hp.netbird.selfhosted ([78.57.10.112])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm2613617f8f.55.2026.12.22.04.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:07:15 -0800 (PST)
From: =?UTF-8?q?Mantas=20Misi=C5=ABnas?= <mantas.misiunas1212@gmail.com>
To: basavaraj.natikar@amd.com
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	linux-input@vger.kernel.org,
	mantas.misiunas1212@gmail.com
Subject: [PATCH 1/2] HID: amd_sfh: Limit sensors on HP ENVY x360 13-ay0xxx
Date: Tue, 22 Dec 2026 14:07:11 +0200
Message-ID: <20261222120712.39442-2-mantas.misiunas1212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222120712.39442-1-mantas.misiunas1212@gmail.com>
References: <20261222120712.39442-1-mantas.misiunas1212@gmail.com>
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

The sensor hub (1022:15e4) of the HP ENVY x360 Convertible 13-ay0xxx
advertises an accelerometer, gyroscope, magnetometer and the operating
mode sensor. With all of them started in the default order, the
accelerometer writes at most one sample to its DMA buffer and then stops,
and the other buffers are never written. Userspace sees a constant value.

Prefilling the DMA buffers with a known pattern and trying different
sensor sets, started in the order listed, gave:

  accel, gyro, magn, op    one accel sample, then nothing
  accel                    nothing
  accel, magn, op          nothing
  accel, op                accel and op keep updating
  op, accel                accel and op keep updating
  op, magn, gyro, accel    all but magn keep updating

The magnetometer never delivered data in any of these runs.

Override the sensor mask to start the accelerometer and the operating mode
sensor, which is what screen rotation and tablet mode detection need.

This has no visible effect on its own, as the sensors on this machine are
not enabled at all while the interrupt disable bit is set. That is handled
separately.

The problem was diagnosed and the change written with the help of an AI
coding assistant (Claude Code, Claude Opus 5.6), and tested on the
affected hardware by the submitter.

Signed-off-by: Mantas Misiūnas <mantas.misiunas1212@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index 875f4149b..f49d2a69c 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -205,6 +205,12 @@ static const struct dmi_system_id dmi_sensor_mask_overrides[] = {
 		},
 		.driver_data = (void *)(ACEL_EN | MAGNO_EN),
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP ENVY x360 Convertible 13-ay0xxx"),
+		},
+		.driver_data = (void *)(ACEL_EN | OP_EN),
+	},
 	{ }
 };
 

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.55.0

