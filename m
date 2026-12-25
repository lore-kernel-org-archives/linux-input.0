Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161721;
	b=TMPwUlZmzPuonlmq8sCs3KB9Pv1isUTeCp52qFFh9CQNUQuzgCO0YbaLyT7RLEftz+lW
	 mGazrtStibsIhzXM1yRgvFZBdJ2TSQxsDQJoG5YKmZnJhmsutoI3TRamz0Q0Yf2TwA5zW
	 lkoJPDRWZLvuk445RYfwNEjWmXk2fGELpj9ivV36j1/gTOXR6TWc22or4ftOyO6tXtZw+
	 cTHuemN1GC8CmazdyFp9TQ4xssMlm8iTuqibulMQdr2FRFFgBoUJtC6jRHYnNy26LhH+R
	 zI6LCEu8dcCYtWLAUWOSDQdyuQPZgPxqe2HfsornvdgUzwjDpR2DKQzf0SSmYlVBgoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GKfDv/cq7wDT3c0idMxfYM/03zgeZxcoqfOXIIYeuWw=;
	b=L6IlLkaqsjDJrl2bsJtqmBbOZz+geN7dZ2ClhRMXkSqMLNCU24cJlzQqr7PqUH8vAWJS
	 3ZzGL+oH9kyKaEtr26fmSvX/0suNbxpcSZP096Rzy6T4VzAumunjA4v09qBA2FLk9Fh2T
	 kOFmnmw1+WOd2WeDx5e3HN5jpyb1ZSa8J5sy/lMiNqY7psaAdPB+Ch5mr4BB4JmIC1VhG
	 7IBvopt240u61+Pr8KUF9f1umgUgmyyVPEWwcMZ0Hfb5HMKhtrQWRVB1q1L1Hks3GGCJH
	 mr0KCMwD3TS22KqkOEkKMsgCk6pW0v38vFPVUGKuR6irm14TWRO+29q4uByBkgT8DGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsRiq5Y6;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85176606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 01:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85176606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsRiq5Y6
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so2009284f8f.2
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 17:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161720; x=1798766520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKfDv/cq7wDT3c0idMxfYM/03zgeZxcoqfOXIIYeuWw=;
        b=nsRiq5Y6lasBHYsmkJvSjmkcY16xRMQUfAQUpUMiSfezULpRGy2YgSKsxXTYo5d2t4
         QclfNphvHwwwK6ihfIQFYzZ83EVMYRxaOocXT/jvbjzMlpAA9ZO3Ja1eP6JS45AMjgZF
         lAblTiDVJLd4lpAClkuKyqagiDjKVZLq61Xx92P8FTY3s+EpAI9t6p+P7/pzxdG5MtiE
         T87D7ldRc5qNp/u4yGPW9Hkz9DLe+Du2M3Hp7Jj2IktGR9FobRseYPAjgfm0NLsVGEq3
         iE926M65/gtgwVfRUB6tQwSU7jYY7VBvn1EOjKjH5uPcLnWPMyeuU977Hd3gKoZ1vQLV
         I3RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161720; x=1798766520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKfDv/cq7wDT3c0idMxfYM/03zgeZxcoqfOXIIYeuWw=;
        b=tnImPigZGyFbjcI6YZzVZxhgQNgZQmykYYwz5XJB86zY47y6yaNu06e/zsrEoauuwi
         5WOYbZ5+SzTwMxTZhfSD6IoYrz2NBv4z7Uv0PPdrri0dHo9volbXnQ8ctghGO9qTZVTp
         TIOSMgeiMn2JP3JeNKBWN2LqYYow5oldSaTAli1xH1ZRM0sf4gmPQl79n9c7xEDw375a
         cl+o4znLn89+5fqdHgf6Jj8vCmmY9prXTzQ+EzPv5/3sDFIvzPcjI/9A7O8QvWXahbWk
         FO9JP3xr90zCp1x9YWNbNITm0q8jcq4caLSbySZzFEmP63F7D/teFWOjvLWxUMqCdPvg
         TI1Q==
X-Gm-Message-State: AB4q+uEcU7e/S+atcPzS9iQZgIJgp3KnmXLfJfKpHJH6gIU+QI4P7QKS
	XMzn/L7r9uhX2f6Nj4beYLPPKXPKEs4uwM0QS7Rzg4aio7+9Y3lA0N6d
X-Gm-Gg: AZFdTZcOjY13IS5j5USMktwnZtJfXiOr+Rh8CWFuz/xrbVpAPO5xnPMHAmpuRury+mo
	t8UeNMJe74n+l9SAtviSA/Y/bavsWCnTDJ4GtTMX2CA4RmmgIN7TDHHfCD4o+yzBdDyW+0rrSvJ
	I+Glh6vHAxnEYPn0nUBOqncXvDj+pUneNOjfevYrJZjHmK38f4Rs1z8FMGS6B+LGBKS2vbQxue6
	ulqXJmIiUFoiUNAfqcGofOYLDxOYP85ewvEnXDoBCMf8CV3rN0xlfi+ttwABGmX7B11Qo/EBz3O
	ewXW3M3MyC7foIp257MNDSY2+qlK6EWkCzvYcyuoavUH+Gu1V07gqFSmeUzG2UYdFKECKWyaikk
	w5IFcYFlRs2y7q8gNmr+h2QQDaRdMW6GiuRcUoFwLBJ+dcohxS8381wnOpP2QNxEDtzgStMo5ti
	WbM5Daxd0KqcbR/FZCeH4h5nNsc7MTOVuM39kHLtdjA1WeBYRe/WNrY47mRaQRrVhCndw4VwJ1e
	L+98sZ3fM0QEIu7A9LKfzuMBqsWLbAdMMzhP7/InGS0oQTvafjDqXC8Y5XzJoi+5HNWVBzJmG1r
	nvBCtolmcR0csO/Qch1+jLlMUyPdg/LHg3Ea1awy03Sjq+Pj+b7kBR4ThVccXF/Jne8TdWmoT4P
	XwGqe/js=
X-Received: by 2002:a05:6000:18a5:b0:4a7:7bec:e16d with SMTP id ffacd0b85a97d-4effe7c2f4amr18042027f8f.20.1798161719792;
        Thu, 24 Dec 2026 17:21:59 -0800 (PST)
Received: from LP-HAITHAM.home ([94.249.48.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm14859175f8f.39.2026.12.24.17.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:21:58 -0800 (PST)
From: Haitham H Titi <ihaith4m@gmail.com>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	ihaith4m@gmail.com
Subject: [PATCH 0/2] HID: hid-oxp: fix work handling in remove
Date: Fri, 25 Dec 2026 04:21:39 +0300
Message-ID: <cover.1798161695.git.ihaith4m@gmail.com>
X-Mailer: git-send-email 2.47.3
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

These two patches fix problems in the remove path of hid-oxp.

Patch 1 stops remove from cancelling works that were never initialized.
Patch 2 fixes a use-after-free: unregistering the LED queues the RGB work
again after remove has cancelled it.

Both areas were touched on in the review of the earlier fix, but neither
is fixed in mainline, linux-next or hid.git for-next as of 2026-12-25:
https://lore.kernel.org/r/20260804-oxp-fix-v2-1-b2d56e4c8a2c@cherr.cc

Testing: a virtual HID device in QEMU, with a KASAN kernel. Without the
patches the use-after-free happened on every removal of a gen 1 or gen 2
interface that has the LED. With both patches, removing gen 1, gen 2 and
unrelated interfaces is clean. A reproducer is available to the
maintainers on request.

Not tested: real hardware, and the hybrid MCU models.

Not addressed: the static drvdata shared by all interfaces, and button
mapping writes through sysfs that race with remove. Derek mentioned a
series that makes drvdata per device. If that series already covers
these problems, please ignore this one.

Tool use: the bugs were found and the patches, descriptions and
reproducer written with Claude Code (Claude Opus 5.6), at my request. It
also ran the tests described above. I have reviewed the patches and take
responsibility for them.

Haitham H Titi (2):
  HID: hid-oxp: only cancel initialized works in remove
  HID: hid-oxp: fix use-after-free of hdev after remove

 drivers/hid/hid-oxp.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

