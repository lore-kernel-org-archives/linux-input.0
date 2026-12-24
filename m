Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089508;
	b=4iQMtJ5F+2KnoffrH+M5nait4OyG95KKHTxxlgOX8Si36WuZ0A7NpMhOzsHYRHnoGH/I
	 VgETJd62y7aHl7K9xp1/xmm6OyIN85vOfbDrT++lwAfeLk7eLlrEkTi9W/4GkrekpMQjG
	 CO9Sn97FLOhpXVkFUhnDmADffKZ8mP2JtCbtMwaS7psC6ByYme7/Jt7HoHRylouNaG/lq
	 de0SRDuHD27cnJG8fyj3Etvh8rIiU7llo9CVIxhjzGJ6CNHHv5ty9c63TnEfWBk9ObK5n
	 X2OLoXm4RIz3oI6juPGD5BDr7XnxQXABWz9+rflXwRT2C/yJl6+CWQuUaPEDqiZ7fbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vUyvsaIwQjRVuhnWyLuhJRYT3rl64i8DRrAXNQmaSPM=;
	b=w1xi05XJdf3DvSv5/Eg9m2bTTXr05o8lDYQReSBqSUqw6fC1hOksXEeuVC+uydYPV0jb
	 zDx5uve4kBhg0jqxeQBsj5nMC78qf6xVnJqaxHgx2ELhrwLiojYdDlmTbEh1b/JGIZSAD
	 UTFyCdcMx+OMV9k1KKW4x42Ww/PhcaAYlGpbsUMsZpCXigtbC4lwe+joPxeHWArw/DTwX
	 oWdMkIVLokZKLDVrSg0B7BI7fnjXFqRNjZXTUXLPf9OBSQci6/LDdk8/AvsUjP8dOFr4C
	 YjvzCoScc+vDTh5cqxIp8vFBYsZRiRVL+nlLTXd0A+vJ8dJNUdGjdEB6kw8pRJDP7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSsVUkJa;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16271606A33B
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 05:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16271606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSsVUkJa
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4931243eec.0
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 21:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798089506; x=1798694306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUyvsaIwQjRVuhnWyLuhJRYT3rl64i8DRrAXNQmaSPM=;
        b=GSsVUkJaHq/TEPhqNtNa3MLDA6GczdaK9mKflcqAJoFIL7CmGjHl1RuMIjqXERrB9r
         w43u99kXkoKY5CalhUFcMhgsVQ6FGXS2JyU6/Q91V8xDYtaUVDVlgfW+knjNNVvSr65W
         hPF9kju7F8psu0ivcJGwJERHEETqRqYma8qUG7v9djAsuwMI1yY6AFjcN15p63pCVyvp
         qrrWOmdA0khLc901BFTJppIaw02otiik0p2lgGe/+nIYtjmVg2hPK9u7wiIlTOE9FucG
         JqHeYVTCMWdd9Mq4138lge7uzTVZzEhiQI4zpKoXNyq9na94UMMIi+/DX73v5n/+slil
         jD+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089506; x=1798694306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUyvsaIwQjRVuhnWyLuhJRYT3rl64i8DRrAXNQmaSPM=;
        b=CADpnVbvUUan9C/3DdP+XGzErPs0+Hus9b/TsSk8HHNno0wUN9FwJd1xzrSvFAxEEX
         tmI8jGYmhw6MB9tXo0D8Rjx+KyJT+LvghYHYSCor8cmEvvMhJ/2kk3948inj4tgnMu0R
         dMl324Ch4hru8EZvBMoQ/WKOFqRkgy+MHeHR2xsMxXfckTmKzuXPeeJyf5JE9VAqtHr/
         /OeYC8KLmNKJaGBHLWNQjAI9kAl4Xn/Ec+u7tYVeWekV/E8cPoID+qWDUXbN6IXwOPRc
         dCsEf0faLGN/VJ937vV8GF8a6KeAH/1P5JwPAU+i/1aqhKi7m2uid676FCbS5HmrDbj+
         Yomw==
X-Gm-Message-State: AB4q+uELMiuGJmYbneaCFOfeL2dMZXICmDWZELCwU47dlZGIFEiD0blU
	LF0A8UZANjUgirxtOZJj+OHFsTdGccGl7XGm2ik89Z8OnSJPHaEKR/Tznv5DIw==
X-Gm-Gg: AZFdTZdJ5/JEu7IT31OQMBUVAAvNpjJYxtvLKWPFHoJH09km4Nx2TaPy3V7GWT/c3NE
	rdwlW0yOYGmfqWUoLQmCiVXJvQcdyt118dVpXH0EmMLyUhRjzFIaoExuoli2U66XpqAp32p3RqL
	stFybQbL06+Bpq7Al6voo8eUASuv2GdO20njGFFDd/9f/yfaPr4S5BWPwN3WL+N8wpYJdxOnfjQ
	KjYSTCbQnR/vsA56Cvr1bDx5u2Qh8nafnJ/Spa1qF9cPt9x6x3WUaOaANL7HFuCnUWaWUMLKBp9
	yBEHdote/RoQsLaTs7Y8QePPd4RnU4pbvD8uxqfXfIwi4CSyDIUm1XLJgjFIuR8kZVtqf9zIZZ+
	AplmhMYY+95ssTNL0QwQ5iJRWIdXvCE8vY8hEiKdpjK5v2HjyEP9xAfLtDTJ0MG7B1o40RK9QT4
	bK54u7BgkRs/FnMDsqBHiilmppvo8tDvooaSoQSwhiN+2PnWwxtD81kJ/bSDzCQbLVBIIPGtAwq
	jllWrkQ7gz8kduD6SfuIGw+5IhZDnbK7dJ5pjLDetNhlvnjNr4AfJR3oi54rNX0ZYEMQsZjfxTb
	KgGbzU72pUUnVm4hJn3vGfzKHXnQ4GPQmJ9gY5vWiA7FFNVyTL5YVllt4O5od6RgTNTPOeQdqUr
	Gmf66fCVQ+TIAAJpdasE9vlgNe6RLVYq4oQXwWw==
X-Received: by 2002:a05:701a:cc92:10b0:1b7:7637:2543 with SMTP id a92af1059eb24-1c9b3738816mr6649327c88.4.1798089506168;
        Wed, 23 Dec 2026 21:18:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54417223c88.11.2026.12.23.21.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:18:25 -0800 (PST)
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
Subject: [PATCH 1/3] Input: ff-memless - fix live updates of started effects
Date: Wed, 23 Dec 2026 21:18:18 -0800
Message-ID: <20261224051820.3549373-2-dmitry.torokhov@gmail.com>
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

input_ff_upload() invokes ff->upload() before copying the new effect
into ff->effects[id]. Inside ml_ff_upload(), state->effect still holds
the old effect, so replay timing is recalculated from stale delay and
length values. Calling only ml_schedule_timer() also leaves hardware
running with the old parameters until a future timer tick, and dropping
dev->event_lock before input_ff_upload() updates ff->effects[id] lets a
racing timer or playback pass read stale data.

Copy the new effect into *state->effect under dev->event_lock, compute
the replay timestamps from the incoming effect, and call
ml_play_effects() so live updates to a started effect apply immediately.

Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/ff-memless.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
index 64d7e670abd9..b772be6e5de2 100644
--- a/drivers/input/ff-memless.c
+++ b/drivers/input/ff-memless.c
@@ -467,13 +467,14 @@ static int ml_ff_upload(struct input_dev *dev,
 	guard(spinlock_irq)(&dev->event_lock);
 
 	if (test_bit(FF_EFFECT_STARTED, &state->flags)) {
+		*state->effect = *effect;
 		__clear_bit(FF_EFFECT_PLAYING, &state->flags);
 		state->play_at = jiffies +
-				 msecs_to_jiffies(state->effect->replay.delay);
+				 msecs_to_jiffies(effect->replay.delay);
 		state->stop_at = state->play_at +
-				 msecs_to_jiffies(state->effect->replay.length);
+				 msecs_to_jiffies(effect->replay.length);
 		state->adj_at = state->play_at;
-		ml_schedule_timer(ml);
+		ml_play_effects(ml);
 	}
 
 	return 0;
-- 
2.98.0.rc2.307.g244b56dba8-goog

