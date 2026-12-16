Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431889;
	b=fA9JGFC7uZfGIG6IQk/TL9OZ8lU3dRQFDGcv6+7Z4UHB7DaPuuxBktKqM++2fFN8IPaj
	 bIt+vIjlU2js/786mmADZ732asSMIQAy6qshBD5zQDBm6gGTNEdrUykRsppDONOa9Uxll
	 5PRTOIs8mIInEo3TV5QeVze0ybt4+YqCidy4jVE9Y7TNU2dG01hbNM1jzdQaJG+tpQUup
	 uv/kYO1Pc3wO4z9hTq+s/7hPIX7gGL60PL1Up9zX5zDbjOlJT2H6NNENRgtzK0KgVV4m3
	 YRHUwHofcgX9qCtQz6JZHIRjMc6KB81P6ckKtzK3cGTQ+0zMYgMbQIoBoxMK7XYER5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
	b=Qymj0N30BbFiAYaakKkikKOdi62vsDSYnOIyil/etFgP8UymlGVrtx/x8aQv6B6mFcrE
	 J67H5FWL8610dHkWlIfCw864eoNRiX8KsLMDnikHc5qv5YRuFk3+m/y+K7Sm53HWpC8gj
	 TTftcVP1w6hoDCgXBWj0VsCBCgS2rwxb5gTwW+7ZQzn06PsU+9iONgJwKdRbAz5MESxVB
	 tKOv1xp6gSQDvqhGDmwaGD9EJ4ZGNP2sMsyVbDNcV3/MuzBQsMFALvS2x916hGBS4xCEp
	 R57MgGQuRUQAGJRiRzF6G2AFtAGUfjHaa1cCecAAj15WsTHQZAWs/dd9gOvWfyMz7LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1U0NQtx;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B96606A321
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 14:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B96606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1U0NQtx
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so17319555e9.3
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 06:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431887; x=1798036687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
        b=y1U0NQtxxrxFCENxDbr/APNEC9cFCwTnZtoytqn+wPPmo7b6pGnJOS/Jcztf0oCTs6
         Vs+BxkrpjAoRQZjuZ6mJk9F7Of+sJjSr+vPYmsLb/eSANJDimSmRgQ0rKRFP5tOICC+f
         K8SLU0ZLDRFaSNYo9MHwEFFknBUsugT8QvJKMv24ykxm+Qi5OmFwkMN9b4JpgPvmHt6E
         8ynt/Ddeelxl2AAiYtMM1EcVob4K7quN6S5NsDoj353vcKPJjHkdBWd2CudT2JJOHeId
         5O5hfp2bpC1Z2oBgbSAO/SbZhO8T4VCGIrCe1QcqCh89OcSdpiqdfiwmV3PLOggI6Smh
         KyJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431887; x=1798036687;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
        b=cR0mZGIwZ04UJJVlN9MPPs2rckTmrUhxI/28V6f/+avM84/MBbdBok0D5oh8Y7WRP7
         jZPW4mSNL8AAJSnSI00pbV6vVdrCgDO+o3/GsKoK4P8q6BhTpp2dJuyTAnExod48Qffh
         1VaF/RsyULPiiuxsOnBsd7dyX1nmtjcLh/NHAfx3JIWt61dCQEsAeen3CesdPgL6ej51
         UrbkjCgOMZyMQ28UZQkvBS/aQpDjR7ORHfdJDLNLiKaBbi9c00z4KsVN2G+ywtELJU4t
         QtVVlBUgQzRV57i+bgvjCyhUY+3Jz1vz4xgeV3c7p3FLecdWNAyGZkrztzMDnAOT5s9r
         K7Ww==
X-Gm-Message-State: AB4q+uGxj1sV4+ZxZL95DURi8G0xX0Q5RrjZncC5zz1kbxNOaHg3aZKL
	Z7QKGf3deluyaOJugwaNd9wOS2gXEdp0y7dlPrYNkmox5o/+2HrsGl6z
X-Gm-Gg: AZFdTZe515QeLjs6guyHBrsh5GS/T5v9PONUMT7X79Cgs2G/R3r5+orR2VVFdEFO9iu
	RyOFUgm3pTD07TgyRDlm16WNZvcp9xNZkJeTtCr+aQDxK9Cv3oFHCnv1hCKMPLxn+ifCBbwKjO7
	6hJvCesU+wplBYZnikurnLs9HTNm2V+fmQMTDrTbZQli+OhX8yRBKGon6Ehb37VDCioqO1kLzH1
	J1V2ovkMxcXRbVz+1vx51yi8Smh9AnTEUcTx7iFls0ENw7FYIdmzzdOqlQxlMC+vL6kA+omGqxT
	fSoPhPdZfBGeNakkJtLzn/5FhzlHwE9DX8gYeyXbnhMb3YXcwzbbd12uGNIBfPy2DoEMFw70Rxl
	YQc1Flza9Cm/0ZlTTBm7PEJiQROWn6j0GCrncKADkm5Lm20dnjwaxgQst+ObZRR32qCA6Kr8Wgs
	EvnmBkzQQE2U2qJA7JuwPUgMWM3BaknL0fFYNTxFWX5In0f+xv9nPhO9fjj78RgfHT0ofuG6aB5
	8OwWPetBlD5sXYvDxz3pERvgcr9kG6QeZsvaSPF1HAUtr4Yz01vg5a4XAX64LD/C/unhQwP1/QW
	5PGQLfD3YlOQiQHXDkIrTMkKpYGNuE2OKDMvrW3RwQSnsxfnExckjWfVDLwcYEH9QXZLWb5DUHN
	vgj/YeAfVJWD0Od9fwCByfm9Ln4xxsyFp7k3eNz6VxtcK3bCMkRHdi4V9a+GX9I2gLwF5C/2rgP
	tcyULm1BDTAgY97ZSNKcG9wNmF69bSEfDlo0qt8Q7aim6mwsexoj7aMx6D3Tk6tND9k1Mvn/dgw
	bzeUqegzbSwWFlIUu9zO374n9tDPZ9vOy3pVxshOWvT8khEBe5FEjJ71w==
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr50954275e9.19.1797431886596;
        Wed, 16 Dec 2026 06:38:06 -0800 (PST)
Received: from DESKTOP-1L2A25I ([185.222.127.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm46108305e9.4.2026.12.16.06.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:38:06 -0800 (PST)
From: Ammar Muhammed <ammarnegm2023@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com,
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com,
	Ammar Muhammed <ammarnegm2023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: atkbd - disable event_work before unregistering input device
Date: Wed, 16 Dec 2026 18:37:59 +0400
Message-ID: <20261216143800.461-1-ammarnegm2023@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

In atkbd_disconnect(), atkbd_disable() clears atkbd->enabled without
synchronizing with an already running atkbd_event_work(). If
atkbd_event_work() has already passed the !atkbd->enabled check and is
executing atkbd_set_leds() or atkbd_set_repeat_rate(),
atkbd_disconnect() proceeds to call input_unregister_device(atkbd->dev)
and frees the input_dev before cancel_delayed_work_sync() waits for
event_work to complete. This results in a slab-use-after-free in
atkbd_event_work():

  CPU 0 (atkbd_event_work)       CPU 1 (atkbd_disconnect)
  ------------------------       ------------------------
  guard(mutex)(&atkbd->mutex)
  if (!atkbd->enabled) -> false
                                 atkbd_disable(atkbd)
                                 input_unregister_device(atkbd->dev)
                                   -> frees atkbd->dev
  atkbd_set_repeat_rate(atkbd)
    -> reads dev->rep[] (UAF!)
                                 cancel_delayed_work_sync(&event_work)

Simply moving cancel_delayed_work_sync() before
input_unregister_device() would reintroduce the race fixed by commit
0ef7a26af127 ("Input: atkbd - fix canceling event_work in disconnect"),
because input events arriving during input_unregister_device() can
re-schedule event_work.

Use disable_delayed_work_sync() before atkbd_disable() and
input_unregister_device() instead. This drains any in-flight
atkbd_event_work() while atkbd->dev is still valid and permanently
prevents atkbd_event() or event_work itself from re-queueing the work
during teardown.

Reported-by: syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f8a0f50ead274d8516d3
Reported-by: syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1e2ef9bcb29af666b2e6
Fixes: 0ef7a26af127 ("Input: atkbd - fix canceling event_work in disconnect")
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Ammar Muhammed <ammarnegm2023@gmail.com>
---
Testing:
- Reproduced on dtor/input next (commit 4d9765c05 / Linux 7.4.0-rc2+) in
  2-vCPU QEMU with KASAN + lockdep enabled using the syzbot C reproducer
  for extid=1e2ef9bcb29af666b2e6 (triggers slab-use-after-free in
  atkbd_set_repeat_rate on iteration 1).
- Built drivers/input/keyboard/atkbd.o with W=1 (0 warnings, 0 errors).
- Re-ran the reproducer for 10 consecutive iterations in QEMU with
  kasan_multi_shot=1 and PROVE_LOCKING enabled: no KASAN reports or
  lockdep warnings observed.

 drivers/input/keyboard/atkbd.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
index 019cfa8553f9..4a6a84a39b53 100644
--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -958,18 +958,17 @@ static void atkbd_disconnect(struct serio *serio)
 {
 	struct atkbd *atkbd = atkbd_from_serio(serio);
 
+	/*
+	 * Make sure we don't have a command in flight and prevent
+	 * event work from being re-scheduled while unregistering
+	 * the input device.
+	 */
+	disable_delayed_work_sync(&atkbd->event_work);
+
 	atkbd_disable(atkbd);
 
 	input_unregister_device(atkbd->dev);
 
-	/*
-	 * Make sure we don't have a command in flight.
-	 * Note that since atkbd->enabled is false event work will keep
-	 * rescheduling itself until it gets canceled and will not try
-	 * accessing freed input device or serio port.
-	 */
-	cancel_delayed_work_sync(&atkbd->event_work);
-
 	serio_close(serio);
 	serio_set_drvdata(serio, NULL);
 	kfree(atkbd);
-- 
2.54.1
