Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820407;
	b=HdXR8VrLjkWlUfYD8r+NH0oJjW0gCl/iPZ5eur8hLbRQjN0RcNQLVCsXnnJiLHNAAse8
	 Uzo1axiQO2nvPf0FuTcuEX2eY0dXKdU7op2Qw2yJEuO9dggGc5293viiIumZfzM6KDbN7
	 fZi8hLjbPhHVq2auzP0Qv3Qg/HyN+cu+Ze/jlCYAiMGOHQAjPzp60JwKgyuXpL53yXOV0
	 RqBzX9ct51vcImgLMgnKpdZIR+dlQPtfy45Y6noD+b8ggQ4yMYMRWkndCQFdDMoiEVix/
	 lNiLdaK3N+Br2DMlBBz424r/QZOj4/yUWZWUHkqKKROwYBufjCLjwXDvnVF5aP68OBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
	b=bEU0T+FqGrhE7l+y6ulffg3SlKoTuUdRtpq3IJfMj9lh35mL5UGTLye47gKarkc7OCrF
	 z+ZJCrc2tIDTfCvYXlNMxv7WmDMzzvAxNwTvGPxGwf7GPw6VRLLjrhs1cRwJ4Y6WUIJXZ
	 4Ty6bum0NwYMpINJqN2fonpXA2xCzWNiqvTP8scOpgqxLtD9Yat3mvWyrwmMEOn/RleKr
	 wqjzdZcwj42tJzVdjDA3X50vyjuQhyv1WImN264iJB5wnRVUW4gxKCChLZtq2Wdelf0FG
	 GjUzxzNvYAF5X/fvd/wN7XL2Nln1Td+bVLsqPH+hw0my1Z2+FYg9Lq4nc++oMP7373A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POL+BoYS;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5E6606A685
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 16:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5E6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POL+BoYS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5421216f8f.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 08:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820405; x=1799425205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
        b=POL+BoYS13ubAM+V6GuDcOpSaqI3xuqgfjh1Kf0sK3/b2ZqfOqWauIP3D1sZzhDRWC
         wExJ/aXaym/laGoNJEmaARfPokx6u/9Nc5TTQTd/78T8ZLXlMPXzEHe7EsZOwEiChYjT
         HimCsqb6T38+iPeAdWu7k5CS181a+AMCoT9Ww7K73S6VZEbaJSDWZlhVhB9hm5tVFzy6
         v48YAAsoZDSYGzRgoZASXrlP561UhwLDU6K4ljDUzPo6BsspG31mXBHe/IHo9Z5Uczs8
         YgJpHlniBWvZtiu3NXlhwNEhKueUOAp4tX5ZY28as9hbvWjJXabh3PsjV+GOdu37bspn
         DcAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820405; x=1799425205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
        b=OjsusssAWrz7ngdjpx9jOScegY8AU0hq7voG3IDSSlovjPACkK/8dbTmadPZrsU5cB
         qqHmMyctcrbWCE8XDVcvP3J+LRqLPVwNxmKTZm7CLbbWNSoUijsdejWTw1mOo+an2OBj
         515klqMITXdbmH9RSwtTYWK3O9U7XLjeQ1oWxp02WNUWsUyF79L2sUzFm38r7a3wKiwT
         /QN4nKH/RrpxtaUyQ2jJPgz664ZhbwAwNrzdT9JH71mV+NhHrbNLdB54SntR85xGZQ5M
         51u9mud8m03zVim0SLbqQb+OrSXX4ScOeIywZCYCtWUcMHcxH2N2GwFLQZPc7FIVjlkQ
         H0pw==
X-Forwarded-Encrypted: i=1; AL+hErGzeKql7j8qzxYmcqbMUERdn4LhHeHITtWBx6TsrexxLZP/Nt9rDi3bMR/lyCPS6sgZsWIBTwClxr5s0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEle4PjzAGqFDv523hVV8GUCXju8y9Vdowj2qxgNE811djovaqc
	q2+MG9bLP0jUftGYb7gqgRoT30F7uPria4Il+1+IdpO6gioFxVQK6e8i
X-Gm-Gg: AZFdTZfqyTNh7Wdqh+ZhP3J8feArEi19i+p7uo4okYJN/XpVcZslWJGCstU2+6XfFg1
	JQZjwOqj9+8BMDVsAp2KXkMnehlzHT8HNqllRzFFhjQ1MTao4CF7CB537QtQe643kcME8L9hd1k
	XVs7kqh62TrisFRKIs+VLBPct2WTccA/r04OUoLzD+9T6q+9IrRz36O1IDo38aRcC89NBGX5uI9
	L7ztFW+PyiyZMss3D0FkVwjVTrm5C6+0VMsQ5JBNLQknSWljBQkvnqVj5GepHjarL6e6ID9edDL
	gxWA3wt6lMwp3ZOYAuTtuy8cauSEajgtUDY9wLMeMkLMUrz9jzUNYteTws8V5DevDNMDKxo4YwZ
	14z5E2p/IHAfUrhyFcpi2yNBMRJbKu/zjRPzlN2cdhdL5BQ7QqAEeaf562XLqJwiepTr/2+PkVN
	3OKnLK4yf22OwjyRY4q4GsDE+oj1nlOGrxJqsULcuPrPIJtSfjITUePQXKhf9+mjoz6oQxv/Yz9
	jAx7vBvLK53hU2LwOkKgLcnZ5q3pHXkYzKxhT+p91VL9UOHGDgSPCB10EE1YHw6DvhlBFWd0siW
	njd8TVdGxIVoB1Q8Ms4yAcTXr75gjwBEpBYWOGYFnajoBsBLfuHArmx0k8lzut1vnb9ym5mh4/+
	YhSgHonnrkQPWbHNsGreYLm/SEA8=
X-Received: by 2002:a05:6000:2510:b0:4f1:6e31:7f08 with SMTP id ffacd0b85a97d-4f16e3180b9mr20968942f8f.5.1798820405154;
        Fri, 01 Jan 2027 08:20:05 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm57809595f8f.39.2027.01.01.08.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:20:03 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v6 2/3] HID: logitech-hidpp: skip touch reports without an available MT slot
Date: Fri,  1 Jan 2027 17:19:55 +0100
Message-ID: <20270101161956.110928-3-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101161956.110928-1-dmitriy.geels@gmail.com>
References: <20270101161956.110928-1-dmitriy.geels@gmail.com>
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

If a new contact ID arrives while all slots are occupied, the slot
lookup returns -1. Selecting an invalid slot leaves the previous slot
selected, so further events could update an unrelated contact.

Skip this contact and let frame synchronization retire unused slots.

This is an AI-assisted patch.

Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech hid++ devices")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 545faf334bb3..d911f431b514 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2998,6 +2998,8 @@ static void wtp_touch_event(struct hidpp_device *hidpp,
 		return;
 
 	slot = input_mt_get_slot_by_key(hidpp->input, touch_report->finger_id);
+	if (slot < 0)
+		return;
 
 	input_mt_slot(hidpp->input, slot);
 	input_mt_report_slot_state(hidpp->input, MT_TOOL_FINGER,
-- 
2.98.0

