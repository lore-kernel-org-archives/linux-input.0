Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814035;
	b=qZl8sU5n/ePFzmRIY1BFY2CwZwHhMwXucM/ASK3YU/c+1tyNnYiJhU1X9Uz2PYWeIw8X
	 rTef3nXQfgpQ1sGqJkyQ5rW3SgwaxBCIz2c6xNUS3M0UeHOo2pWQx4lgdyzoG0NGp9e/E
	 bArU0oDQcOKJ+qNNs58mVPFGM1ralcCWg3uEs4xKRZBjFtLCn/Fb3FZkXVLWsgg5on/q0
	 9v9YFFI22ggbbK5YqByAj9mxaqXvX0FAuS/2oGpD6REuDPAyrRtGbV/3KdZPPT/idNFqJ
	 31GrWq6Ymid3lmGlrnOzWi+1L5eS8IqH3hIo9Wfr1grbsIX4qFn5/zQV3GmCEf+rEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814035;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Vvs4vwAfZZ7Igope74qLjzUF+f27FSS7eoz8lNea7po=;
	b=mXGGNSCzeD5qfebFJp+uaYSoeTTXs31v9wge+8KKH42lQjeCsVWl6Xr0jv/MsunO92RX
	 nazsUrBZL0KI8djfQKtZgxHT2re4DYmYYbb2pYJVgFwANMP90g8lIh+SWQio6rGqoJZ9A
	 Dyv31Lej03gEIEi5JhyyqS0g1TIR/t49GF4h3L9ZrBVIxwp3H17zi6Tl8qPNnU8QtC5q2
	 ZtQ/FWCNAmPXSTGRajWlxYWXlWVgQAYaxUTaAvPQEO5vdpv8MAKqY6nAaq9P/wl0iYcV4
	 4Unk2YSUpyG37kp/bfuB4jlk0b44Y3inymqU6+sMp9lkygY8Jv0DEBf/ZxB1sNCfqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b="fl/pbPzv";
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C8E606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C8E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=fl/pbPzv
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8D9481320410;
	Fri, 01 Jan 2027 15:33:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798814032; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=Vvs4vwAfZZ7Igope74qLjzUF+f27FSS7eoz8lNea7po=;
	b=fl/pbPzvpPLQ/2Cm2ebYK8eAYsgsbHZy3Lw9a9RhIrWKyGiT8rd7ASVU7DGcbnjdXnDgOs
	8mMr5WiwcGFz53ZrVKPlSUjvNtJhVXXrMJPB7wMnk6CfwbAbo+LfeYxkZOMQNt61Y1M8s2
	k1MrqZ6lhUzMtOnG0F3iX0Dw51g/4bSNNP0YobAZ+NAizMOyAMElYp5wpN0LC+yPdrNu5s
	gbtleX0deWanrhnz5x3CJkM6V0rOcwaS6BBESi28kCi4XEBsTCmd0a4zNmuVC/+IlHqXrO
	21lD3XnefQ54Krlff8iRLamwuxWChASltpIEBmcplUYsv6elR2jt7SC0TgVWCg==
From: Nikolas Koesling <nikolas@koesling.info>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	arthuriarleydev@gmail.com
Subject: [PATCH 1/2] HID: pulsar: always check status before reading power
Date: Fri,  1 Jan 2027 15:33:20 +0100
Message-ID: <20270101143321.11449-2-nikolas@koesling.info>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101143321.11449-1-nikolas@koesling.info>
References: <20270101143321.11449-1-nikolas@koesling.info>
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
X-Last-TLS-Session-Version: TLSv1.3

CMD_STATUS reports whether the mouse is reachable. Its result is cached
for 5 s, while the battery reading is cached for 60 s. The two caches
expire independently, so read_power() can send CMD_POWER based on a
cached status:

  t = 0 s:  status and power
  t = 58 s: status: the mouse is available
  t = 59 s: mouse enters standby
  t = 60 s: power has expired, status has not;
            CMD_POWER is sent without checking the status

CMD_POWER then times out. As neither the availability nor the time of
the last reading is updated, each further property read blocks for
another 100 ms and logs an error until the cached status expires.

Query the status whenever a power read is due. A mouse in standby is
then reported as unavailable. This costs at most one additional CMD_STATUS
per power read. A timeout is still possible if the mouse enters standby
between the two commands.

Fixes: e55cf379e822 ("HID: pulsar: add driver for Pulsar gaming mice")
Tested-by: Arthur Iarley Nascimento do Carmo <arthuriarleydev@gmail.com>
Signed-off-by: Nikolas Koesling <nikolas@koesling.info>
---
 drivers/hid/hid-pulsar.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index aaacc0550f9d..c3f5cb60fc16 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -292,11 +292,11 @@ static int read_power(struct pulsar_data *drvdata)
 
 	down_write(&drvdata->lock_bat);
 
-	need_status = battery->refresh ||
-	    (now - battery->last_status >= MAX_UNAVAIL_AGE_NS);
 	need_power = battery->available &&
 	    (battery->refresh ||
 	     now - battery->last_read >= MAX_BATTERY_AGE_NS);
+	need_status = battery->refresh || need_power ||
+	    (now - battery->last_status >= MAX_UNAVAIL_AGE_NS);
 
 	if (!need_status && !need_power)
 		goto unlock;
-- 
2.98.0

