Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089508;
	b=u0vQPpNazcsqtxplisEZDd6Rn2QXKnB0RnYIqMOEyuIdyDbVJiOuPByTUo0keCOGEyD3
	 kkOwZix94KPUOWF//md+W9NZ6gw0ncSYJoCxNuEhSpLWlGjHHLD4Dix4TLNd+y3BWlrWf
	 pRWxzeIIwWvILIF4V05IiF8b3Rnh9e51+I27M6MVLUP2muMBJ0R9H3oBmuemccnMFfv8W
	 njFV5vQZ+LVFbzwYXrBII/XUpDawlOR2go2VyhQSd+z8nR+aZ+IR7E4O6Fq5529TAkLH8
	 uKRz4GhRquPIIuAMeKPOJX+W7rq3Oo6KPWDECwrMB9E/oukMopWZssxdQ56IAeIPawA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VwB1DWO840IXz4iPfstW6femXUYlYvynfeU9KfvWwec=;
	b=sI7wK+QKSxOd/do4tFuFOq8kjmyj4CzhSQzRomxLorwx+TQSjdj3TzouWokTtbl/Z2UB
	 olbKn77JTHS6AyRchHg7zUo4Ue4582W2rqjzUDM/YxjglEPHuzITqVMD5nIVH5G3M0ZOU
	 U9EuO2/arph1COR3cyEgiKTcx6HTVS4Ow59co/spCMJ+aihz1Ie4hXsGYjoyCRDRV8hGU
	 t/+vWeLOq0TZNvIhB5NzCpD+eqcMHniT447691Xl9brvHfDilcr8KRhglLcySzs/kuToz
	 7n292Nkzeb05ZMC4EJNIQVZZNhb63agI133pkOIRMlSSUKbYFA2ZYQhiBcdO0nACymA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYxlag71;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F180606A68D
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 05:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F180606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYxlag71
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1810795c88.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 21:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798089507; x=1798694307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VwB1DWO840IXz4iPfstW6femXUYlYvynfeU9KfvWwec=;
        b=zYxlag71FCIXygVpfS6jnYg5YSh2E6DXLc3QstTUpEkrC1dABy01Uo6+JFzKuu5XQc
         /uXYJAuy5S5pohd8a6fWxBDcnqgIHwH5r02sK1be+z9ruUGBh34FT7hv//FqPDK3X0Za
         8a/GjUQVyWy8pkSYqZSYrjIueAxYz4WTBKnNjSIiEb4QxX7w+pRVterqFArbgAMHF7of
         1gXmZYH68NyIp33eNz6s8IfE7tYqZjJncaMqxwZp/ts8klitf4y6c2oTNS0M9y6cBkYq
         l34VbWVmGtcnt0U37UorZCq/RJju7O0IBGSCn57lC+0Z7rH7MtTzRu2TTCyjUTfcnu1B
         xZ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089507; x=1798694307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VwB1DWO840IXz4iPfstW6femXUYlYvynfeU9KfvWwec=;
        b=PTLQmn8faZVCYd/nNf9RPT+aO1wtU23ZaqxL4gQYwepAW1l0aFhDScYy5ShKAOV783
         zKS3BHdjEaZfHmqMQ2dwZL4xFw4y5tHwYJTWMTqMlJkaXtqdy0wtDb+hd8+7I11iw5VP
         W4xQAVXq7r+lXHqJXcQ4YVb2OfRNwvoQu6WWUZ502IeNZ/Gmff+/P+lH/gElQ/IHvAZ1
         8yHd11X2tTQd2Y3Ola28ewS6rGiJ2o5nuOJE8BFy7LrzUd6yltLmw+23VwjcYOfL7Etf
         VQGgA0BQhb99AjviKhe49VyDAVi988udUYlSDBxCx0vavK8kYnILojxZooYpkgGd4gZN
         B61w==
X-Gm-Message-State: AB4q+uFqASO9XFsfX879gTUyozyt9eFWz2VoUVFBH5aqU9W+7NG7zNVR
	76KgXZS+KqAGscST769sUTWFZXnCzxCDHa+CMhFASQgeuBRyRsvotfjflnMP0g==
X-Gm-Gg: AZFdTZdBrivXXJFGUMDUB9NNXMNLT+U8aYt+CN0cGys0s23y9oAvAPI4Hog8jTt5wGk
	JvlFop5ba2tZNiizPFIMkNWS/kiM/bNShO/cY1IQQ9bnHL8ucAKJI9DaL4Y2C0SUROLsK5Ch0Xv
	UbtqvH7z7tWbe3GiOC+qfR/BeqFoJH6vj4anqKD7swcfv+WcDTN8Ed8GiMv2QQy3OrXebEUCPbs
	YOFrmpuaCyD52Ti+1XMohSTeJystvdr1bxMmP28M0QHAxAmT4S0FPlIbK1Jag2INK70V2v7bmKS
	Jn8DeRMrxgoat6DTY/kmwUwH+Sp476iQn4nioz8bkkHiTH3BGUhYcYB7fxwM0pvB+zVuwyhxOyZ
	e8EcBu7hrnVnHU/5M55ZjZLKfHhbjQUhv8WdrgmN48YjncFDDcLB6IKlJtBcFgPDOGnkQdDL9bn
	EFjfj0L0d/txVjHrIl8LETYjW65lTODp+H3+Fh8Qx6vO+RCsSxNYU3fCGahabOeIsSko4qTvxbg
	RpdUMv7wD/SJ33BBJy82y0VnZRnxYx2WYhVFaYhk1DhUBGJeyh16t+Do7XNlP+CW1awXTiKmCyz
	qBUHjaSIPtaOeLl6R2Sv6TJ5ChYB1GOuOzefAr4zSXHbNimQXcfMyLl3DtcERNmROJxZud0aXcm
	LBpQ82u3bh4ZwMUAOa02TYLX3M86f9SPziKTCyA==
X-Received: by 2002:a05:701a:cb8d:10b0:1c4:2ae0:8ee8 with SMTP id a92af1059eb24-1c9b94df814mr7171638c88.26.1798089507368;
        Wed, 23 Dec 2026 21:18:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54417223c88.11.2026.12.23.21.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:18:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Vicki Pfau <vi@endrift.com>,
	Denis Benato <denis.benato@linux.dev>,
	Roderick Colenbrander <thunderbird2k@gmail.com>,
	Sanjay Govind <sanjay.govind9@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	David Heidelberg <david@ixit.cz>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Linus Walleij <linusw@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] Input: ff-memless - preserve FF_EFFECT_PLAYING invariant across updates
Date: Wed, 23 Dec 2026 21:18:19 -0800
Message-ID: <20261224051820.3549373-3-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
References: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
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

FF_EFFECT_PLAYING tracks whether hardware is currently outputting force
for an effect slot, and stopping an effect relies on it to decide
whether a zero-magnitude update is needed. Clearing FF_EFFECT_PLAYING
prematurely on effect upload or gain changes breaks that invariant: if a
playing effect is updated or restarted with a delay,
ml_get_combo_effect() skips it while state->play_at is in the future,
leaving the actuator running during the delay and causing a later stop
to skip the zero-force command. Similarly, restarting an effect without
clearing a pending FF_EFFECT_ABORTING bit can let the stale abort cancel
the new playback.

Keep FF_EFFECT_PLAYING intact until ml_get_combo_effect() actually stops
or emits zero force for the slot, including when a playing effect moves
into a future delay window. Clear FF_EFFECT_ABORTING when starting
playback, and skip triggering a playback pass on gain changes when no
effect is started.

Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/ff-memless.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
index b772be6e5de2..afb7e745d884 100644
--- a/drivers/input/ff-memless.c
+++ b/drivers/input/ff-memless.c
@@ -29,9 +29,9 @@ MODULE_DESCRIPTION("Force feedback support for memoryless devices");
 /* Envelope update interval in ms */
 #define FF_ENVELOPE_INTERVAL	50
 
-#define FF_EFFECT_STARTED	0
-#define FF_EFFECT_PLAYING	1
-#define FF_EFFECT_ABORTING	2
+#define FF_EFFECT_STARTED	0	/* scheduled to play (may be delayed) */
+#define FF_EFFECT_PLAYING	1	/* hardware is playing the effect */
+#define FF_EFFECT_ABORTING	2	/* stopping, needs zero-force update */
 
 struct ml_effect_state {
 	struct ff_effect *effect;
@@ -342,7 +342,8 @@ static int ml_get_combo_effect(struct ml_device *ml,
 		if (!test_bit(FF_EFFECT_STARTED, &state->flags))
 			continue;
 
-		if (time_before(jiffies, state->play_at))
+		if (time_before(jiffies, state->play_at) &&
+		    !test_bit(FF_EFFECT_PLAYING, &state->flags))
 			continue;
 
 		/*
@@ -362,6 +363,8 @@ static int ml_get_combo_effect(struct ml_device *ml,
 		if (__test_and_clear_bit(FF_EFFECT_ABORTING, &state->flags)) {
 			__clear_bit(FF_EFFECT_PLAYING, &state->flags);
 			__clear_bit(FF_EFFECT_STARTED, &state->flags);
+		} else if (time_before(jiffies, state->play_at)) {
+			__clear_bit(FF_EFFECT_PLAYING, &state->flags);
 		} else if (effect->replay.length &&
 			   time_after_eq(jiffies, state->stop_at)) {
 
@@ -419,10 +422,12 @@ static void ml_ff_set_gain(struct input_dev *dev, u16 gain)
 
 	ml->gain = gain;
 
-	for (i = 0; i < FF_MEMLESS_EFFECTS; i++)
-		__clear_bit(FF_EFFECT_PLAYING, &ml->states[i].flags);
-
-	ml_play_effects(ml);
+	for (i = 0; i < FF_MEMLESS_EFFECTS; i++) {
+		if (test_bit(FF_EFFECT_STARTED, &ml->states[i].flags)) {
+			ml_play_effects(ml);
+			break;
+		}
+	}
 }
 
 /*
@@ -436,6 +441,7 @@ static int ml_ff_playback(struct input_dev *dev, int effect_id, int value)
 	if (value > 0) {
 		pr_debug("initiated play\n");
 
+		__clear_bit(FF_EFFECT_ABORTING, &state->flags);
 		__set_bit(FF_EFFECT_STARTED, &state->flags);
 		state->count = value;
 		state->play_at = jiffies +
@@ -468,7 +474,6 @@ static int ml_ff_upload(struct input_dev *dev,
 
 	if (test_bit(FF_EFFECT_STARTED, &state->flags)) {
 		*state->effect = *effect;
-		__clear_bit(FF_EFFECT_PLAYING, &state->flags);
 		state->play_at = jiffies +
 				 msecs_to_jiffies(effect->replay.delay);
 		state->stop_at = state->play_at +
-- 
2.98.0.rc2.307.g244b56dba8-goog

