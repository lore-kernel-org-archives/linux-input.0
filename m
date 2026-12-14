Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292315;
	b=H78La22a0bkk1HjF5xwdIXqqnWIWS38ANSSxAD3mVPM8/Di8TwLE1ozRXrjW/yC0yvOF
	 vFvmB215jAmvsMjKpS+RBaqg+BQ4RRyA2vfeZwhMzzX6ZLO5gBfeUczt5NUnbTqXKGuoX
	 0Jph7DUEX9XiVuIqpTOJJ5IFUSPneUfuU/gbTolOAZNoBt940Xn0d76D6/EWb7NycjBwL
	 g5lGSrtD56oO54LbFS7hR2RWVs7eJ+O6AAte8RDOTVtJd19MS2iVJV8O943FnizoiZJpb
	 q3cE+e5gO+F8S9zrNf718jjSVYSWgWmUGgS36WPPPvydp7EK4KQbmvftFr19lx+dFUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DH8t/M3TfsPPskLh3UPlh7B7l+FNefuuDPbhg2bWOBY=;
	b=dEEqiukvDaUuDo2XCySR+rwKskHNYpVS6vkP8KaZMVoVVu4xcKgRJ2p9dBZCyxR3iK2U
	 Gbso3j3QmV9qG97iYTpinnpYRm00WGyw5oRTEZPJwCAIKbTa4R+ReVqta3B2SkMpQvQ3X
	 17Ez7HD600OZ10IO4zsY9Zcp6zn/k66tLPslhHcRHLrMtmNnayypIGcl8XAt1SDVuzm8d
	 tw4UgqOuMzmSbVyRKqPpmdRqCGrKGi3v/OWsGFmchWno3B+uw/wHy+AnVCnJnkbKbhvIv
	 7hgrLagZ2F+rBUCHeoc8WdjbFgYUxy9B9hTXKP/4KZ66quMmZoT2mj0vSkrSItiQ9xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=t4hCtRkT;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2204606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2204606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=t4hCtRkT
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so60796b3a.2
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292314; x=1797897114; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DH8t/M3TfsPPskLh3UPlh7B7l+FNefuuDPbhg2bWOBY=;
        b=t4hCtRkTN52ANufuwkLen7B7BbsfbGFJlIeJkmJN2N18ERHC6as1rwe98QlHr2DVxW
         +mrWtiUluPc3HdS/jat/cB5sesK9secmBdpZ3vN5Gfl1l+HJbBKthItLE//y30F34uAO
         m71JrAzYm4DYXYVTYldChGFLmUxI119yOmh4rFBl+Lhlau3+rfswSW8t/52VkPakiBTN
         WaVM4TXjVserq9r3aJXh9f+ObVfQO4Ek0R5ebQSS5tHoIm3hEKdnG/9BYbmelRNBzvk1
         qIb4uHzRmcRh3k4ZJxthWOs/W2UJqbKFXquWRIDvSGSIgNbhbHGwJ8ZFYnGqp3+2a9oZ
         kAQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292314; x=1797897114;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DH8t/M3TfsPPskLh3UPlh7B7l+FNefuuDPbhg2bWOBY=;
        b=GZ+N00Eehhj/xBFunCp11lESAqsPe86PLb3KvHLSY+pEuGRYtgbCJj2VHC4MAfCoBg
         NU94mi4B2HNWyn5qM0PydsXLZbwDZNToFx0faeoHUB2mS/Nnh12i6UhVoceqbmCSyF+0
         qKyotZW/3EH27SHZ4VzSMjb/+keEZ8/5EwlHqKF8/H2thEacfhA941rq7WTnLHR/gYTQ
         i3lGkCMkd5GzX+C4zy2Z1n3h3Lk0UkE8PrGSFKWRgM5TzBp7nQoOBblwAslkSdeS66OW
         BxJFyDyqq46yoCECcDuAjHJ8iCaFvHNzRZyrKxjWc0cTzEb1OdsL312jqGENz0N+UzRO
         DSVA==
X-Forwarded-Encrypted: i=1; AL+hErHA0VWolLqoG3kACjpOVXhR6VMh3tYIRVQJo/wrghHUP/lNWgvYuRaHGDZBoWwY6VSOtd29+/9hClP9mQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCaazcFzx7wCocKXIWZbF3L7Lc7Q3ANz2/I1xLSkNHR3G7rtgV
	Es/Pb1X/AMujNAX09pAXT18+0H4CU5nESgziqGiug8ZTVX/WdM7owb6C8g6gXOmJvH0=
X-Gm-Gg: AZFdTZcQPBzIbiQWZWUKwDw0wuv5KUW7/mCkhYrpEjoUJy95kmNoXbNb22Hm3exeJol
	Ppl0EMpRclKpkgOEIMPv/lN1fVVziEglh5GVQObQUesb2zhpjXUIjrvCb88g1+Xd9u7FfM76Zj8
	THIbY6lRzSx2GGIC1O74vAOlrJ8JXOroXHG7oCQQg92tZp3EPazMoIJGV6pDukXhdAN12xT5keK
	GgItSPwh9jWV7CEp3MnlC6BnxeUwHdnCSCuY0DjuhwA9j37FlnwoHtvGinzjatc+4f2imfEzGiN
	nqnoElkgQc3ectHVwkSG6EHJGRqUoLcWrOjiqr6wukb7ZL1voBW7pVZ4C1fkRfhrlij+cW8vm1w
	O+Hn5i1a6CHzYwlcOszJ3kIuQLS20TFtW8uJJTjTmkBHBjvYsb86boyOBFRMtCopHoWC0qm3rV9
	75OiQeG7WmuvwY/L1QFDrtv4cSLax+7ThcZoBnUMn/eu4VsalNnGqKVldItl1Kx7gExE3RgPp/C
	Z86zATEHVUiKiT17Svf+2RHMXXlXBk3Dac1Ciq7tj9bpK5DPSvO3WAkYpsYaUH934mNvZ98hki+
	IdkT/9UZMgDFueQqCOcVup4vXRwYCzDAuf79UfmlxDbajvN3y0rtI6RpuLDIR7Eqru1xXROgJks
	GVxvqtXMYLkNL+1DRQfwLJdZxraSpeh45as9spXn5DqgtXtdq
X-Received: by 2002:a17:90b:1dc8:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b9314d4659mr408806a91.49.1797292314115;
        Mon, 14 Dec 2026 15:51:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef620fd3b9sm119811b3a.48.2026.12.14.15.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:51:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:51:52 -0700
Subject: [PATCH 2/4] HID: hidraw, uhid: only split a read or write by
 segment for an iovec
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
Message-Id: <20261214-nowait-hid-fixes-v1-2-a27ed949ab58@kernel.dk>
References: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
In-Reply-To: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

readv() and writev() handle one report or event per segment, found with
iov_iter_single_seg_count(). For a bvec, such as an io_uring registered
buffer, that's split at page boundaries. A hidraw report crossing one
gets cut off and the rest is lost, and a uhid event, which is larger
than a page, always gets split.

Only do this for an iovec or kvec, where the caller set the segments.

Fixes: cdda2ee22fa5 ("HID: hidraw: convert read to read_iter")
Fixes: 24a47d21b1da ("HID: uhid: convert read and write to iter based ops")
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/hidraw.c | 4 ++++
 drivers/hid/uhid.c   | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 092155c96959..b0084a255adf 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -122,6 +122,10 @@ static ssize_t hidraw_read(struct kiocb *iocb, struct iov_iter *to)
 {
 	ssize_t ret = 0;
 
+	/* only an iovec has segments set by the caller */
+	if (!iter_is_iovec(to) && !iov_iter_is_kvec(to))
+		return hidraw_read_report(iocb, to);
+
 	do {
 		size_t len = iov_iter_single_seg_count(to);
 		struct iov_iter seg = *to;
diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
index d5cb3e7bbb2c..0fba94aa75a5 100644
--- a/drivers/hid/uhid.c
+++ b/drivers/hid/uhid.c
@@ -691,6 +691,10 @@ static ssize_t uhid_per_segment(struct kiocb *iocb, struct iov_iter *iter,
 {
 	ssize_t ret = 0;
 
+	/* only an iovec has segments set by the caller */
+	if (!iter_is_iovec(iter) && !iov_iter_is_kvec(iter))
+		return fn(iocb, iter);
+
 	do {
 		size_t len = iov_iter_single_seg_count(iter);
 		struct iov_iter seg = *iter;

-- 
2.55.0

