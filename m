Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292314;
	b=PhREhHwGXi1qHMH0yAtT8w2RD+scDqNZqrSD2HaPVLVmrUavZmOvZObWNxBuGxQVdJNL
	 z+ZoNuhqp/KFOZ2zmKl8SF+3OiCCgx1Vp9FUmqx0VA2WS5tBCv1/8IeeC70u8U263HfL2
	 TOrjabjkBr8qR1s4+MvLKtt4Xwa+FccMWscaVIAGTimbB1szhyrcazHqCcfUj9XFD8No/
	 vqaXBn+X42jLq/hV7fhAAiz9LXZKyUp5qNMFO4gpwCgPK2Se8hJWH6adzR1vNU5iLgzxV
	 w4o1xFqBHJSQPZuGsve2Y1zE2ZMhv5uKy06sbHj0A5UhD/cC2xvPN8YNam5Mvh12QLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ol2U7f/FuwokdWX3qeDDR6qp0cfvjjwnE6+rO/0sHq8=;
	b=ZzZRGndZ+ioPw43ASOOX3q/O4yOaQr8SqfxBP1c2YLe/POWv+NohiTBMzewNaLq9eWyW
	 w4zPEvl+wjDwgyJYDN/966giWkY1Uxa3yHOQKGIccx6dQGEJIo9lZlultVABUGQwYQmC2
	 TLGneZ2WloDg+YDvrRFDGtLB3ScBZXBkLLI4l6PjnUwO4F5mZe49USTkLLPCo+2/ksYHj
	 ve+30WMQhYikJ1U8sGS3tWcvw7bbrzwGsxUjsHDUNInvT6c7p0QUwNm4zmU8nxnbChy/M
	 PPSj7W6v6QXnc7wJNGnQ5qPeCUZE7QWpvvWoQ9Znf1vXQK18jwOa0gO4EScJURQtkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IzHK9Me6;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D388D606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D388D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IzHK9Me6
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so58339b3a.2
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292313; x=1797897113; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ol2U7f/FuwokdWX3qeDDR6qp0cfvjjwnE6+rO/0sHq8=;
        b=IzHK9Me6cR3SBfq7G2r8EORyfyCbAm9zsi15torLfqFqIEKFiSG1Wz+XpO/4pnyTQQ
         vL0pK/4/a6SRkEO712S/dlwuwFhcD/UaB0NpmhAks+e4yaX+IkMZFA6Nlkywu8Tzfxcv
         Lktgrzp7qb43smEYtwfTIsNVLrors9n5QQS1hzTvLIsmF2gDmSKZowpZ7aia806rQ9oG
         X/xUtW1bE+I4UqaQXK4FdWxI3YWhs8DXJ+nTbakUw/ed/l+CHH51nVLJ3eWOdQLD+/0Y
         TQR0JTorRF0dvgZRVpv13NSlo7VHf33teFhMrOYnArcMmG+y7YBEZbgggnuP0WgxCWY1
         0/7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292313; x=1797897113;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ol2U7f/FuwokdWX3qeDDR6qp0cfvjjwnE6+rO/0sHq8=;
        b=FmzdWM0wrrYaXewXS6CFt9GCoOswEKqYWkPRcjiwbHtj9SFg66svrjNMSY9yHwsNWU
         BovS7xxz/29N3/fjsYXq4cW4inQ0fUgLsyuTn+Ylt8ORpKWmPUQfKtX9uUlYB8/Cjoz8
         0A5EY3wGySBDqvhDQWG4870CYiKGNQ6dyQc9g4VF6aVyQd5v/CVfGItoOfM8U4ppukTU
         z7ZjZx6i93zzy/ypW56NjeFohw0VYrW/S2fPqH4N8lOQ0afMh2lEtHtuwjeBaYp7bG4m
         zP8X1cDZheRWcstL4Ytx3jEOdnHtWQtr10n5u90H1IhjKIWOxcV+HwfokAgXhc+GKjCt
         OWow==
X-Forwarded-Encrypted: i=1; AL+hErGdsmjAHVHqTDXmlAmK+1gI0R14GEvQW1SpCE5ZD4k+J5BapHSx+qIO/Gl6BGISxoe99HkZT229Qv0PIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGq7Ow/pwTk5NtUrLxkz6d6NKtsufltuuylET8lBwsFJsrHBqwJ
	SzcSbZTvPlo8Uh23H9+z5E5EtduqqenvwOi5l6POGwpagsMroV9wabNmz5cwG4WiToE=
X-Gm-Gg: AZFdTZedWyeiJiUyX/dFstvt3CQTXB0tAj+5fm/jHpqJcz2DeVf6wFIXt+/4W/OzUxd
	sORU8XeB3XkP6q+zTUkw/L65MCo+jBJWb94e0hlMOXgEF1SATjuLTt0xN0ajg34qT/6BD2cVlKW
	RrvvBJddCuckQ2H2U9B/w+5MRTEy2FjHwpE5woGGpuBGwxfYkSb9o+eggYBQmk8FxuVeko2KVqo
	SAiX42jAlBYXZosZWkKDFypIfxDfdpjZCglbkq0PeOCyhb/VuASPnvH9usmnzbzrcEaTU52hpYU
	twKctWWQjV4DkhvHClMmM4HWVPQQrRT6otSsJAPaZTgUeRarF4ifg84wzEcJTMYCSwI+wKBeYfg
	y8iFnklls0v6dvu6bbv1BU+hrzpJglOjt0ee5jRn+ZqZ5MR0ryFlxeOH55nnEcq57Eshy137+Iw
	xROEum+k0jjSTLIeUwRVjMfra7am+gN61yMuwG5ng6A/6kDj66kmtcDsOL0M9YazJn7Mm2O5KXP
	8P0vTQDlBjb/9iPfQCpp6UmnUmdYCQs11oWQCWaoSH5SKecnTraiey6/dO1eRMyYcK7AXvA3ld+
	QE9siE+rkVcwnkroBPRNsJ2RlYDbbQwH1e0jv1GRfP2ctBP+oRdvLyhsyvEFwUTwdPt1rOY93ue
	94OwQjit0fvFvdfNP9f+xJbBY8OGJGwz3c6qusbvgvmwCNIZJ
X-Received: by 2002:a05:6a00:3cd2:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8ef4f3079f4mr351377b3a.39.1797292313078;
        Mon, 14 Dec 2026 15:51:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef620fd3b9sm119811b3a.48.2026.12.14.15.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:51:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:51:51 -0700
Subject: [PATCH 1/4] HID: hidraw: don't drop reports for an empty read
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nowait-hid-fixes-v1-1-a27ed949ab58@kernel.dk>
References: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
In-Reply-To: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

A read with a count of 0 never copies anything, so the read loop frees
every queued report, and then waits for more or fails with -EAGAIN for
O_NONBLOCK. A zero length readv() segment does the same. Return 0
without touching the queue.

Fixes: 86166b7bcda0 ("HID: add hidraw interface")
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/hidraw.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 7af4ea8af1a3..092155c96959 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -56,6 +56,8 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 
 	if (hidraw_is_revoked(list))
 		return -ENODEV;
+	if (!count)
+		return 0;
 
 	mutex_lock(&list->read_mutex);
 

-- 
2.55.0

