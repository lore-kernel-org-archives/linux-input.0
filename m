Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148062;
	b=tYFrJ7zr1UbTEmpw/W1/So6QOPvBv3rWwzYeAzLWlnvvq40rzVpdmljDKvHW1n9zLDs/
	 G4mBn9sSr0WdkK8wqtgPlV3JO+TKiRHifYIiVHkKzq238iiBtzIAZR7bHY21CzJ9Mklq3
	 10SJQr00MNdhu1w23R1DwMTaFyy2Bcgv/OM4qHuucvLbZMzTe8Pv6sXD40A+SlntiawIv
	 faGU9K9PznRF+3kPcMpBDsDl6TdDO01tQJKVWHZO7w+sC5v79Lqgz8jDHqO6bM5uiQBqn
	 VjmmMwcfmu0SlW67ucdVTnb0YRvWkPuHqzVopsmTDbWIj5CPK/v1yTorlcYx9ksGYOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
	b=EHuu/g33Gnm1II8MBNh935uv4k4VEcG3472DJqdrzlciJ2x54/3oOIaRSYAvbuz1tL4U
	 ukRUpgfMBsxXU8PHyte25yPDkA9l95IHhIW+6MaNrmdyzsw6wBTKFJzWBeT65pavGyLuE
	 pIGAldXw6+PE19YhRN1tD6jJmUoXOAwb0oeXWRdXbsPzq1gs++o9mn43d1YRXVghDx8gL
	 w2Wf1Du0WEIZqQud7RDQFpL7F3w66ctz01yVFeEv+Oxhgu2KawEJoCwhTumL/xq1y01SF
	 vRNTaTm5rDAHJn9B3lrP/Qi0nO22ADyKsUsokCKn0X0qenPwgjpLmHGEK5NqAZjsRqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3FUcVDy;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A7F606A684
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 21:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A7F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3FUcVDy
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1579078b9so90194f8f.1
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 13:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148060; x=1798752860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
        b=z3FUcVDyqRWILv+TqrJmIo7tTfEwaiAbESSFJmGurVjyY07GC59WiHIy4B31T+8yGZ
         slh4omtLmgPpXu6f67JaSCwgAESIp2BDXY+j+pa8xg8Rme2EPX4vz0FvdEn3nE1F8KlT
         W7Jt8Z4XTi66sOJwI3TMedTICkQKooe0a+KtqSXbZ3YZ7QFcLQEVViNT4lvfo1YzU7ZM
         c9M6XW1noGm7q6MT1iNUQHFfcoLIc2Z9CsO1p367XXZbAGaFPy9yhPY3DigGpGmjPLLa
         D9j7b2oZ4ru1IHw2FUmTPIqIELbgBUvidvQ0EAvhOKmgg0h7RCQf0WDWFhEfRN0a5mCx
         6VzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148060; x=1798752860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
        b=XZOuX0G15qUPA7vmQVy8PCpLFgP3T/akSGLx9azzFg4sjsOUlQvrI104PVthgO3Mw9
         6xPPboMCE+2N4vxh3WCI6AqxZTLik1QPiYz9mxOPoSO7xBjXftlSGR8iM6rTtjC7w2IX
         Li1eVzO7g1NKMLsC4CtZHxgzcrcGNtxKk193mGaRGeYod0K5Z8y4O33nGYF/M/TDqNKJ
         RUF/3TX35UOPXBzSQwHiqrEiGOjeyNtFcXV/4qssJvocIWL/i0CnQ3v3YIgfN0mbPsfk
         3XBFX/xoHe1ddmFVPwN5Nkh+awqWdEH1BJZF+BvqoLUcC991N6kesg0R0q/LOsD6l86w
         3OAg==
X-Forwarded-Encrypted: i=1; AL+hErFzwGmkh+RFUmWw5ql0C4V0zisJHEmF44GdlyteMf3+kZbCfhXOZxVa6MSSeRy1qmx7kM7GwAexOJYPgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHe/25X0v2AsQ/BG5is6nDUnST+VubSAmzr5XQHL/y5VEWpHRb0
	lzTy4xdBQIS04fMyfLLF1r5BGo7nVkJsIoYzozGYG/EBO6ARwPWWsNkA
X-Gm-Gg: AZFdTZdGaUcNJGXJwQgUm668N4xWkn4OBdz5Y7PIdajnCWKd6uH4sDX+2xQARpgNvAN
	2+KBCjQhJc90VSa6wm4A0TPpaIQYQCkCGbVufv+DyeWbfzpPN8DoPbPeQ+mFKbK45Patx7Y8HEQ
	dsX/gde0gvYZ1Eb2UfA2AV33WRFjDc7J3Cl+La40nirhrwROP6J+GjYWOIgweauPceqV/PaQ1Gv
	HpoX1QSf/K1Vf4mi+YIhN2wd9B9+LxSnALGWgmvFfF7Ul3IRwZKVPSD7f1qZQUs1fcUv8E74BeC
	CgEgjKXkvVXkjv6/A60LfD3EGkOIWbkmsoSBnhRw09fSewBdMqQoXwBJxaONzfjW07eApzbAaYk
	2uKwh7g3VRuBNkJWOIBarwIBDJdOSawLO+HTeRmaFsXwFbh4JhiZOFo7jcjQ0emm6AuUxcDOpMu
	7SFvLjneHXlcLQjpJuzwlP5tsC5uHtCdXkv25Xmcd7f/+hoIGrvogeTFzb8Gz5DEIEQl6KpQ5Lw
	rLo99G01aLaKTMmH+JaSgzlPQpSEklMHpe0SBuxMwijhr+6miZyGM+CMT+T2AT2PCoEeGvHRcio
	r1owNvHTLScNypD6wpyD4R5OLLc3T8qVY6hJb73OW1XyMRhV9T/GskOl/56F7BzW7bBLurKtGXw
	SKbqZA1tiU0TCB5fo67hXGZJm3ZMOHRcEaeY=
X-Received: by 2002:a05:6000:2999:10b0:4eb:a977:cb96 with SMTP id ffacd0b85a97d-4effb7abfe9mr12765693f8f.7.1798148060418;
        Thu, 24 Dec 2026 13:34:20 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22703787f8f.48.2026.12.24.13.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:19 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] platform/x86: Yoga Book headset detection and haptics
Date: Thu, 24 Dec 2026 22:34:10 +0100
Message-ID: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
and properties for two firmware-enumerated DRV2604 actuators.

This series supersedes platform v5 and the standalone Input patch.
https://lore.kernel.org/r/20261224015911.1697193-1-mauriziocasciano7@gmail.com/
https://lore.kernel.org/r/20261224022339.1755098-1-mauriziocasciano7@gmail.com/

Changes since v5

- Keep patch 1 unchanged. Failure to add the optional headset client
  leaves the fuel gauge available. The sound card still needs the
  detector and the tablet probe does not retry missing clients.
- Request pinctrl-cherryview before looking up the jack interrupt
  GPIO. Leave trigger selection to the switch driver.
- As requested by Dmitry Torokhov, supply the actuator properties in
  Lenovo platform code. The built-in helper requires built-in I2C.
  It runs before client probe and holds each GPIO provider reference
  through removal. The unmodified drv260x driver can be modular.
- Set the rated voltage on the two DRV2604L devices. With the
  previous defaults both reported failed auto-calibration even
  though I could feel vibration on both Shift keys.

On a YB1-X91L with a local Linux 7.4 build, both devices bound
to the unmodified drv260x driver using the dummy vbat regulator.
The first status read after GO cleared returned 0xc0 on each
controller. Both retained their calibration through s2idle.
I used automated force-feedback tests and traced each actuator
returning to zero before and after suspend. On a further desktop
boot, I felt vibration on both Shift keys. Regmap traces showed
left Shift drove i2c-DRV2604:01 and right Shift drove :00.

On a separate boot with the companion ASoC changes, the JBL
microphone was detected and play/pause worked before and after
suspend. I tested I2C client removal and provider reference counts
with simulated devices in QEMU. I did not test the X91F.

Sashiko identified issues in previous revisions. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 47c288728a64eb14e1a8f739bcb6309dcb0173e7

With Best Regards,
Maurizio Casciano
