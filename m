Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089510;
	b=O/pQA1OKTevfEJXz4eQwW5iBgRwxBgBrnZjcmNZbiF8UK0/UVSUo+LgCG9aV9lqgk2Tj
	 P5DsU8RWZ3cMcQ58Tvgnmwl9Ur2lb5i+uFavKumDmoaRmFohPjm1udnUv1qpJ9IgofKnH
	 RCJ+/5Ss/UFxpGn+LTyvXUgfM4Ls1Gsq34E50X3//ddNnU/d3qFm5oK4sKBqDY7ATPXFp
	 c6ItdsC4uZvs0fFBPLabBfUeomOGEPla9mJQB3pJFX/LAsCoeerTEc/HJY9X/rNRpzvH9
	 MIFKOzv+0JOXYARwlJrRD2REuubC6poRgkgaKbYfRlnKWPpN2xfR57zy/3uNOyoztcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qmWvwDL2mx+4HSEnDtr4ufbeKx36EBtG63ShhC5mrHo=;
	b=SG+hxR6SzmaxsHwRKPFgkbLwHl3WC5nMYzaS8OxOr/jeRZIlw1rARuv+kMz53lkJPG/2
	 1ljQTzFSkVUTf0SKF+xWXEdzcWMbKf5Xo1Yv/FsJ53Ch8EYDDS+mCBTarSp1Mpoy89pxZ
	 2iB0Df9Lsu1Y+d87TPysGDNLY6eUmXn/7My/te1Cbpx9pz8bt99c2npd+3EYx+VC5H9oD
	 lHHTec4/S/MVzL3/utZrj90BEKnchwO4Fy125wkcyIQ9LgW3aDvX0O+15Ii2luep5BJ3O
	 vQjufYW7uWrTY1mwDxl5A3yqbDglRi8mV0T29VQ01Lja3nIrBVXyoL1HIHt6VXW2qSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fluCROTB;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CFD606A69C
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 05:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CFD606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fluCROTB
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so3649821eec.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 21:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798089509; x=1798694309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmWvwDL2mx+4HSEnDtr4ufbeKx36EBtG63ShhC5mrHo=;
        b=fluCROTBPIjiD3UiUjw9wd2xZZmuqF74QJFwVw3ZqBF7SiyEK45jG5vruyPlB69fFx
         ORWzy3VYWOcb74KcElXLhvaxxP0O5gTZL2k/HLzqQNqMJrIJ7tUsnJ9u5x6reRzWRYve
         lrLbcxIoRI2/5UdPOH2Qd4Nd+f0Nvm3ExNzK8WcRzCitBo+EtcpyBYgYFMardRJyW2X4
         df9o231itdnjTDjHFqnSqBwH4lL963iJJ+LeHsTKfKHJfSLs7PMMXTPMQdtNIfkmC+WH
         WkKxU8xsgf1SIRiTGdvz2Qo0a2fF681v7SflPOY1HMxaqZyOoLuNstLjIYbx1xWZNK0p
         UFuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089509; x=1798694309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmWvwDL2mx+4HSEnDtr4ufbeKx36EBtG63ShhC5mrHo=;
        b=XyPkL6PO9c0vS61b1v97Tbuibn+LPnp/wEb9k1JEEHL1XTOkfzhWmiKvdz3kiaq7XG
         RBvUqb4FJmyaX8xgCDtCzUbNQeJaGcpfgP/oUGq/vAjN7/amieiVWEAW5sb+DZrKly61
         LAN1ydh624XTdJQR25q0xHSlYLco9HL6FGgbuO7NvWBqBRU7pFI4FO73LkT2bpcnamHm
         +dlucuz9CW+2VWBlKmzwTv655mpKu2qhMrhTzSefd4gUhS0HZJgp2kdgClC1Sul51YdO
         CMG05OIllSNCBlIFvxav3WQh7D5vZbtqueddKdJ7o8M1hTIB0/uiGpynTJC3uravyUhM
         TBhg==
X-Gm-Message-State: AB4q+uGmO5OBV4PaIYq1AKVRf9LtEvXYdNtdV2h/+YXr/J4w8Uy/Ghpa
	f6RnYVaWkCqkutmPUZyrjYpb/lVgmPrrHhLQ4lO20yxDgKx9BERSZe8m2oxDig==
X-Gm-Gg: AZFdTZedVueI0+ar0HMjSGLTY6H3pKb1YMKjSJ9qLiNvBnSaYzZclHEJRMJmFLbkzNR
	eodcKZPWdMNVACuMHXvy0/JjpIcPW1/cIgpNXVJEjeSfX2OpNpMu6l/IIMi6WJw/OFIJvf6RtHg
	G44zRmEdw9J40lHYm061qY31m+SDYiSc6sMKlg0f4ZNKPanYlV67UUBclKghfT33rmp49DiDNuQ
	AZqORwCsTiPO3idvi83nHXHRqvhJvhkWmSNZceGz9FzmmEA9oFHxBsc+q0w44AwZ03R+iHeRiiP
	eqO0ab++cAJMXOmfX0QYp7TcBsQ0kvYIm68ELgmSoJb65R1zroOrLgO5RvBuOi6abGfta/1VOoo
	jgW+pE8NRSaPKw5lS3tYI/eyTxz9NYGljqmy1l7YSmqxNhISeQAZv7FQfgY9FdPaVwSZS8k/Ti6
	DvsftEYh9lfGt0zCxwfky3l8cw6HntrL8LZDbQes8F0W+JY1aM7oTN5vb+p+PHgwHExX9JTKBv2
	hUZAUIExFKyyw+LRhKnjxaHQBr6woG6h2tPmNxi7xN05NS8NANJ95FOjz6rLDeZQb3IHaxNH+eE
	JPNeYMlFV2pcBs6/EgFftQdLItE5O8fgMEOcK7RBhvh0Q7+Xwa/XiAyo36v4Q3xvEzk5fqolqea
	EMyNkbutW7tHcJlS1L965e4AmGIMSYXNwW71cdiM=
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr10766232eec.28.1798089508738;
        Wed, 23 Dec 2026 21:18:28 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54417223c88.11.2026.12.23.21.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:18:28 -0800 (PST)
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
Subject: [PATCH 3/3] Input: ff-memless - fix infinite and overdue effect timer scheduling
Date: Wed, 23 Dec 2026 21:18:20 -0800
Message-ID: <20261224051820.3549373-4-dmitry.torokhov@gmail.com>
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

calculate_next_time() returns state->play_at as a fallback for
infinite-duration effects once any attack envelope finishes. When
ml_schedule_timer() runs on the same jiffy that playback starts,
time_before_eq(now, next_at) returns true and arms the timer for now,
firing a jiffy later and sending a duplicate playback call to hardware.

When a finite-duration or envelope effect has a next transition
timestamp that already passed before ml_schedule_timer() runs,
time_before_eq(now, next_at) ignores it and skips arming the timer,
which can leave the actuator running indefinitely.

Replace calculate_next_time() with ml_get_next_event_time() so effects
with no remaining transitions are skipped explicitly, and clamp overdue
timestamps to now in ml_schedule_timer().

Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/ff-memless.c | 51 ++++++++++++++++++++++++--------------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
index afb7e745d884..ebea2719f1f7 100644
--- a/drivers/input/ff-memless.c
+++ b/drivers/input/ff-memless.c
@@ -70,19 +70,30 @@ static const struct ff_envelope *get_envelope(const struct ff_effect *effect)
 }
 
 /*
- * Check for the next time envelope requires an update on memoryless devices
+ * Determine whether a started effect has a future transition and calculate
+ * its next event timestamp.
  */
-static unsigned long calculate_next_time(struct ml_effect_state *state)
+static bool ml_get_next_event_time(const struct ml_effect_state *state,
+				   unsigned long *next_at)
 {
-	const struct ff_envelope *envelope = get_envelope(state->effect);
+	const struct ff_envelope *envelope;
 	unsigned long attack_stop, fade_start, next_fade;
 
+	if (!test_bit(FF_EFFECT_PLAYING, &state->flags)) {
+		*next_at = state->play_at;
+		return true;
+	}
+
+	envelope = get_envelope(state->effect);
+
 	if (envelope->attack_length) {
 		attack_stop = state->play_at +
 			msecs_to_jiffies(envelope->attack_length);
-		if (time_before(state->adj_at, attack_stop))
-			return state->adj_at +
+		if (time_before(state->adj_at, attack_stop)) {
+			*next_at = state->adj_at +
 					msecs_to_jiffies(FF_ENVELOPE_INTERVAL);
+			return true;
+		}
 	}
 
 	if (state->effect->replay.length) {
@@ -91,20 +102,25 @@ static unsigned long calculate_next_time(struct ml_effect_state *state)
 			fade_start = state->stop_at -
 					msecs_to_jiffies(envelope->fade_length);
 
-			if (time_before(state->adj_at, fade_start))
-				return fade_start;
+			if (time_before(state->adj_at, fade_start)) {
+				*next_at = fade_start;
+				return true;
+			}
 
 			/* already fading, advance to next checkpoint */
 			next_fade = state->adj_at +
 					msecs_to_jiffies(FF_ENVELOPE_INTERVAL);
-			if (time_before(next_fade, state->stop_at))
-				return next_fade;
+			if (time_before(next_fade, state->stop_at)) {
+				*next_at = next_fade;
+				return true;
+			}
 		}
 
-		return state->stop_at;
+		*next_at = state->stop_at;
+		return true;
 	}
 
-	return state->play_at;
+	return false;
 }
 
 static void ml_schedule_timer(struct ml_device *ml)
@@ -119,19 +135,18 @@ static void ml_schedule_timer(struct ml_device *ml)
 	pr_debug("calculating next timer\n");
 
 	for (i = 0; i < FF_MEMLESS_EFFECTS; i++) {
-
 		state = &ml->states[i];
 
 		if (!test_bit(FF_EFFECT_STARTED, &state->flags))
 			continue;
 
-		if (test_bit(FF_EFFECT_PLAYING, &state->flags))
-			next_at = calculate_next_time(state);
-		else
-			next_at = state->play_at;
+		if (!ml_get_next_event_time(state, &next_at))
+			continue;
+
+		if (time_before(next_at, now))
+			next_at = now;
 
-		if (time_before_eq(now, next_at) &&
-		    (++events == 1 || time_before(next_at, earliest)))
+		if (++events == 1 || time_before(next_at, earliest))
 			earliest = next_at;
 	}
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

