Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112982;
	b=DeU07iBaBsUCjVVlZHUgfuycAG/lemW6Mj4oBAetT0aYzr1HL0kvwjsFhKxeN+gy4lBp
	 N8ogseEb/xdwwN0G4bpIX27ZUOG0ULCcraFoY+fBWn6rD8cHCMrpDkB2HMoOtLgmIgG32
	 t75YlsiNZYINYBUTdbbS/jh9ddNAKqAbMBaBVmM5mF+rWpjQyIM73lqhPjZw8uUAhNucD
	 iaUOr411xymSJdKMUoqD+3SQoKEtuOAmccQXs4Jx6LKB/cNZuNc1rB0CIirYrppUdnEtD
	 j18qdMXAl7y6n+Idi3f+cNVItdVQuYdnmO53J1EnewBp00Wxg3ieS5SwVa0V4sZqEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
	b=br4vLhy4gjLm/PHrslH+Azq43ZxP72xnOWUOS0xymkZEiLDO8AjzFu5zV8+M2CkHdbMO
	 c/YI8yZmmOccQ4Me4UUY9+FXxVKVvEqHUzApIbzUbDEiaz2QUsXSYE+Lj8NrOkISWcHOD
	 JfVKxdBWDczg1tS1dEi+91USMV2MjkSj4GLZfRKS4Q2JqF9edEZa7tjbavHoKQ4kVJa3x
	 vnonRjvl2F5U8RaV3RbcwYV/hHpZsezL2+txRANy9+ADsW7FeUz6HR795sqEr6EIukoox
	 J3LetGKuj9LvLXFBo4S+Cqg7OzDmUPQ28tetu7bOt8bk/qfmowC935KHn3ROUe1WV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275C860A2639
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 275C860A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1259183f8f.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112980; x=1797717780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=wUu0rdM6YHf5e5+kSn1TELuVyFyTPFQuVhqyTa0W8WzNG8DjB1ycdZUlxG6LtT7IKg
         MrUYJ/a8YftMr8vQsJ2mX2ERqaDAE50aNMcEKIYi9K9TGkOXfL7L24sacHvYmtGmeq1B
         VS0WOOpJ80J9uAMSZJ7tG4kcRsp0XlvtIw7KZtgp2EGkUPuZ2D0A4RgVR+Ha31QToVUb
         5l6Rr7JVu0k2pt0hS1ob6wE/Lz8FLUq4xdR7gTBpEzztPgS7ZJW97/XCxQ8xJQDzUNzh
         tniG7D06jXHd9HNLuxtgf7g+5/ptTH9neiB9UxOU9Dr/xZ6aaiC7Zk7z4rMieNTq3bYj
         Gz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112980; x=1797717780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=mr1NJIywK9cNEk5OaKk6ba0eAx9lKXqDMqpYUFAslsn4JBDydILx1B39rlwyLUVRQy
         ZZYq6vuVr2WYlRPLTfv9sqWLTLrwONpMFhWe8fpqJTuYiuuTgm/Fah7ChhiPQrnbB3u7
         N4acIK6QuMgaV8vC+O/ytFFTLsB2PEFmayq6i7lOnWYSL14V7PKOJ82xTF0bZRIeKbjS
         idYEI+kPKO3CSGYj9DuMKMWNTbBy/dR7J4fBGjvveWiR84TZRpncr5zGKNBHos1/EVch
         NrhCOIRCe9RZ9AxEPX9mZR3JQQDzsqVCcuHypfx48+Tl4kwJIHazWYswdTH8uVBsMEv/
         Bv9g==
X-Forwarded-Encrypted: i=1; AL+hErF5Qq0VxUK/os5o5692i3cvvvbwnOTwsaXBWjkdeJtbr9hm2yHikUf0id+WrGWZKwv/iwDyafrIg/i+lQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLPIrjjam4d7sZzZTpiqw8w/CS1RihADnB4bv/dgHUv0covww2
	uu/cFNvBfNuId3oZsvt7Ww8jx9NjmGBPINoGxzQB8MyNEliDVJT6Kruz
X-Gm-Gg: AZFdTZd1ZWy4Lit63/3YtioSfhhZH4yc+Yrql2Ki9Yzfj9GnIfFml4Ey03ZhZPjYDW9
	RCu/b/HmwM6cUOuxzLnaxBd7LZkDirM0oVXoeEfRCNZI66SXUOmAqelVWFbQL6t5p5x7qeA4ib0
	Of0RBgrMiOLB10Kkisbfu/mKQ8XV4kXD9XFNQ7WMnX+tcAuAfU93bt5KEAu5kclEz+BSyJ3K/71
	N8252FyMWm0PCdbSF4Y7nTmhtj/h9m0H6D/Nd7gWTYuaQzsqkdolK6PBld0qjDH19kLOYc/N/GR
	UiYicH7Bg24wrBo3MRxOgGKNDcrLIGyWdk7F7lGC9pf3s+inNWFW3iFZNa1G+rsH5GPq6yV3KuJ
	Ax5jNatNHa2X2H3C5DApDAfQUb6ENj232cKYl7TtxouJBuDBnXh+wb7pzlRGQ6IKNjPJDiXuZbR
	CV0mrRHC51eeCJK6bUYM6vwoZS662jvVYCX6UzE56MtcxtsKLn7N6QVwg1pMmrJihZXsVgfJ7rL
	C9+OM5S2qS4VK3BCT0jxiM8AUhyqkFDZxSgSPkgmxGxNyeCEXmMqGIiWi3UtSpAKkQULc7lJS+G
	cE4dwy3QhCaJU/q731Uyfo7SKcu5YbPON35kPmkTRiRHRFHIIg==
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr3213959f8f.29.1797112980509;
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 14/16] HID: ft260: i2c: fix i2c_reset sysfs store return value
Date: Sun, 13 Dec 2026 00:02:20 +0200
Message-ID: <20261212220222.26874-15-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

A sysfs store must return the number of bytes it consumed. kernfs
hands that value straight to write(2). i2c_reset_store() returns
whatever ft260_i2c_reset() returns, which is the length of the
feature report it sent, 2, not 0. The "return count" below it never
runs, so every write to i2c_reset returns 2 whatever its size.

A write of two bytes is right by coincidence, because the report is
two bytes long. A caller that leaves out the newline, as C and Python
code usually does, writes one byte and gets 2 back, which is more
than it asked for:

  echo -n 1 > i2c_reset   1 byte, write() returns 2, bash ignores it
  printf 1  > i2c_reset   1 byte, dash reports an I/O error
  echo 1    > i2c_reset   2 bytes, correct by coincidence

Return 0 from ft260_i2c_reset() on success. The value is discarded by
its other callers, ft260_hid_output_report_check_status(),
ft260_i2c_probe() and ft260_i2c_abort(), whose own four callers
discard it as well.

Fixes: 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver")
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index ab6cf2539ee5..67b56e7c1273 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -595,7 +595,7 @@ static int ft260_i2c_reset(struct hid_device *hdev)
 	}
 
 	ft260_dbg("done\n");
-	return ret;
+	return 0;
 }
 
 static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
-- 
2.43.0

