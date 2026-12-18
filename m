Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629060;
	b=h+SFAJZbRoAOGukDUv6OcaRDV3OeHO6Hk7WaODgEdvR6pqrZBJcQaNUHgTfhpBXuBL8p
	 4usLStZBPIrZe2r9uZVelDK6Prz45YYbZ/vdXsxyNhlx/48IePjsJIC+2mvMXYYXLW42G
	 DJ9Z30SDwfCi8DYgZhxatJeW4vMOY+QDsq4GRX+aj9US0pzzBvCSDz9xVHXptmVNCv9jh
	 ZP3o5UkGzwYqd85S+6lpv2XFzVKSn7sJisxRoelYiLbfn4KUXi9I/IGWKhBZDe2yPSiQl
	 SC5LiFRLeTB5ya3xGJeCbLuk923t5X+C0+Wu657mreOv6rPQQfeO1eQ2i99pvRrNpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ciT8m9O9wu/AckoZdETuyl/KKZ6lZk32nGWxNFlcSkg=;
	b=fFR+TLH5oBfagq4DXN/TrISJZ3h6gU9qYXhXNZxi+ww3CawH6wGVFsNRGn3XmPbnWwcm
	 /lzGMDNLQ5Iz80vUtdcDjJaQtDP87PdILgO3gc/tf4+fPzEsCU0akZoJggMU8SpRUpdVr
	 wmv0TKM6ZIgdw8HOq7fFTpm9fQZrEwYBz+GZvfDo+krLFtSf5K0th4r6NHyO4QPd20A2D
	 i8/CjPDHFN9nsVp/3g6iw5JyLIWmiMepLaqJ/Y9U4ORoq7Omp5w7KEKywuHhh+/gy5YXb
	 G5+kiv1jJLkjTh5ydrgU9XZPRPxm7Phx4vRLENoxRFc8vX+TstLenVD4LDjIn4W3ZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i/0Op6t3";
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF58606A32E
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 21:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF58606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i/0Op6t3
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso377270785a.3
        for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 13:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797629059; x=1798233859; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ciT8m9O9wu/AckoZdETuyl/KKZ6lZk32nGWxNFlcSkg=;
        b=i/0Op6t3bQOsmYsy4ZjcbVjrScXHQprDjSfXWwI/X6mrmEIJ0Hy9RFlNCeIigQyAAL
         w6eE/1SSkUEMSFcJnMpWWne+st2jDivaUC1gxIRPyLVK/N2WMz5TMhb5ljy9FPPr7MHQ
         mfnFmfC4EZtS3V2A2VeRPrR0+2TbE9dvsB/A1il3qh9FbM6sO3jgYdWZ77xaxQJm0KRG
         2G2VDCMhRZvSm27XmsxaS2DimSmR8OrTaz8M2WlNuSvUMOzhMbspQlGyqJTOMEdAJ93B
         e9Vkc/zV4xBIkY/6k3JwIJbNVn392l2iAs4MhIIErwmp43q/35/3i1KMMKKGruiMMxTj
         eMTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629059; x=1798233859;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciT8m9O9wu/AckoZdETuyl/KKZ6lZk32nGWxNFlcSkg=;
        b=VZ/ajgWTlXkZ8ZmWXlfbzsLFW+NMHyx20IllpM/m8hOcZ8qy8cphbPNu/y/tiIWF25
         StUI9A4+Vm7cq9/9SKkZTc7NKuvSQpWBK2dnJIursKOxU+szpErYYh3f6TtTClubL71M
         mX5+qP5kP1OLlI8kNtDAH1fYv3kzkoLKZ9DZ3/LYxgWnTvvacqOWNp4EF9RzsagWvIuJ
         3xxcoGmECOk0/nC1YphHrT6bmY6aY1/S0vof7cUtHE/90//pKgCcv2wM6IRVQcnBsBq2
         E3NuQM/TUQtmdL2TgK205WeWKexOPn4lNVbbh9CoSrqyZJKjFcM2iTH3qJiZSxFioFm9
         6DrA==
X-Forwarded-Encrypted: i=1; AL+hErFLo980Hnj8rpI7Ige0nLr95cbk+w2n0r262TnIgrAX0ULcvqrLoyHRXWUpVMKR0lUrQeScrTB+/uPCXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGz17EFOSzGRS96HxKMx0S5WagUbxkijE8V9uduWGjQfJzJ431J
	gkISCOfMazOUaY8npXsQBJlmllsTX74Q3+iYUX3kRIz4ey9EAusQBNUH7EpOcKC4MUSm4nHBlvs
	LG4IpVqhyCJMZZQ==
X-Received: from qkbe14-n1.prod.google.com ([2002:a05:620a:a40e:10b0:949:b6e4:de0e])
 (user=seobrien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2888:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94f116217demr1222705285a.34.1797629059015;
 Fri, 18 Dec 2026 13:24:19 -0800 (PST)
Date: Fri, 18 Dec 2026 21:24:09 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218212411.2729790-1-seobrien@google.com>
Subject: [PATCH 0/2] HID: haptic: fix returning to autonomous mode
From: "Sean O'Brien" <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>, Jonathan Denose <jdenose@google.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Sean O'Brien" <seobrien@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes two bugs preventing hid-haptic from returning a
haptic touchpad to device-controlled (autonomous) mode:

1. Patch 1 fixes hid_haptic_erase(), which currently inspects a freshly
   default-initialized local ff_effect (WAVEFORM_NONE) instead of
   active effects and therefore never calls switch_mode() back to
   HID_HAPTIC_MODE_DEVICE. It also handles updating an existing
   press/release effect in-place and waits for SET_REPORT completion
   under auto_trigger_mutex in switch_mode().

2. Patch 2 handles touchpads whose firmware persists host-controlled
   mode across reboots by falling back default_auto_trigger to
   press_ordinal when WAVEFORM_STOP is read at probe time, and calling
   switch_mode(..., HID_HAPTIC_MODE_DEVICE) in hid_haptic_init() so the
   device starts in autonomous mode matching the driver's initial state.

Based on hid/for-next (05d8c8475bbbe).

Testing:
- Compile-checked per commit with W=1 on x86_64 and arm64
  (clang-r639965, defconfig + CONFIG_HID_HAPTIC=y): 0 errors, 0
  warnings.
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks on
  both patches.
- Hardware tested on an ELAN2705:00 (04F3:3377) i2c-hid haptic touchpad
  on Linux 6.18:
  - Verified Patch 1: erasing/flushing uploaded FF_HAPTIC press/release
    effects restores autonomous click haptics (Auto Trigger returns to
    WAVEFORM_PRESS).
  - Verified Patch 2: booted with Auto Trigger persisted at
    WAVEFORM_STOP (2) and no userspace FF_HAPTIC client; confirmed
    hid_haptic_init() logged the fallback to WAVEFORM_PRESS (3) and
    switched Auto Trigger from 2 back to 3 on probe, restoring physical
    click feedback.

Sean O'Brien (2):
  HID: haptic: fix switching back to autonomous mode on effect erase
  HID: haptic: restore autonomous mode on init

 drivers/hid/hid-haptic.c | 87 +++++++++++++++++++++++-----------------
 1 file changed, 51 insertions(+), 36 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

