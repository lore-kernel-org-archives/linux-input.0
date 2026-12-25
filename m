Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161733;
	b=junHXTxEdFE6GX5HWKhqOtCTxiNjXi75OSlpIYEw/TVeObMBIs3pXXYirZXRwYGWarz7
	 Zdfri4WlH4m+R4hAj34iLmL4hrzKD/qMegCmIJoevTRHKo7IbbiPnw4jcgJOHkZV6bqDy
	 GG9ZiUGI2KRKuEltjeNS5t5OIyKsz5tjPoEPFHeBaMTdAHxqj6SQ/dS/tx3ZcGrlt97Y6
	 3Wj9wktdS5KqCgw2ajVfnogYTGb1xpVgBmIceZd5J7kYEB2bcrdqDRRleQ3awaCwqacFR
	 1Tfdc2Q5h1UDXwV4mwD5rCr5w0+3UJvj22TjjuKWCZefjPEmPusg/55Kepi3m1GmITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sb3vJuNr5pDO4QeD6HypSCzn1sV0zuJ0VqpVs7SqzMg=;
	b=2NlvHbE0DBkLohact3UfEwwiT+py6AZHPnWuCo1DqvQuFM60eY1tScPyQCHCBYPsH4/+
	 pb+yp5pWg3OnhTx70sf6ay9PQKDbn5Ou93hoWxVoAZLS4mPR1TzFYK27vkAt1MdJXCKph
	 TACVmGNzVtpjD4xlUBjfcbPnnixmpB6dd/Q2poA8NLvZfp0LRRV8LK2O39XFT+5mZte6E
	 51NpsorMCOzyEiM3LEeN2XtEaIovbFnQbaYl9Kh4CLmfSiR5RQ8lQsHZTIOe1xauHAmTd
	 tziX9XV2qg7Td0+EZfgwsFpPVrfLJo7f1PixjKoHL0yaCA4NNzdTuGIWAFNYTHIM8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMdJJZU4;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D7A606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 01:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMdJJZU4
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1621690f8f.2
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 17:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161731; x=1798766531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sb3vJuNr5pDO4QeD6HypSCzn1sV0zuJ0VqpVs7SqzMg=;
        b=jMdJJZU4U1kl8eopLcu781IGj4NjMgQuOweD/o1QWJRA9gkt5C6Iczx1hCIyGaBgdz
         RGBG50pWseNHT1sWmn2owTf+bmzTTWpFy1BMHHrNQfVXAIg/M5/mW+Q/LdYyMkxfNrni
         jgZ7ph95IhHn/S6uTpG3U7JqaMScqiCulavzHIkxilUICjSwns3hFE6OWRTfN/rGi03d
         ced2ZgzI8XO2XxEnBva4yX9D24wcbc6PzE/iMFJKD6pqDCKshl55q/fpkfl0qXO1NxMH
         z1yUWSs/tkMioDUsHSz3ugsrpozpPATZd896g+YouiRoeVOaBt/pH6lXowIa5ZJLr1OT
         9MrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161731; x=1798766531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sb3vJuNr5pDO4QeD6HypSCzn1sV0zuJ0VqpVs7SqzMg=;
        b=crSouc53svG8QkGwjhuvILXlj6L8GbEIMpUYmp+/22X65Cek8APsvs5h7zoGozVb4u
         38dAaKDELswxbZllXpPgkF5go2e94VOtR4exFv1fz4yagrqS0NwDiTlP0fLdDg6+82Ge
         mQ+gj0VIuSCKGNdH80EKEdin4mdAKivODNN/z9DKCc9+zAL00eltD+qUFQQGXlKxTCtd
         cV5dYJnPBcYF+etNNJ5d3zv+OFUOUy9c42CI6HUY4Mo3HLidIO380bROCwt94xcmUJek
         3X95WlcJ9ZSXX6U0XI2tlFczPfkUJLXkf1iN2rpyoXqi8LvMA6UaDMHvoAYuCOmix7Bk
         IhcA==
X-Gm-Message-State: AB4q+uFcqtGpZP7buoKVchLAeINvSElej+0sOy8OSdIGVcoRbk6ZVCmx
	S8fwmA4zEaF7UQTcrf62FpWJuTYtDj4BPFRUl+d+eqSKr3bQrA6ZXtB+
X-Gm-Gg: AZFdTZcB3+Ar8RKz01YTugIDc/NODZb/6stgr97oDBIfxhK0LDmy3P5fTDg9HSdjavo
	8JISooUq+ZBEhZrSaWurgcxQe7AkZVkVtGCAAus+aIJocBZZKhAJxVKe4nbYit52N+yZPQsSx1d
	6fFY8/Iyqc/R6DMvpAf2wngI93KHAoz9oVcKf1WHHPMUwqqd/bT/NRSHiT+6kDhc7ZN9kbXY1Zw
	4SiGxcpbUx/P2pBZvvSQOFHYXSIs+We6GIFuNmyvjUZG8FeTXd64U4Hcqrd4IP4Tw4ue77D79Bx
	MDr8sAUwuDtlkGSBasJJy00PlMm+QofWSqCcAzhQNhPKXkHyBJUg2sZKa4mw4j0LaJ9U053GuAk
	hvE/bTeE7qqIYP3SqTUSHZs/nhmkPQJkF+ZH9eLeHP5fm64J0VcfwjGFNMLwr83s48sr7VhF5Lv
	2C7/9MdgyJ44nAqf5aFnagE/uTuGYtG6wkFg0RG0INAzmpUnOHomAQK2H5n+OEcEagEyXdHQ9zT
	hH1snOc3anlGanOsODWzec3Dhqn/JyrJm/K3KpBC8dE6lmmdYF0UkMLMzaVgqjHoHqEuF/BW9BR
	ENXNpb7Ay6QhlMbF2Se5nHSd28BAIsMiJeynen+ok6CupQweNS/0PRI5s+OWNU69dwlZY5U8IBy
	PW74i/FE=
X-Received: by 2002:a05:6000:1a85:b0:4f1:496d:795b with SMTP id ffacd0b85a97d-4f1496d7ab7mr9033811f8f.20.1798161730912;
        Thu, 24 Dec 2026 17:22:10 -0800 (PST)
Received: from LP-HAITHAM.home ([94.249.48.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm14859175f8f.39.2026.12.24.17.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:22:10 -0800 (PST)
From: Haitham H Titi <ihaith4m@gmail.com>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	ihaith4m@gmail.com
Subject: [PATCH 2/2] HID: hid-oxp: fix use-after-free of hdev after remove
Date: Fri, 25 Dec 2026 04:21:41 +0300
Message-ID: <7bd5e944157ea0558a1d195b5d27803bfc66f358.1798161695.git.ihaith4m@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798161695.git.ihaith4m@gmail.com>
References: <cover.1798161695.git.ihaith4m@gmail.com>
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

oxp_hid_remove() cancels oxp_rgb_queue, but the RGB LED is only
unregistered afterwards, when devres is released. Unregistering an LED
sets its brightness to 0, which calls oxp_rgb_brightness_set() and queues
oxp_rgb_queue again. The work then runs 50 ms later and uses drvdata.hdev,
which may already be freed:

  BUG: KASAN: slab-use-after-free in oxp_rgb_status_store+0x21/0xd0
  Workqueue: events_unbound oxp_rgb_queue_fn
  Call Trace:
   oxp_rgb_status_store+0x21/0xd0
   oxp_rgb_queue_fn+0x4e/0xd0
   process_scheduled_works+0x335/0x460
   worker_thread+0x1cd/0x280

Commit abd24922c2a9 ("HID: hid-oxp: use cancel_delayed_work_sync() in
remove") made remove wait for a running work, but does not prevent the
work from being queued again later.

Unregister the LED before cancelling the work. The final request to turn
the LED off may be cancelled before it runs, so the LED can keep its last
state.

The problem was found, and the fix written, with the help of Claude Code.

Fixes: 84910c459d65 ("HID: hid-oxp: Add OneXPlayer configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Haitham H Titi <ihaith4m@gmail.com>
---
 drivers/hid/hid-oxp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-oxp.c b/drivers/hid/hid-oxp.c
index 79dc5f6..3f48293 100644
--- a/drivers/hid/hid-oxp.c
+++ b/drivers/hid/hid-oxp.c
@@ -1553,8 +1553,14 @@ static int oxp_hid_probe(struct hid_device *hdev,
 static void oxp_cfg_remove(struct hid_device *hdev, u16 up)
 {
 	/* Gen 2 devices with a hybrid MCU do not set up RGB */
-	if (up != GEN2_USAGE_PAGE || !oxp_hybrid_mcu_device())
+	if (up != GEN2_USAGE_PAGE || !oxp_hybrid_mcu_device()) {
+		/*
+		 * Unregistering the LED turns it off, which queues oxp_rgb_queue.
+		 * Do it before cancelling so the work cannot outlive hdev.
+		 */
+		devm_led_classdev_multicolor_unregister(&hdev->dev, &oxp_cdev_rgb);
 		cancel_delayed_work_sync(&drvdata.oxp_rgb_queue);
+	}
 
 	/* The remaining works are only initialized for gen 2 */
 	if (up != GEN2_USAGE_PAGE)
-- 
2.47.3

