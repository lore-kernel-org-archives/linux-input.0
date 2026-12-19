Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695993;
	b=mQUnsJcdElRPdtBT7efFc1C6e3oMxz8rYpnCwLU/wXuYaPFLHN+OjvqBHWJXY3/ZSheJ
	 qcb2nXKjUlj/Q7CI/pXhZLeVvxK+c/Jz8WTw76wtR3togjgyIJ5Bzl8Z8WJk7+yusaDkD
	 w2C4BTb8LIeJYWDaVwo4syWbSKI62OoKalqGB9W2Jq2CWyUPlFo4nX5tPRS29+2pr+dfZ
	 BVlIYhYHQQfM2GgZFSQslyUcLRVjAqU3yzFIEe+AYFoqBEpVHD+e45TkP5gO6a3UXyenx
	 pAJ/Vum7gkhwdnyDgO5UgXHq7tbrCCZxwLjyZHIAFt7UyFJSoiL2V2tfs+z06OPvPjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VMZhmLzTXYpJhn2st+fzXbGQCulHTb+j8FpsM3QXcDI=;
	b=pKzVy/Ez3iiRZa4xPcOB2J0AG1CoSIWwcDutVcZPrW7cNTqiw+Kr3mPj1s37brU0C4tM
	 n9Z3xh6b284u7P8qelNZtWbCIGHAsDH1aRFZtiStPjkjiPC287LJ53jkpi51hUwtpPha9
	 5BBY2HgSPNggdu1bDbI21IZU/4iVSpgX8HfVhw92BXQCIXy13IsYdcwUBvvkyOj+tW/q+
	 0jUAOTbkJtLg1SlfsvRjkl4/v2NvkQHqZ8o0nLAVTi8uD6MdVv34xh44KwKUfU3MPGwiI
	 6Z5FGR8Xqd+QAaGNJ1w7neeTGc/y3IGkmdUF8nnRcU9o9W5QMeVcmoN7nXaKBJbmVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WPz7QByr;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F332B606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 15:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F332B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WPz7QByr
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3875618ad88so215801eec.3
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 07:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1797695992; x=1798300792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VMZhmLzTXYpJhn2st+fzXbGQCulHTb+j8FpsM3QXcDI=;
        b=WPz7QByrB6YvVMoW9pVHKfQtCC2Db+TzoP8MNuT0lwCXrQCR9RF67Ui3gcWVbagdUu
         Uum37wsqHaDRGV2JSCmbBLglgnPjblWIduAdvDZq6NKtR0YIXTn1nyF1cX4/DjSrFdsg
         pIUmTOR4iNnj8jFnS5gpUmhCTfJiUKLnrQaNdSiBkiDsRT1byXv5Eauvy9qazHcxl+kG
         nKXaMjw9Krq9ZhwVtc+LCB/VTCzhzdQy2iTPJsKF4SySXEMJB1cqqKCi8lqM8M4kKsVx
         JzVG/UBpQq/FWQujuAygl71qlZTBJCFWY2o+HZnk95gaP+IyxKM64EJjiQ+HmjwDL1yA
         MsXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695992; x=1798300792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMZhmLzTXYpJhn2st+fzXbGQCulHTb+j8FpsM3QXcDI=;
        b=dS47HwLchwQZQl2LAeBKto9D+GiSoR+jcfvRLLHQD41mWsVafEn1hbl4eB2m72m40w
         df9O/vQD36kNMtzWOUyDsJR4NvfvM+YKfvmLNx+rOnQgC91cJRyyegjHArnw/7Bf5Yu3
         xMLgDnXjv8Ux8eVH6bdtGfTi4U+Tt/QKYcdiOv0dXND0e39aNbr2cSheeVQeL/LJ5nBI
         FoVQnFsq9RY3F+J+bZ2E4rc3DkbYQsVvqs74exuE6Qva9BOqJNDipa/Xh5RqzbsZCzBM
         NE82skSfdFl/E+S+lChaHRcJojK1YnBNQwKIIJmoQKD8ULt7i3Tft1MPllyy1fliMLVS
         HNYA==
X-Forwarded-Encrypted: i=1; AL+hErHC1pdNUsVmSvzOIZRJE9ZiMNyy/H3j8DQJlJFJ0Rvk2LCFz8xD8KJUVicg7jEgAQCoMYky8CEUVz3WxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBzxnxQ7XTdxaFQedRvMS0UNjTGQw5naBGgBTXlNLgbc7daKLe
	MLlhp+5y53z22piXv48gsHdl/l0S9AselQpXGjBqLWDckxR9A0iEczRDVsnKrJMg4GU=
X-Gm-Gg: AZFdTZdEzrZkPlY9RaSWT62WJfC/fhm7bFey/9u8H6sRqxF2lAfUIxKjK6EVvo0/DN8
	fP8p0JaWx8ZDiw/F1/0QBVVWFkXUhkoL3hjwVXJ4zSKEVTh8e7RocA4LDFy9D35xJJRU8Rq995K
	bQ0Y6gcHpEIoCs2pOC9hx2KR0O+8jLI3Io4iVtW2nFYVKPLAivfppbLsk1OcLe5dmNffLqRq1RA
	gCCGI2KgPe/FArvqSIQwuWhA+fNLZ+v7YgD6hzcGMqk0JndvtkVTrRuYNNmfX8vYtTLcEfn07+f
	FJPn2aVdWU1x9mGp314lyas2YtpINpeYJMLuIbv1PSkM7febzfVAZqtOooee4hWpiOJ5oEKXJI+
	qg0dUO8eGSQ84BLhP53zE1Eb3sc+Fciu1WFKRsry4wgWHvDLZEYLkLMjZyIbcLGMmaj42eOnbOW
	zDFDVhWUqM838+HsRbmaX5lAy8k13tyN+z11gbb17Tdh4RhFTcmNhzvl3lOdZn8bVD9J6JnB6pk
	6/tD1ACnbINW2odj6oB4/GJoSQVQaCmayTnWkbOrmWTc6uJCYCZvse3lwXZxQc3ACHMMFi8h22Z
	0MmpgvOKso91jgwlgfrYjl1OX3+7JrPBgekpuoI4hrodJqOIskWuNCPv3N2g7D9yZQ9AkQ9iNrs
	BXIcIXxzELWQdU4UzI1F/E0vtr7ybVTpaD+kHvqisQQ9ddUzc7dsfDXe+Qg==
X-Received: by 2002:a05:7301:619a:10b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38a999ca2f5mr2818986eec.0.1797695992027;
        Sat, 19 Dec 2026 07:59:52 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:a4fe:2e2d:5a6d:e83a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm7350793eec.29.2026.12.19.07.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:59:51 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kenhou Iijima <kenhou@kenhou.net>
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Sun, 20 Dec 2026 00:59:48 +0900
Message-ID: <20261219155948.21434-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
References: <20261211082859.97967-1-kenhou@kenhou.net> <20261215182941.774873-1-derekjohn.clark@gmail.com> <20261216104519.1032985-1-kenhou@kenhou.net> <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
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

Hi Derek,

Thanks for rolling v5. I have rebased the ACK guard onto your v5 series
and sent it as v7, with Ana Cc'd.

The two hunks you flagged moved onto v5 cleanly (__claw_hw_output_report()
below READ_ONCE(drvdata->suspended), and the -ENODEV && claw_removing()
early return in claw_rgb_queue_fn() right after claw_apply_rgb_state(),
ahead of both the -EBUSY re-arm and the retry budget). Two small notes
on how v7 composes with v5:

- Window-wait exhaustion keeps returning -EBUSY as in v6, so on v5 an
  RGB update that hits it takes claw_rgb_queue_fn()'s 500 ms -EBUSY
  deferral rather than burning the 3-retry failure budget. On hardware,
  routing window exhaustion to the failure budget caused a ~5 s burst of
  back-to-back SWITCH_MODE writes to give up and leave the MCU LED color
  stale relative to sysfs, whereas keeping it on the -EBUSY deferral
  applied the pending RGB state cleanly once the stream stopped.
- Since v5 9/9 documents closed errno lists for button_m1/m2 and
  rumble_intensity_*, v7 adds a sentence there noting that writes can
  also return -EBUSY when an earlier command's ACK stream outlasts the
  wait bound (along with two minor commit-message clarifications).

I also tested the v5 + v7 stack on the MSI Claw 8 AI+ A2VM (0db0:1901,
fw 2.30): commit-ACK latency measured 559.6-563.4 ms with subsequent
profile writes held off until the quiet window closed, concurrent reads
during a commit ignored the late 0x06 without completing early, queued
mid-commit SWITCH_MODE ACKs (~16.0 ms burst) drained cleanly before the
next write, unbind during an open window aborted immediately with
-ENODEV, and s2idle suspend/resume replayed deferred RGB updates after
the 500 ms gate.

Thanks,
Kenhou
