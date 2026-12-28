Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499987;
	b=IO5tw5+CWkfHkzehGLdXuzhS4VKn2WndZOX8O37YS+30V27+yDjf+xp1hg0ZxT8nJMyg
	 NYrD6gBQvKTv3di8hSWQ6pgQiNeYxo9N2gzhyr+/jgk09la0Vi1ImGG5+72+te+Jpwper
	 12OzQa+lJu1mRggKrXg8YpqlEb9LGAQTSAoAzd0h8Gqvn67HIElbawWJVfrhhnn+lflNp
	 eJJQ65qqzJKRRoxE9igiScfhHjvZxT+j0lZU4KWO3WGVGdKdZawa3UGkSi+KjHztYowFK
	 51A5I5i8D3LXYvnDaMJ7+wSes3+ZD4KxSg27XHJDPJwwnHiYUsz7Ue3sQFTpk2vSbjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499987;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=Iw9usvZUDzdhRstM7MI5OQx/iHM+c/EXmxfCDr9ueMI=;
	b=KtbfL8FvI1A3C5e6zHtPMM4Lp5qQ5SNLuVmRaFVy/LbhgqJadA6CjIXyDSZMHM9LiBMn
	 E4/yw60bRhZLnyE2gTA4sKiTkrK0ov5Cz5jXohBuOTiIXE4AhWCNDrxP1NpNf+bLgHsvr
	 d+ipKYDTQJy2o/EtL72qidqKcGigVlX39px3qL/QDS4HkLaQKZ1f+vBsA7HlZwBAqOUar
	 fxYkKMB0t46YlepM16XAoTCeWnDqB9hT+sozycCKVuyUbMz0q4yzdnt1BpJFHsYFvtUfN
	 YifcZ6wlrZ3l4tJ4RPqmT8xq2u8VglXW5t58WN3RDeSrhWYGYkH6oVWRKx8r5LwfSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b="T/oTzCzR";
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591C9606A330
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 23:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591C9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=T/oTzCzR
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7C5131320F7A;
	Tue, 29 Dec 2026 00:19:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798499983;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Iw9usvZUDzdhRstM7MI5OQx/iHM+c/EXmxfCDr9ueMI=;
	b=T/oTzCzRkUFY3AgU7khV8nkUOguH/cbrToGf+BsjsfzNLdBoXIruR6AkiOihdMFP0LI9xu
	vjDkpygoacqLg7gYJkdAnMxWm0GkQge5MAk0wZemIax8j5S5LZqXh9nrlrZiCPPlCbe+AS
	Ps7nPTLSik20laQz9MOh9Rh9aNwzAiqTQze924yr2VQmmf8uxAIY4bjnJvgXIEh3+/VsZ3
	AQsOowOd6c2kxDhgQC6wK0bsq4c3sKbiqpV7wDarnS37KgU/dscd2l/ffq//196R+7x1yK
	7Ckq8ZIw12EOHMWgNW6pHGXCRvizUmYvsfM4ZMZ7wRNvwNSABdq/d/fIOuD01g==
From: Nikolas Koesling <nikolas@koesling.info>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Arthur Iarley Nascimento do Carmo <arthuriarleydev@gmail.com>
Cc: linux-input@vger.kernel.org,
 Arthur Iarley Nascimento do Carmo <arthuriarleydev@gmail.com>
Subject: Re: [PATCH] HID: pulsar: treat power read timeout as unavailable
Date: Tue, 29 Dec 2026 00:19:37 +0100
Message-ID: <lxTHDeJaRJSBVuPJ5qxp9A@koesling.info>
In-Reply-To: <20261225200032.337072-1-arthuriarleydev@gmail.com>
References: <20261225200032.337072-1-arthuriarleydev@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

Hi Arthur,

thanks for the patch and the detailed description.

> Handle -ETIMEDOUT in read_power() the same way as an unavailable status:
> mark the battery unavailable, update last_status to engage the existing
> MAX_UNAVAIL_AGE_NS backoff, clear refresh, log at debug level, and
> return 0.

I don't think a CMD_POWER timeout should mark the battery as
unavailable, though. The dongle answers CMD_STATUS itself after querying
the mouse, so that bit alone should decide availability. With your
patch, a single timeout reports PRESENT=0 even if the dongle says the
mouse is there.

I did find a bug that could explain your timeouts: the driver can send
CMD_POWER based on a cached status that is up to 5 s old. If the mouse
goes to sleep in that window, every property read times out until the
cached status expires. The patch below always checks the status first.

Could you test it on your 3554:f58a dongle, without your patch applied?
If you still see timeouts, please check with debug messages enabled
whether the dongle reports the mouse as available but answers CMD_POWER
late or not at all.

Thanks,
Nikolas

-- >8 --
From: Nikolas Koesling <nikolas@koesling.info>
Date: Mon, 28 Dec 2026 23:32:40 +0100
Subject: [PATCH] HID: pulsar: always check status before reading power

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
2.56.1




