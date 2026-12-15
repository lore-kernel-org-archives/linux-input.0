Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356388;
	b=G75KXfeZAvVdwTPOxMb4AksnwrvB4qZs347hBmWaue9E0arbfwmEFM35SzvBwdhr9x/L
	 yc50LatJdWrF2hwzDGs4IkrdPqztAq5BfTr5jaEr39mtjEO2x1f9alIMhOEc8s7mCiA+l
	 pQ8PMeGC+JQjfHeALdYoMQ2QOCRM/obFrs8xZYQdFGHM7UX1+gZ+7tUUHp0BQMPETOvhJ
	 6Oc3nHA6b/yJiQEJ115Upt7aoKg/TqPPc4R9BBn2z5xhhcaqZuj8QstgkcelByNkjfQ3Q
	 OPyo/EfsI4pgmFc8FIZqmXtG3tso+SlpDX0Q+bUk6jZu0IFNUOU+E7rmprFZQn8i80w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tbL1Ihz9ixsIvhdLOCzpuwiYtusx4HblnPoBvU47RxM=;
	b=oU594IVpVBP1rn/QJ31rk8N6xxWuZchJo9d1qC3vtnIu1dQSEezOeHRbkNu0nwsnrbLu
	 N31Sb/c4nXLL6DPswuWhjiEnVMdOR4y/43sLbVEVIfe7jup3i4emdZwY8ELhUKph+bKEQ
	 Tb2cOqAJ+uhqu8mhMIeVPNw3aK9FauIfuAUkBvTpkQmw+4Mz0Dxm/dreAoWpbTs0aQTJP
	 Lddbn0+6a36Sagz/6xyQc9sxvkiyOl9hvBq4Ef2qU/74RowgT0lMXmlyvBtkYkl5lJM1Q
	 +1aGWVKJkCJwF1LQZ0+Ec1cWb/WagpdwoW1SbEFvB4EH1FFk7aMYFiSHFFabA6Wj6Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f9R+grxJ;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67692606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 17:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67692606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f9R+grxJ
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8643d4fae53so420498a34.2
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797356386; x=1797961186; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tbL1Ihz9ixsIvhdLOCzpuwiYtusx4HblnPoBvU47RxM=;
        b=f9R+grxJ5bGehSMwWCYtKPFdVMFggnd8XkEGWROBn9EJkq07Yko+5LfLhDKR1pIO4e
         fNEdUVsnwyXYzGSoeEuT6zJY+2sWfPbCz17nVjJLoudlHvlSmN0fSetEtZ1auwBxgJQU
         JePZUXY+OXA6WIQBc0ZIjHUJlfgVbfCvmot8K0/87QFUI1WPVBXfNCEC4gl0Y5yNvUe6
         26MfP1xw2TEIGV/mt/p5kdYbxwk7chFltspjRJmp4QIxDhXuSA3tcIB+V61CIuWfBwV9
         EYpi4s7y0wpmlBLBtldMUx3sfxP4gkU9HTY8bV+llh5XQip9fNEbuOQxVw043g8PI2u7
         76dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356386; x=1797961186;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tbL1Ihz9ixsIvhdLOCzpuwiYtusx4HblnPoBvU47RxM=;
        b=Ww523eI6Y/e53BsVN4GMjuOARLdTViS42KBytrMdTyfhhln7LGifTTXZuenJ9I44hz
         oSUab1r3w2ZXcSOHRFojgKzPqvZSNZ3BWSQrAXEF3uelHY/PkoAE5lIiVoqkUU2Hc4mD
         ZLR0ksgnpi9CZf3Bg3gCRkMyNuH7c0hE3tuwWIC7uMLVyF7GobaTTLJpsffdTDtv/2E6
         gXXrctIl4eWMoBtRWlRf/ZwZ0OyNLXO03qhyUUfXoKfwSDFEEcjn8HAb3wyISG440Bo3
         CWlrd48hT7OQYCbMvlkIjc2/B+v9G0A2E/kXcSfcgogfVjJE7z72+4Y4YM3S0sHv33Jo
         McRA==
X-Gm-Message-State: AB4q+uHNY1053bOpSkhyrEruHv6nsCyUktzWHZ/v9fLKYsAUp2PVcJQw
	eiNs1bRQlf6QTALFjH4lYcys80cFgAts69yOmKkMsM1GFecQfKdJEc5qs4yaNnNVRdY=
X-Gm-Gg: AZFdTZfL64Q/PiX2c+J4yTl4golQV8+qJcUXczbOcWd0hOFyb+dHSRjrpYsBzFeW1/i
	mrgIxZ4S4JQN0PP83fs9ZEmcbLPLtN3wAqdCKDKc20P+JW9+Jtiy8/mvxSXvuF2I0W4eTyuUZ6Z
	yT7TzXYjq7MGoFCC1YcjkfovK1jrODFTxU62jNTtAsJY2GCrIs0oahg1SeflCnKRsZeITFI4g46
	NU5itqZ3UdrJPQfKr3dJtvXGV/1I+pFqzGTZYDYQUk01+9oPVw/K3oUz4XH4G1q5nOe5VC0aW63
	8GgDS/FZmCUkncrV+RCAE8Me2ki5xZ6OeZx3YDjYBQ6f9u4NQ5Rj+y0NmT4MYmxlCUl59jhp0fG
	pe4GEm8JpQtQ6JQ4pGOTsMrrfRRdoYuYL7rDq0n9ttnOskmFCtY4pgoT+6cHely3PEflttkhvDE
	VHuBz9LRzO9/QmY8AdSabrQyczferY2LT9D59ZLFJjaGVyUodzrQv0mfH4p4Fd/voN8++5uqTEX
	9k9vkIi0JZQxHwmR6dmLT3rz/PtO4/GBiJY1H5uF7FYYkUIxAV9HALCdIIAz20nH4hazJvKFORX
	2X00nLH1BqZscSmGsMB5UvfMGOv7X4yxgNsku317DdTrOSRjGgguzCAoDbQ0i9d//QrGzXQvHUe
	lBVDzJfzlfzWru5vgNfQ29eqbGUWwBwlCUUmDmkmlAEtpE1Y=
X-Received: by 2002:a05:6820:2918:b0:71a:f119:9c1c with SMTP id 006d021491bc7-71c621cd36dmr8784538eaf.11.1797356386335;
        Tue, 15 Dec 2026 09:39:46 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb3186d6sm2161791fac.9.2026.12.15.09.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:39:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/2] HID: hidraw, uhid: wake readers that failed the
 trylock
Date: Tue, 15 Dec 2026 10:39:43 -0700
Message-Id: <20261215-nowait-hid-fixes-v2-0-254e5ef62388@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ6CMBCEX4Xs2TW0gPycfA/DoaWLrJjWtIgaw
 rtb8O7xy8w3s0AgzxSgSRbwNHNgZyPIQwLdoOyVkE1kkKk8CSlytO6leMKBDfb8poC677NKZ2V
 R5BKi9vC0B9G6tD8OT32jbtp2tsbAYXL+s3/OYuv9mZ8FpqhkSabOa6WL6jySt3Q/mhHadV2/U
 H3XIcIAAAA=
X-Change-ID: 20261214-nowait-hid-fixes-bff38b375542
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 David Rheinsberg <david@readahead.eu>
Cc: linux-input@vger.kernel.org, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2

Hi,

v2 of patches 3 and 4 of the hidraw and uhid iter fixes. Patches 1 and
2 of v1 are queued in for-7.5/core, and this goes on top of that.

An IOCB_NOWAIT read fails with -EAGAIN when uhid's devlock or hidraw's
read_mutex is held, and poll doesn't know about the lock. These wake
readers when the lock is dropped and there's something left to read,
or for hidraw, when the device is gone.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- Drop v1 patches 1 and 2, they're in for-7.5/core.
- Both: only wake if wq_has_sleeper(), its smp_mb() orders the unlock
  against the ->head load (and skips the waitqueue lock if nobody
  waits). Read ->head with READ_ONCE(), and wake with EPOLLIN |
  EPOLLRDNORM.
- uhid: also use uhid_unlock() when the queue is empty after taking
  devlock.
- hidraw: also wake when the device is gone, a reader that failed the
  trylock may have taken the single disconnect wakeup.
- Link to v1: https://patch.msgid.link/20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk

To: David Rheinsberg <david@readahead.eu>
To: Jiri Kosina <jikos@kernel.org>
To: Benjamin Tissoires <bentiss@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org

---
Jens Axboe (2):
      HID: uhid: wake readers when devlock is dropped with events left
      HID: hidraw: don't wait for read_mutex for IOCB_NOWAIT

 drivers/hid/hidraw.c | 16 +++++++++++++++-
 drivers/hid/uhid.c   | 21 ++++++++++++++++++---
 2 files changed, 33 insertions(+), 4 deletions(-)
---
base-commit: 79ca2991a99ccbc5c4a5e5e7b2fd0c65f2b6944e
change-id: 20261214-nowait-hid-fixes-bff38b375542

Best regards,
--  
Jens Axboe

