Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377801;
	b=rnX+baOnHyY1ACI2kY4KK4GSgZxno4w5rZMLwz1mopIY4zBVU1dESW4OljsV9lbsHhTv
	 I7ONTzTeieg/BHDCuLXQjxAOuBbIX/9s40OIOKYp76UHTaqVy22NhebjrsMuF+DgpYglb
	 yDDGGfTF3hnN0d0JW0d1IdUL5OmHAdTGjWc5S51UDDki6Ir5Cs8+ZW9VwUQMuyx7slVHt
	 5pu9afsc9wlMH68Hasn6/3nuTK4UBQSP4WJpFBtXctuQt10lmbLeVuunYf2PnvNEslM16
	 /IKt2Mj+u6l2Kxh4eWL3M4HfisRK9jmN4CnrDZ/FuPxHRs7+DkPSgM5F2WTH9wOTa8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uqtnImAqxfcc5hTAQNVf2mNgGnkZWkIEGWxdZfEZqQ0=;
	b=RjYa5XF7PnYV66E0ERiju36h24cUYl7zef8QSPxsKmfMIoVvadRhKOv5KgjxwugXWa3J
	 +aJmPXb+jXFU3hU/1cCST03guXKi6yx0ogqzFDjG/lfdlfqHLT0anQzNl+6GHvgROTp6l
	 zXDXfd1RlKmEGENEH4k8wYEN7nUKCoEO6pqvYhAv3DJlCKeKhntI5TCsWnaIvq+wfQucv
	 20PUWqd1jUK9u23IdG1983/dISSqbO4ZKKu4dsu/cK1m6eUjpDFOw0HR2rhpNm4i+f/8Q
	 6FSbQO9m3XLGtJFE1FzmunW3Qa3NbrcX2eQ9COkPjMFfcKOuojStZgw0Erv4LBty93A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4ER2Hp8;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEED606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4ER2Hp8
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so3305201eec.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377799; x=1797982599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqtnImAqxfcc5hTAQNVf2mNgGnkZWkIEGWxdZfEZqQ0=;
        b=r4ER2Hp8s6xuIE4rY3c5edCqWYP4CxZ5BV1emnjMeReMu3GEOfxTf+Nf1PQpBMsdBk
         4fgxsiqURttFOR8ohiOWC3dOyeN2c29MN41cOkeyne+vqpslzUBzP8d/wbjKz/dQ0O5N
         XzEhJVdTpw8v4Wxs3WQ1kkUKDShgiGfv/LoCMakpB4BKBA955hmztOOTJgTiOpGMlQUy
         k6eXtZi8RPTMvXhdgO+yu6xbz9rdMc+an7hJFBZ3OAlFqcB19p87NlmSZqdrEToR/7Zt
         1UrvQIn5+oh7FzPasNqtzW8ZBydOA3LILhp/tvWFvFFelqpmfuBuDEjksIzxuCF+cNZg
         wTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377799; x=1797982599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqtnImAqxfcc5hTAQNVf2mNgGnkZWkIEGWxdZfEZqQ0=;
        b=xbN9WpjYlEoYq4BYy7JrIm5BMZHXbRaeXVemprUvwx2abTksM0/0RJTDWDK1AULswy
         AAck223vDZFsxxeK62iSPkjF1zVp2kFXdHNE1SuD+vamcJwWTDL1O15m5F68l3+ARKnE
         mcQoPt4lKJ8OOZUSPJnOLJEbMqriNuEXIx3naQ++KrZEl8GAUAbbbnn2tDCHJ9/LzkQl
         P9WtmJvIzkd1PqWSmSH4UBV/uZtuyL2YVZ8hm3c97gLizVLvs82gKD1HpVleMkAsblJQ
         i1JwkF/qIOmAPHVGdc8CeEjebR9F+fi2k5DnPjZ1YQShQdUjsWGbSrUqN4rYtyJZh4Nw
         KL+w==
X-Gm-Message-State: AB4q+uG70NDY3Ejo9GTC9F1xfiqwU54m21ZCA5P1EdWGR4ILN+MFWvqm
	OiOPPAmXiH9ZAUY/Or5bfk2eVr3r0hBJDYjD7Stnt1v/+ArmF3plgN0S
X-Gm-Gg: AZFdTZcutPSq6f6a9nfiBLS1NbGlN1fMigdImuJdtqpUd3K+9LDOtEW0opx5jSL+Ipc
	VB1E7SkpcnEDqpAmE9H9Q+Hdiefq8t3gmhp/oK3r8Q/ESJzVrv5guxN81w/KIcPqf/lv0feXn6b
	S4IaQWFpKtbLHYkoaULiyVsI3bMvLlbwISbbq9kpCnSJ+zQ4864aSlkf9wLZflSr9xs3nBoediJ
	8xn35ETqyPcBGuyydkgCQpi0UIcIu6hkJtq5u7P1Xf7N+pHNGeglasxlWC4qqB/RxdKVdJJBN0U
	LXb81lDjfWCjMtxls1AVAPx1s3ho3rkDHaAtdEX/Tm2ZpuZgPUgSEwY4RteLMIsSdOfsCquRXBF
	G2VQ01D12lSU4saEDrYpC6CoAXvWm8JkyHDZa0kyw4fEsoszkABVL+ZNl+xytUItS7O4iKwyC1q
	YBhSrh+01uLGJTxVTbKhJp3KlRKHAliEEaFNPJCBDOclAJ7d0RZlEHXNrJneTa3mtlVmcBjwTWe
	txpj/i791a/AwkPKcXKYMArHi6jhNmnFu0eZBx1THEUUuhUyPyhy0qNN4SEB7AOTqP/Z3a3RsJX
	6DSr+HkG/ojSRIQhnZyyt4aGw85Uhha/rB/3Ip2euBk9dORS6OcaT1NOxOOsb+3qZhfOm+wBwlZ
	Mb+4ygxh7qYF0lzwVDQyu/LEeD1PAow==
X-Received: by 2002:a05:7300:6d2b:b0:38a:5166:88f5 with SMTP id 5a478bee46e88-38a577f6ecdmr280503eec.28.1797377799083;
        Tue, 15 Dec 2026 15:36:39 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:38 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v2 0/6] HID: hid-lenovo-go-s: suspend, resume and RGB LED fixes
Date: Tue, 15 Dec 2026 15:36:28 -0800
Message-ID: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The driver configures the gamepad by querying the MCU after probe and
then registers the configuration attributes and the multicolor LED.
Several paths around that setup and around power management leave the
device half configured or still reachable after teardown, and the
brightness callback can be reached from a context that must not sleep.
This series closes those gaps and corrects the reply handling that costs
a needless timeout. All six patches are fixes, each with a Fixes tag and
a Cc stable line.

  - Patch 1: Stop and close the device when the configuration probe
    fails.
  - Patch 2: Mark a reply as stray only when the wait expired or was
    interrupted.
  - Patch 3: Cancel the setup work on suspend rather than disable it, so
    it can be queued again.
  - Patch 4: Queue the setup work again on a resume that leaves the
    interface unreset.
  - Patch 5: Register the RGB LED callback as a blocking brightness op
    and close its gate before the transport is stopped.
  - Patch 6: Retry the MCU queries when setup fails, with a delay that
    grows on each attempt.

Derek J. Clark (6):
  HID: hid-lenovo-go-s: Stop and close device on probe failure
  HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
  HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
  HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
  HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
  HID: hid-lenovo-go-s: Retry the device query when setup fails

 drivers/hid/hid-lenovo-go-s.c | 281 +++++++++++++++++++++++-----------
 1 file changed, 191 insertions(+), 90 deletions(-)


base-commit: 52a657c482cab1c8054ed1ed5acdfe5f7200bda3
---
v2:
 - Clear the driver data pointer when the configuration probe fails.
 - Report the interface as ready only when the probe succeeded.
 - Unregister the LED class device when devm_device_add_group() fails.
 - Check the configuration state once before queueing setup on resume.
 - Drop the schedule_delayed_work() check when queueing setup.
 - Gate every MCU write while suspended, not only brightness writes.
 - Drain queued LED work before the transport is stopped.
 - Unregister the LED class device before the transport is closed.
 - Guard the unregister and the suspend drain on the registered flag.
 - Hold led_access while an RGB profile is composed and written.
 - Clamp brightness above the maximum and publish the applied value.
 - Clear the suspended flag once on a resume that resets the device.
 - Clear the setup attempt count on resume.
v1: https://lore.kernel.org/all/20261211005908.1162868-1-derekjohn.clark@gmail.com/

-- 
2.56.1

